module "target" {
  source = "../resources/target"

  count = var.target != null ? 1 : 0

  max_capacity       = var.target.max_capacity
  min_capacity       = var.target.min_capacity
  resource_id        = var.target.resource_id
  scalable_dimension = var.target.scalable_dimension
  service_namespace  = var.target.service_namespace
  role_arn           = lookup(var.target, "role_arn", null)
  region             = lookup(var.target, "region", null)
  suspended_state    = lookup(var.target, "suspended_state", null)

  tags = lookup(var.target, "tags", null)
}

module "policy" {
  source = "../resources/policy"

  for_each = var.policies

  resource_id        = try(each.value.resource_id, null) != null ? each.value.resource_id : module.target[0].resource_id
  scalable_dimension = try(each.value.scalable_dimension, null) != null ? each.value.scalable_dimension : module.target[0].scalable_dimension
  service_namespace  = try(each.value.service_namespace, null) != null ? each.value.service_namespace : module.target[0].service_namespace

  name                                         = lookup(each.value, "name", null)
  policy_type                                  = lookup(each.value, "policy_type", null)
  predictive_scaling_policy_configuration      = lookup(each.value, "predictive_scaling_policy_configuration", null)
  region                                       = each.value.region != null ? each.value.region : each.value.resource_id == null ? try(var.target.region, null) : null
  step_scaling_policy_configuration            = lookup(each.value, "step_scaling_policy_configuration", null)
  target_tracking_scaling_policy_configuration = lookup(each.value, "target_tracking_scaling_policy_configuration", null)
}

module "scheduled_action" {
  source = "../resources/scheduled_action"

  for_each = var.scheduled_actions

  resource_id        = try(each.value.resource_id, null) != null ? each.value.resource_id : module.target[0].resource_id
  scalable_dimension = try(each.value.scalable_dimension, null) != null ? each.value.scalable_dimension : module.target[0].scalable_dimension
  service_namespace  = try(each.value.service_namespace, null) != null ? each.value.service_namespace : module.target[0].service_namespace

  name                   = each.value.name
  region                 = each.value.region != null ? each.value.region : each.value.resource_id == null ? try(var.target.region, null) : null
  scalable_target_action = each.value.scalable_target_action
  schedule               = each.value.schedule
  start_time             = lookup(each.value, "start_time", null)
  end_time               = lookup(each.value, "end_time", null)
  timezone               = lookup(each.value, "timezone", null)
}
