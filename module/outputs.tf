output "target_arn" {
  value       = var.target != null ? module.target[0].arn : null
  description = "The ARN of the scalable target."
}

output "target_tags_all" {
  value       = var.target != null ? module.target[0].tags_all : null
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "target_id" {
  value       = var.target != null ? module.target[0].id : null
  description = "Name of the target"
}

output "target_resource_id" {
  value       = var.target != null ? module.target[0].resource_id : null
  description = "Name of the resource"
}

output "target_scalable_dimension" {
  value       = var.target != null ? module.target[0].scalable_dimension : null
  description = "Scalable dimenison of the target"
}

output "target_service_namespace" {
  value       = var.target != null ? module.target[0].service_namespace : null
  description = "Service namespace of the target"
}

output "target_suspended_state" {
  value       = var.target != null ? module.target[0].suspended_state : null
  description = "Suspended scaling state of the target"
}

output "policy_alarm_arns" {
  value       = { for policy in keys(module.policy) : policy => module.policy[policy].alarm_arns }
  description = "List of CloudWatch alarm ARNs associated with the scaling policy."
}

output "policy_arns" {
  value       = { for policy in keys(module.policy) : policy => module.policy[policy].arn }
  description = "ARN assigned by AWS to the scaling policy."
}

output "policy_names" {
  value       = { for policy in keys(module.policy) : policy => module.policy[policy].name }
  description = "Scaling policy's name."
}

output "policy_types" {
  value       = { for policy in keys(module.policy) : policy => module.policy[policy].policy_type }
  description = "Scaling policy's type."
}

output "scheduled_action_arns" {
  value       = { for scheduled_action in keys(module.scheduled_action) : scheduled_action => module.scheduled_action[scheduled_action].arn }
  description = "The ARN of the scheduled action."
}
