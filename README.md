# Infraestructura ECS con Tareas Programadas - Terraform

Despliegue automatizado de procesos batch programados usando AWS ECS Fargate y EventBridge.

## Descripción General

Este proyecto implementa una infraestructura de tareas programadas serverless en AWS usando Terraform. La solución despliega una aplicación PHP en contenedor que se ejecuta diariamente a las 13:00 hora de México (UTC-6), con automatización completa mediante GitHub Actions.

## Características

- ECS Fargate para ejecución serverless de contenedores
- Reglas programadas con EventBridge
- Integración con CloudWatch Logs
- Pipeline CI/CD automatizado
- Infraestructura como Código con módulos de Terraform

## Requisitos Previos

- Cuenta de AWS con acceso administrativo
- Terraform >= 1.0
- Cuenta de GitHub
- AWS CLI configurado
- Docker instalado localmente

## Componentes de la Infraestructura

**Capa de Cómputo**
- Cluster ECS con tipo de lanzamiento Fargate
- Definición de Tarea: 256 CPU / 512 MB Memoria
- Ejecución programada mediante EventBridge

**Networking**
- Configuración de VPC por defecto
- Despliegue en subnets públicas
- Security groups para tráfico de salida

**Logging**
- CloudWatch Log Group
- Política de retención de 7 días
- Formato de logging estructurado

**Automatización**
- Workflow de GitHub Actions
- Validación automática de Terraform
- Build y push de imagen Docker a ECR

## Estructura del Proyecto

\`\`\`
.
├── .github/
│   └── workflows/
│       └── deploy.yml
├── docker/
│   ├── Dockerfile
│   └── print_date.php
├── terraform/
│   ├── modules/
│   │   └── ecs-scheduled-task/
│   └── environments/
│       └── prod/
└── README.md
\`\`\`

## Decisiones Técnicas

**Fargate sobre EC2**: Elimina la sobrecarga de gestión de servidores y proporciona eficiencia de costos para cargas de trabajo programadas.

**Terraform Modular**: Permite la reutilización de código en múltiples ambientes y simplifica el mantenimiento.

**Programación con EventBridge**: Integración nativa de AWS con ejecución confiable y mecanismos de reintento integrados.

**GitHub Actions**: CI/CD sin costo para repositorios públicos con integración nativa de GitHub.

---

**Desarrollado por:** Jonatan Nieto  
**Proyecto:** Evaluación Técnica AVASA DevSecOps Senior
