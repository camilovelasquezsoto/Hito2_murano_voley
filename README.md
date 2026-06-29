# Hito 1 - Murano Voley (IaC)

## Integrantes
- Camilo Velásquez Soto
- Samuel Delgado

## Arquitectura Aprovisionada
- VPC y subredes públicas distribuidas en dos zonas de disponibilidad (us-east-1a, us-east-1b).
- Application Load Balancer (ALB) y Target Group tipo IP.
- ECS Cluster y ECS Service en modo Fargate (awsvpc).
- Repositorio ECR privado.
- Roles de IAM para la ejecución de tareas de ECS.
- Reglas de Security Group configuradas bajo el principio de mínimo privilegio.

## Estructura del Directorio terraform/
- providers.tf: Configuración del proveedor de AWS, versiones mínimas y declaración del backend remoto.
- variables.tf: Definición de parámetros y variables del entorno.
- main.tf: Declaración de todos los recursos de infraestructura en AWS.
- outputs.tf: Valores de salida generados tras el apply (ALB DNS, ECR URL).
- terraform.tfvars: Valores específicos para las variables de red y cómputo.

## Comandos del Ciclo de Vida
- terraform init
- terraform fmt
- terraform validate
- terraform plan
- terraform apply
- terraform destroy
