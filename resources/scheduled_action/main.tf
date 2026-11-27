resource "aws_appautoscaling_scheduled_action" "this" {
  region             = var.region
  name               = var.name
  service_namespace  = var.service_namespace
  resource_id        = var.resource_id
  scalable_dimension = var.scalable_dimension
  schedule           = var.schedule
  start_time         = var.start_time
  end_time           = var.end_time
  timezone           = var.timezone

  scalable_target_action {
    max_capacity = lookup(var.scalable_target_action, "max_capacity", null)
    min_capacity = lookup(var.scalable_target_action, "min_capacity", null)
  }
}
