variable "aws_region" {
  type        = string
  description = "Región de AWS."
}

variable "project_name" {
  type        = string
  description = "Nombre del proyecto."
}

variable "container_port" {
  type        = number
  description = "Puerto del contenedor."
}

variable "container_image" {
  type        = string
  description = "Imagen del contenedor para ECS Fargate."
}

variable "ecs_cpu" {
  type        = string
  description = "CPU asignada a la tarea Fargate."
}

variable "ecs_memory" {
  type        = string
  description = "Memoria asignada a la tarea Fargate."
}

variable "desired_tasks" {
  type        = number
  description = "Tareas ECS iniciales deseadas."
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "IDs de las subredes públicas para asociar al servicio ECS."
}

variable "ecs_sg_id" {
  type        = string
  description = "ID del Security Group de ECS."
}

variable "target_group_arn" {
  type        = string
  description = "ARN del Target Group del ALB."
}

variable "listener_arn" {
  type        = string
  description = "ARN del Listener HTTP del ALB para establecer dependencia."
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes."
}
