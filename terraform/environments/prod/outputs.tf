output "cluster_name" {
  description = "Nombre del cluster ECS"
  value       = module.ecs_scheduled_task.cluster_name
}

output "task_definition_arn" {
  description = "ARN de la definición de tarea"
  value       = module.ecs_scheduled_task.task_definition_arn
}

output "log_group_name" {
  description = "Grupo de logs de CloudWatch"
  value       = module.ecs_scheduled_task.log_group_name
}

output "schedule" {
  description = "Expresión de programación"
  value       = module.ecs_scheduled_task.schedule_expression
}
