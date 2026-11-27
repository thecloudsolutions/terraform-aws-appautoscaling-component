resource "aws_appautoscaling_policy" "this" {
  region             = var.region
  name               = var.name
  policy_type        = var.policy_type
  resource_id        = var.resource_id
  scalable_dimension = var.scalable_dimension
  service_namespace  = var.service_namespace

  dynamic "predictive_scaling_policy_configuration" {
    for_each = var.predictive_scaling_policy_configuration != null ? [var.predictive_scaling_policy_configuration] : []
    content {
      max_capacity_breach_behavior = lookup(predictive_scaling_policy_configuration.value, "max_capacity_breach_behavior", null)
      max_capacity_buffer          = lookup(predictive_scaling_policy_configuration.value, "max_capacity_buffer", null)
      mode                         = lookup(predictive_scaling_policy_configuration.value, "mode", null)
      scheduling_buffer_time       = lookup(predictive_scaling_policy_configuration.value, "scheduling_buffer_time", null)

      dynamic "metric_specification" {
        for_each = predictive_scaling_policy_configuration.value.metric_specification
        content {
          target_value = metric_specification.value.target_value

          dynamic "customized_capacity_metric_specification" {
            for_each = metric_specification.value.customized_capacity_metric_specification != null ? [metric_specification.value.customized_capacity_metric_specification] : []
            content {
              dynamic "metric_data_query" {
                for_each = customized_capacity_metric_specification.value.metric_data_query
                content {
                  expression  = lookup(metric_data_query.value, "expression", null)
                  id          = metric_data_query.value.id
                  label       = lookup(metric_data_query.value, "label", null)
                  return_data = lookup(metric_data_query.value, "return_data", null)

                  dynamic "metric_stat" {
                    for_each = metric_data_query.value.metric_stat != null ? [metric_data_query.value.metric_stat] : []
                    content {
                      stat = metric_stat.value.stat
                      unit = lookup(metric_stat.value, "unit", null)

                      metric {
                        metric_name = lookup(metric_stat.value.metric, "metric_name", null)
                        namespace   = lookup(metric_stat.value.metric, "namespace", null)

                        dynamic "dimension" {
                          for_each = metric_stat.value.metric.dimension != null ? metric_stat.value.metric.dimension : []
                          content {
                            name  = dimension.value.name
                            value = dimension.value.value
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }

          dynamic "customized_load_metric_specification" {
            for_each = metric_specification.value.customized_load_metric_specification != null ? [metric_specification.value.customized_load_metric_specification] : []
            content {
              dynamic "metric_data_query" {
                for_each = customized_load_metric_specification.value.metric_data_query
                content {
                  expression  = lookup(metric_data_query.value, "expression", null)
                  id          = metric_data_query.value.id
                  label       = lookup(metric_data_query.value, "label", null)
                  return_data = lookup(metric_data_query.value, "return_data", null)

                  dynamic "metric_stat" {
                    for_each = metric_data_query.value.metric_stat != null ? [metric_data_query.value.metric_stat] : []
                    content {
                      stat = metric_stat.value.stat
                      unit = lookup(metric_stat.value, "unit", null)

                      metric {
                        metric_name = lookup(metric_stat.value.metric, "metric_name", null)
                        namespace   = lookup(metric_stat.value.metric, "namespace", null)

                        dynamic "dimension" {
                          for_each = metric_stat.value.metric.dimension != null ? metric_stat.value.metric.dimension : []
                          content {
                            name  = dimension.value.name
                            value = dimension.value.value
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }

          dynamic "customized_scaling_metric_specification" {
            for_each = metric_specification.value.customized_scaling_metric_specification != null ? [metric_specification.value.customized_scaling_metric_specification] : []
            content {
              dynamic "metric_data_query" {
                for_each = customized_scaling_metric_specification.value.metric_data_query
                content {
                  expression  = lookup(metric_data_query.value, "expression", null)
                  id          = metric_data_query.value.id
                  label       = lookup(metric_data_query.value, "label", null)
                  return_data = lookup(metric_data_query.value, "return_data", null)

                  dynamic "metric_stat" {
                    for_each = metric_data_query.value.metric_stat != null ? [metric_data_query.value.metric_stat] : []
                    content {
                      stat = metric_stat.value.stat
                      unit = lookup(metric_stat.value, "unit", null)

                      metric {
                        metric_name = lookup(metric_stat.value.metric, "metric_name", null)
                        namespace   = lookup(metric_stat.value.metric, "namespace", null)

                        dynamic "dimension" {
                          for_each = metric_stat.value.metric.dimension != null ? metric_stat.value.metric.dimension : []
                          content {
                            name  = dimension.value.name
                            value = dimension.value.value
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }

          dynamic "predefined_load_metric_specification" {
            for_each = metric_specification.value.predefined_load_metric_specification != null ? [metric_specification.value.predefined_load_metric_specification] : []
            content {
              predefined_metric_type = predefined_load_metric_specification.value.predefined_metric_type
              resource_label         = lookup(predefined_load_metric_specification.value, "resource_label", null)
            }
          }

          dynamic "predefined_metric_pair_specification" {
            for_each = metric_specification.value.predefined_metric_pair_specification != null ? [metric_specification.value.predefined_metric_pair_specification] : []
            content {
              predefined_metric_type = predefined_metric_pair_specification.value.predefined_metric_type
              resource_label         = lookup(predefined_metric_pair_specification.value, "resource_label", null)
            }
          }

          dynamic "predefined_scaling_metric_specification" {
            for_each = metric_specification.value.predefined_scaling_metric_specification != null ? [metric_specification.value.predefined_scaling_metric_specification] : []
            content {
              predefined_metric_type = predefined_scaling_metric_specification.value.predefined_metric_type
              resource_label         = lookup(predefined_scaling_metric_specification.value, "resource_label", null)
            }
          }
        }
      }
    }
  }

  dynamic "step_scaling_policy_configuration" {
    for_each = var.step_scaling_policy_configuration != null ? [var.step_scaling_policy_configuration] : []
    content {
      adjustment_type          = step_scaling_policy_configuration.value.adjustment_type
      cooldown                 = step_scaling_policy_configuration.value.cooldown
      metric_aggregation_type  = lookup(step_scaling_policy_configuration.value, "metric_aggregation_type", null)
      min_adjustment_magnitude = lookup(step_scaling_policy_configuration.value, "min_adjustment_magnitude", null)

      dynamic "step_adjustment" {
        for_each = step_scaling_policy_configuration.value.step_adjustment != null ? step_scaling_policy_configuration.value.step_adjustment : []
        content {
          metric_interval_lower_bound = lookup(step_adjustment.value, "metric_interval_lower_bound", null)
          metric_interval_upper_bound = lookup(step_adjustment.value, "metric_interval_upper_bound", null)
          scaling_adjustment          = step_adjustment.value.scaling_adjustment
        }
      }
    }
  }

  dynamic "target_tracking_scaling_policy_configuration" {
    for_each = var.target_tracking_scaling_policy_configuration != null ? [var.target_tracking_scaling_policy_configuration] : []
    content {
      target_value       = target_tracking_scaling_policy_configuration.value.target_value
      disable_scale_in   = lookup(target_tracking_scaling_policy_configuration.value, "disable_scale_in", null)
      scale_in_cooldown  = lookup(target_tracking_scaling_policy_configuration.value, "scale_in_cooldown", null)
      scale_out_cooldown = lookup(target_tracking_scaling_policy_configuration.value, "scale_out_cooldown", null)

      dynamic "customized_metric_specification" {
        for_each = target_tracking_scaling_policy_configuration.value.customized_metric_specification != null ? [target_tracking_scaling_policy_configuration.value.customized_metric_specification] : []
        content {
          metric_name = lookup(customized_metric_specification.value, "metric_name", null)
          namespace   = lookup(customized_metric_specification.value, "namespace", null)
          statistic   = lookup(customized_metric_specification.value, "statistic", null)
          unit        = lookup(customized_metric_specification.value, "unit", null)

          dynamic "dimensions" {
            for_each = customized_metric_specification.value.dimensions != null ? customized_metric_specification.value.dimensions : []
            content {
              name  = dimensions.value.name
              value = dimensions.value.value
            }
          }

          dynamic "metrics" {
            for_each = customized_metric_specification.value.metrics != null ? customized_metric_specification.value.metrics : []
            content {
              expression  = lookup(metrics.value, "expression", null)
              id          = metrics.value.id
              label       = lookup(metrics.value, "label", null)
              return_data = lookup(metrics.value, "return_data", null)

              dynamic "metric_stat" {
                for_each = metrics.value.metric_stat != null ? [metrics.value.metric_stat] : []
                content {
                  stat = metric_stat.value.stat
                  unit = lookup(metric_stat.value, "unit", null)

                  metric {
                    metric_name = metric_stat.value.metric.metric_name
                    namespace   = metric_stat.value.metric.namespace

                    dynamic "dimensions" {
                      for_each = metric_stat.value.metric.dimensions != null ? metric_stat.value.metric.dimensions : []
                      content {
                        name  = dimensions.value.name
                        value = dimensions.value.value
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

      dynamic "predefined_metric_specification" {
        for_each = target_tracking_scaling_policy_configuration.value.predefined_metric_specification != null ? [target_tracking_scaling_policy_configuration.value.predefined_metric_specification] : []
        content {
          predefined_metric_type = predefined_metric_specification.value.predefined_metric_type
          resource_label         = lookup(predefined_metric_specification.value, "resource_label", null)
        }
      }
    }
  }
}
