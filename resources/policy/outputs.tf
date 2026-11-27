output "alarm_arns" {
  value       = aws_appautoscaling_policy.this.alarm_arns
  description = "List of CloudWatch alarm ARNs associated with the scaling policy."
}

output "arn" {
  value       = aws_appautoscaling_policy.this.arn
  description = "ARN assigned by AWS to the scaling policy."
}

output "name" {
  value       = aws_appautoscaling_policy.this.name
  description = "Scaling policy's name."
}

output "policy_type" {
  value       = aws_appautoscaling_policy.this.policy_type
  description = "Scaling policy's type."
}