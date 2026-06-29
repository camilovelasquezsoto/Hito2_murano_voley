# variables.tf - Definición de variables parametrizadas

variable "aws_region" {
  type        = string
  description = "Región de AWS para desplegar los recursos."
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Nombre base del proyecto utilizado para nombrar recursos."
  default     = "murano-voley"
}

variable "vpc_cidr" {
  type        = string
  description = "Bloque CIDR para la VPC."
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "Bloques CIDR para las subredes públicas (mínimo 2 en distintas AZs)."
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "availability_zones" {
  type        = list(string)
  description = "Zonas de disponibilidad para alta disponibilidad."
  default     = ["us-east-1a", "us-east-1b"]
}

variable "container_port" {
  type        = number
  description = "Puerto en el que escucha el contenedor Nginx."
  default     = 80
}

variable "container_image" {
  type        = string
  description = "Imagen del contenedor a utilizar en la tarea ECS. Se usa un espejo de Nginx por defecto para garantizar despliegue reproducible inmediato."
  default     = "public.ecr.aws/nginx/nginx:1.27-alpine"
}

variable "ecs_cpu" {
  type        = string
  description = "Unidades de CPU asignadas a la tarea de ECS Fargate."
  default     = "256"
}

variable "ecs_memory" {
  type        = string
  description = "Memoria (en MB) asignada a la tarea de ECS Fargate."
  default     = "512"
}

variable "desired_tasks" {
  type        = number
  description = "Número deseado de tareas corriendo concurrentemente."
  default     = 2
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes aplicados a todos los recursos creados."
  default = {
    Project     = "Murano Voley"
    Environment = "Dev"
    ManagedBy   = "Terraform"
    Course      = "FDICI12"
  }
}
