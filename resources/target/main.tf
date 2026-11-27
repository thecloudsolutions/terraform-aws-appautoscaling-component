resource "aws_appautoscaling_target" "this" {
  max_capacity       = var.max_capacity
  min_capacity       = var.min_capacity
  region             = var.region
  resource_id        = var.resource_id
  role_arn           = var.role_arn
  scalable_dimension = var.scalable_dimension
  service_namespace  = var.service_namespace

  dynamic "suspended_state" {
    for_each = var.suspended_state != null ? [var.suspended_state] : []
    content {
      dynamic_scaling_in_suspended  = lookup(suspended_state.value, "dynamic_scaling_in_suspended", null)
      dynamic_scaling_out_suspended = lookup(suspended_state.value, "dynamic_scaling_out_suspended", null)
      scheduled_scaling_suspended   = lookup(suspended_state.value, "scheduled_scaling_suspended", null)
    }
  }

  tags = var.tags
}
