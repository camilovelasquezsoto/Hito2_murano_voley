variable "vpc_cidr" {
  type        = string
  description = "Bloque CIDR para la VPC."
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "Bloques CIDR para las subredes públicas."
}

variable "availability_zones" {
  type        = list(string)
  description = "Zonas de disponibilidad para las subredes."
}

variable "project_name" {
  type        = string
  description = "Nombre del proyecto."
}

variable "container_port" {
  type        = number
  description = "Puerto en el que escucha el contenedor Nginx."
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes aplicados a todos los recursos."
}
