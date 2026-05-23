output "ecr_repository_url" {
  description = "URL del repositorio ECR"
  value       = aws_ecr_repository.grafana.repository_url
}

output "ecs_cluster" {
  description = "Nombre del cluster ECS"
  value       = aws_ecs_cluster.main.name
}

output "url_grafana" {
  description = "Acceder a Grafana — buscar IP en ECS Tasks"
  value       = "http://<IP-PUBLICA-ECS>:3002"
}

output "comando_push_ecr" {
  description = "Comando para publicar imagen en ECR"
  value       = "docker push ${aws_ecr_repository.grafana.repository_url}:1.0.0"
}
