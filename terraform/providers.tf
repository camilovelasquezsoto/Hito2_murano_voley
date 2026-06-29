# providers.tf - Definición de providers, requerimientos de versión y backend remoto

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # =========================================================================
  # JUSTIFICACIÓN DEL BACKEND REMOTO (Rúbrica Hito 1 - Criterio 2)
  # -------------------------------------------------------------------------
  # En entornos profesionales, el estado (state) de Terraform debe ser remoto
  # y compartido para:
  # 1. Colaboración: Evita colisiones cuando múltiples desarrolladores aplican cambios.
  # 2. Bloqueo de Estado (Locking): Utiliza DynamoDB para bloquear el archivo de estado
  #    durante una ejecución activa, previniendo condiciones de carrera (race conditions).
  # 3. Seguridad: El archivo de estado contiene secretos en texto plano; almacenarlo
  #    en un bucket S3 privado y cifrado es más seguro que el almacenamiento local.
  #
  # *NOTA: Para el primer despliegue inicial en una cuenta limpia, el backend
  # local está habilitado. Se puede descomentar el bloque siguiente una vez que
  # el bucket S3 y la tabla DynamoDB para el estado hayan sido creados.
  # =========================================================================

  # backend "s3" {
  #   bucket         = "murano-voley-tfstate"
  #   key            = "global/s3/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "murano-voley-tflocks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region
}
