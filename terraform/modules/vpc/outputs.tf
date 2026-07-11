output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID de la VPC."
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "IDs de las subredes públicas."
}

output "alb_sg_id" {
  value       = aws_security_group.alb.id
  description = "ID del Security Group del ALB."
}

output "ecs_sg_id" {
  value       = aws_security_group.ecs.id
  description = "ID del Security Group de ECS."
}
