output "appautoscaling_target_arns" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_arn }
  description = "The ARN of the scalable target."
}

output "appautoscaling_target_tags_all" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "appautoscaling_target_ids" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_id }
  description = "Name of the target"
}

output "appautoscaling_target_resource_ids" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_resource_id }
  description = "Name of the resource"
}

output "appautoscaling_target_scalable_dimensions" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_scalable_dimension }
  description = "Scalable dimenison of the target"
}

output "appautoscaling_target_service_namespaces" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_service_namespace }
  description = "Service namespace of the target"
}

output "appautoscaling_target_suspended_states" {
  value       = { for target in keys(module.appautoscaling) : target => module.appautoscaling[target].target_suspended_state }
  description = "Suspended scaling state of the target"
}

output "appautoscaling_policy_alarm_arns" {
  value       = { for policy in keys(module.appautoscaling) : policy => module.appautoscaling[policy].policy_alarm_arns }
  description = "List of CloudWatch alarm ARNs associated with the scaling policy."
}

output "appautoscaling_policy_arns" {
  value       = { for policy in keys(module.appautoscaling) : policy => module.appautoscaling[policy].policy_arns }
  description = "ARN assigned by AWS to the scaling policy."
}

output "appautoscaling_policy_names" {
  value       = { for policy in keys(module.appautoscaling) : policy => module.appautoscaling[policy].policy_names }
  description = "Scaling policy's name."
}

output "appautoscaling_policy_types" {
  value       = { for policy in keys(module.appautoscaling) : policy => module.appautoscaling[policy].policy_types }
  description = "Scaling policy's type."
}

output "appautoscaling_scheduled_action_arns" {
  value       = { for scheduled_action in keys(module.appautoscaling) : scheduled_action => module.appautoscaling[scheduled_action].scheduled_action_arns }
  description = "The ARN of the scheduled action."
}
