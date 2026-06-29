# outputs.tf - Outputs del despliegue de infraestructura

output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID de la VPC creada."
}

output "public_subnets" {
  value       = aws_subnet.public[*].id
  description = "IDs de las subredes públicas creadas."
}

output "ecr_repository_url" {
  value       = aws_ecr_repository.app.repository_url
  description = "URL del repositorio ECR privado."
}

output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "DNS público del Application Load Balancer para acceder a la aplicación."
}

output "ecs_cluster_name" {
  value       = aws_ecs_cluster.main.name
  description = "Nombre del clúster de ECS."
}

output "ecs_service_name" {
  value       = aws_ecs_service.main.name
  description = "Nombre del servicio de ECS."
}
