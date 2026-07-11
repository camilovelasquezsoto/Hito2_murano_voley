output "ecr_repository_url" {
  value       = aws_ecr_repository.app.repository_url
  description = "URL del repositorio ECR."
}

output "ecs_cluster_name" {
  value       = aws_ecs_cluster.main.name
  description = "Nombre del clúster ECS."
}

output "ecs_service_name" {
  value       = aws_ecs_service.main.name
  description = "Nombre del servicio ECS."
}
