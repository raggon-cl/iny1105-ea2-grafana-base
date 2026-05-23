# ─────────────────────────────────────────
# variables.tf — Variables del proyecto EA2
# Alumno: Felipe Gonzalez
# Curso:  INY1105 — Infraestructura de Aplicaciones I
# ─────────────────────────────────────────

variable "region" {
  description = "Region de AWS Academy"
  type        = string
  default     = "us-east-1"
}

variable "account_id" {
  description = "ID de cuenta AWS Academy"
  type        = string
  default     = "471112790686"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "grafana-clinica"
}

variable "grafana_password" {
  description = "Contrasena admin de Grafana"
  type        = string
  sensitive   = true
  default     = "clinica2026"
}

variable "task_cpu" {
  description = "CPU para la tarea ECS"
  type        = number
  default     = 256
}

variable "task_memory" {
  description = "Memoria RAM para la tarea ECS en MB"
  type        = number
  default     = 512
}
