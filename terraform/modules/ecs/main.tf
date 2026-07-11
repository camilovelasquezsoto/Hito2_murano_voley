# modules/ecs/main.tf - Orquestación de contenedores en ECS Fargate con ECR e IAM

# --- REGISTRO (ECR) ---
resource "aws_ecr_repository" "app" {
  name                 = var.project_name
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = var.common_tags
}

# --- IAM ROLES ---
resource "aws_iam_role" "ecs_execution" {
  name = "${var.project_name}-ecs-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })

  tags = var.common_tags
}

resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role       = aws_iam_role.ecs_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# --- ECS CLUSTER & LOGS ---
resource "aws_ecs_cluster" "main" {
  name = "${var.project_name}-cluster"

  tags = var.common_tags
}

resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.project_name}"
  retention_in_days = 7

  tags = var.common_tags
}

# --- TASK DEFINITION ---
resource "aws_ecs_task_definition" "app" {
  family                   = "${var.project_name}-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = var.ecs_cpu
  memory                   = var.ecs_memory
  execution_role_arn       = aws_iam_role.ecs_execution.arn

  container_definitions = jsonencode([
    {
      name      = "${var.project_name}-web"
      image     = var.container_image
      essential = true
      portMappings = [
        {
          containerPort = var.container_port
          hostPort      = var.container_port
          protocol      = "tcp"
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.ecs.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "web"
        }
      }
    }
  ])

  tags = var.common_tags
}

# --- ECS SERVICE ---
resource "aws_ecs_service" "main" {
  name            = "${var.project_name}-svc"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  launch_type     = "FARGATE"
  desired_count   = var.desired_tasks

  network_configuration {
    subnets          = var.public_subnet_ids
    security_groups  = [var.ecs_sg_id]
    assign_public_ip = true
  }

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = "${var.project_name}-web"
    container_port   = var.container_port
  }

  depends_on = [var.listener_arn]

  # =========================================================================
  # REGLA DE CICLO DE VIDA (Rúbrica Hito 2 - Feedback y Buenas Prácticas)
  # -------------------------------------------------------------------------
  # ignore_changes evita que posteriores ejecuciones de Terraform (terraform apply)
  # reemplacen el servicio o sobreescriban modificaciones externas si:
  # 1. Un flujo CI/CD o CodeBuild registra un nuevo Task Definition en AWS.
  # 2. Una política de autoescalado modifica desired_count dinámicamente.
  # =========================================================================
  lifecycle {
    ignore_changes = [
      task_definition,
      desired_count
    ]
  }

  tags = var.common_tags
}
