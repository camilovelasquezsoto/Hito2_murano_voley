# main.tf - Orquestador raíz de la infraestructura modularizada

# =========================================================================
# 1. MODULO VPC (Red y Seguridad)
# =========================================================================
module "vpc" {
  source = "./modules/vpc"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = var.availability_zones
  container_port      = var.container_port
  common_tags         = var.common_tags
}

# =========================================================================
# 2. MODULO ALB (Balanceador de Carga)
# =========================================================================
module "alb" {
  source = "./modules/alb"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.vpc.alb_sg_id
  container_port    = var.container_port
  common_tags       = var.common_tags
}

# =========================================================================
# 3. MODULO ECS (ECR, Clúster, Tarea, Servicio e IAM)
# =========================================================================
module "ecs" {
  source = "./modules/ecs"

  aws_region        = var.aws_region
  project_name      = var.project_name
  container_port    = var.container_port
  container_image   = var.container_image
  ecs_cpu           = var.ecs_cpu
  ecs_memory        = var.ecs_memory
  desired_tasks     = var.desired_tasks
  public_subnet_ids = module.vpc.public_subnet_ids
  ecs_sg_id         = module.vpc.ecs_sg_id
  target_group_arn  = module.alb.target_group_arn
  listener_arn      = module.alb.listener_arn
  common_tags       = var.common_tags
}
