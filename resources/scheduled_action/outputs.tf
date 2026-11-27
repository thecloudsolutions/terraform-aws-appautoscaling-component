output "arn" {
  value       = aws_appautoscaling_scheduled_action.this.arn
  description = "The ARN of the scheduled action."
}
