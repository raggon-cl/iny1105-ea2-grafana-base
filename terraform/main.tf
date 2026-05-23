# ─────────────────────────────────────────
# main.tf — Infraestructura EA2
# Alumno: Felipe Gonzalez
# Curso:  INY1105 — DuocUC
# ─────────────────────────────────────────

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# ─────────────────────────────────────────
# ECR — Registro privado de imagenes
# ─────────────────────────────────────────
resource "aws_ecr_repository" "grafana" {
  name         = var.project_name
  force_delete = true

  tags = {
    Name      = var.project_name
    Alumno    = "Felipe Gonzalez"
    Curso     = "INY1105"
    ManagedBy = "terraform"
  }
}

# ─────────────────────────────────────────
# VPC y Red
# ─────────────────────────────────────────
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name      = "${var.project_name}-vpc"
    ManagedBy = "terraform"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags   = { Name = "${var.project_name}-igw" }
}

resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.region}a"
  map_public_ip_on_launch = true
  tags                    = { Name = "${var.project_name}-subnet-a" }
}

resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.region}b"
  map_public_ip_on_launch = true
  tags                    = { Name = "${var.project_name}-subnet-b" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
  tags = { Name = "${var.project_name}-rt" }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.public.id
}

# ─────────────────────────────────────────
# Security Group — Firewall
# ─────────────────────────────────────────
resource "aws_security_group" "grafana" {
  name        = "${var.project_name}-sg"
  description = "Permite trafico al puerto 3000 de Grafana"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Grafana web"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_name}-sg" }
}

# ─────────────────────────────────────────
# CloudWatch Logs
# ─────────────────────────────────────────
resource "aws_cloudwatch_log_group" "grafana" {
  name              = "/ecs/${var.project_name}"
  retention_in_days = 7
  tags              = { ManagedBy = "terraform" }
}

# ─────────────────────────────────────────
# ECS Cluster
# ─────────────────────────────────────────
resource "aws_ecs_cluster" "main" {
  name = "${var.project_name}-cluster"
  tags = {
    Name      = "${var.project_name}-cluster"
    ManagedBy = "terraform"
  }
}

# ─────────────────────────────────────────
# IAM — Usar LabRole de AWS Academy
# ─────────────────────────────────────────
data "aws_iam_role" "lab_role" {
  name = "LabRole"
}

# ─────────────────────────────────────────
# ECS Task Definition
# ─────────────────────────────────────────
resource "aws_ecs_task_definition" "grafana" {
  family                   = "${var.project_name}-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.task_cpu
  memory                   = var.task_memory
  execution_role_arn       = data.aws_iam_role.lab_role.arn
  task_role_arn            = data.aws_iam_role.lab_role.arn

  container_definitions = jsonencode([{
    name  = "grafana"
    image = "${var.account_id}.dkr.ecr.${var.region}.amazonaws.com/${var.project_name}:1.0.0"

    portMappings = [{
      containerPort = 3000
      protocol      = "tcp"
    }]

    environment = [
      {
        name  = "GF_SECURITY_ADMIN_PASSWORD"
        value = var.grafana_password
      },
      {
        name  = "GF_SECURITY_ADMIN_USER"
        value = "admin"
      }
    ]

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = "/ecs/${var.project_name}"
        awslogs-region        = var.region
        awslogs-stream-prefix = "grafana"
      }
    }

    essential = true
  }])

  tags = {
    Name      = "${var.project_name}-task"
    ManagedBy = "terraform"
  }
}

# ─────────────────────────────────────────
# ECS Service
# ─────────────────────────────────────────
resource "aws_ecs_service" "grafana" {
  name            = "${var.project_name}-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.grafana.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = [aws_subnet.public_a.id, aws_subnet.public_b.id]
    security_groups  = [aws_security_group.grafana.id]
    assign_public_ip = true
  }

  tags = {
    Name      = "${var.project_name}-service"
    ManagedBy = "terraform"
  }
}
