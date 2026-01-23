variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "avasa-challenge"
}

variable "environment" {
  description = "Nombre del ambiente"
  type        = string
  default     = "prod"
}

variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-1"
}

variable "schedule_expression" {
  description = "Expresión cron (13:00 Ciudad de México = 19:00 UTC)"
  type        = string
  default     = "cron(0 19 * * ? *)"
}

variable "docker_image" {
  description = "URI de imagen Docker desde ECR"
  type        = string
}

variable "cpu" {
  description = "CPU de la tarea"
  type        = string
  default     = "256"
}

variable "memory" {
  description = "Memoria de la tarea"
  type        = string
  default     = "512"
}
