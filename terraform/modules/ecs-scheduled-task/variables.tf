variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
}

variable "environment" {
  description = "Ambiente (dev/prod)"
  type        = string
}

variable "schedule_expression" {
  description = "Expresión cron para EventBridge"
  type        = string
  default     = "cron(0 19 * * ? *)"
}

variable "docker_image" {
  description = "URI de imagen Docker"
  type        = string
}

variable "cpu" {
  description = "Unidades de CPU"
  type        = string
  default     = "256"
}

variable "memory" {
  description = "Memoria en MB"
  type        = string
  default     = "512"
}

variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-1"
}
