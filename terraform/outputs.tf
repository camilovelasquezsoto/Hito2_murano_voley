# outputs.tf - Outputs del despliegue raíz (mapeados desde módulos)

output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID de la VPC creada."
}

output "public_subnets" {
  value       = module.vpc.public_subnet_ids
  description = "IDs de las subredes públicas creadas."
}

output "ecr_repository_url" {
  value       = module.ecs.ecr_repository_url
  description = "URL del repositorio ECR privado."
}

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS público del Application Load Balancer."
}

output "ecs_cluster_name" {
  value       = module.ecs.ecs_cluster_name
  description = "Nombre del clúster de ECS."
}

output "ecs_service_name" {
  value       = module.ecs.ecs_service_name
  description = "Nombre del servicio de ECS."
}
