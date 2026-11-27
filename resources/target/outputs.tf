output "arn" {
  value       = aws_appautoscaling_target.this.arn
  description = "The ARN of the scalable target."
}

output "tags_all" {
  value       = aws_appautoscaling_target.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "id" {
  value       = aws_appautoscaling_target.this.id
  description = "Name of the target"
}

output "resource_id" {
  value       = aws_appautoscaling_target.this.resource_id
  description = "Name of the resource"
}

output "scalable_dimension" {
  value       = aws_appautoscaling_target.this.scalable_dimension
  description = "Scalable dimenison of the target"
}

output "service_namespace" {
  value       = aws_appautoscaling_target.this.service_namespace
  description = "Service namespace of the target"
}

output "suspended_state" {
  value       = aws_appautoscaling_target.this.suspended_state
  description = "Suspended scaling state of the target"
}
