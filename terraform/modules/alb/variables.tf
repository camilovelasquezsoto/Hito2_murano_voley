variable "vpc_id" {
  type        = string
  description = "ID de la VPC."
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "IDs de las subredes públicas."
}

variable "alb_sg_id" {
  type        = string
  description = "ID del Security Group del ALB."
}

variable "container_port" {
  type        = number
  description = "Puerto del contenedor."
}

variable "project_name" {
  type        = string
  description = "Nombre del proyecto."
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes."
}
