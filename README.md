# Proyecto Final - Hito 1: Murano Voley (IaC)

## Integrantes
- Camilo Velásquez Soto
- Samuel Delgado

---

## 🏐 Arquitectura de la Solución (Terraform)
La infraestructura del sistema "Murano Voley" está completamente especificada como código utilizando Terraform en el directorio `terraform/`, permitiendo el aprovisionamiento automatizado e idempotente desde cero.

| Componente | Detalles del Recurso AWS |
|---|---|
| **VPC** | Propia (10.0.0.0/16) con DNS Support y Hostnames activos |
| **Subredes** | 2 Subredes Públicas en Zonas de Disponibilidad distintas (`us-east-1a`, `us-east-1b`) |
| **Cómputo** | Amazon ECS Cluster + AWS Fargate (Serverless, modo de red `awsvpc`) |
| **Balanceador** | Application Load Balancer (ALB) público con Health Checks asociados |
| **Seguridad** | Reglas de SG de Mínimo Privilegio (ECS solo acepta tráfico en el puerto 80 del ALB) |
| **Roles IAM** | Rol de ejecución de ECS con política administrada oficial de AWS |
| **Registro** | Amazon ECR privado con análisis automático de vulnerabilidades al subir imágenes |

---

## 📁 Estructura del Proyecto IaC
El proyecto de Terraform está organizado de la siguiente manera:
- **`providers.tf`**: Configuración de versiones del provider de AWS (>= 5.0) y Terraform (>= 1.5.0).
- **`variables.tf`**: Variables parametrizadas con tipo y descripción (VPC, CIDR, recursos ECS, etc.).
- **`main.tf`**: Bloque de recursos lógicos de infraestructura (Red, Seguridad, ECR, IAM, ALB, ECS).
- **`outputs.tf`**: Outputs públicos del apply (VPC ID, URL de ECR, DNS público del ALB).
- **`terraform.tfvars`**: Parámetros de configuración específicos del entorno.

---

## 🚀 Instrucciones de Ejecución (Ciclo de Vida)

Asegúrate de contar con tus credenciales de AWS configuradas en tu entorno local.

### 1. Inicialización
Descarga los proveedores e inicializa el espacio de trabajo local:
```bash
cd terraform/
terraform init
```

### 2. Formateo y Validación
Verifica la sintaxis y el estilo de los archivos de configuración:
```bash
terraform fmt
terraform validate
```

### 3. Planificación
Previsualiza los cambios y los recursos que se van a crear (19 en total):
```bash
terraform plan
```

### 4. Despliegue (Apply)
Aplica los cambios en caliente sobre tu cuenta de AWS de manera automatizada:
```bash
terraform apply -auto-approve
```
Al finalizar, copiar el valor del output `alb_dns_name` en tu navegador para validar el funcionamiento.

### 5. Destrucción (Limpieza)
Elimina ordenadamente toda la infraestructura creada para evitar costos residuales en AWS:
```bash
terraform destroy -auto-approve
```
