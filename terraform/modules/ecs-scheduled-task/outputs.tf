output "cluster_name" {
  description = "Nombre del cluster ECS"
  value       = aws_ecs_cluster.main.name
}

output "task_definition_arn" {
  description = "ARN de definición de tarea ECS"
  value       = aws_ecs_task_definition.scheduled_task.arn
}

output "log_group_name" {
  description = "Nombre del grupo de logs CloudWatch"
  value       = aws_cloudwatch_log_group.task_logs.name
}

output "schedule_expression" {
  description = "Expresión de programación EventBridge"
  value       = aws_cloudwatch_event_rule.scheduled_task.schedule_expression
}
