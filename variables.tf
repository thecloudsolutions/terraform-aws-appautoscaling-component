variable "appautoscaling_map" {
  type = map(object({
    target = optional(object({
      max_capacity       = number
      min_capacity       = number
      resource_id        = string
      scalable_dimension = string
      service_namespace  = string
      role_arn           = optional(string)
      region             = optional(string)
      suspended_state = optional(object({
        dynamic_scaling_in_suspended  = optional(bool)
        dynamic_scaling_out_suspended = optional(bool)
        scheduled_scaling_suspended   = optional(bool)
      }))
      tags = optional(map(string))
    }))

    policies = optional(map(object({
      name               = string
      policy_type        = optional(string)
      resource_id        = optional(string)
      scalable_dimension = optional(string)
      service_namespace  = optional(string)
      region             = optional(string)

      predictive_scaling_policy_configuration = optional(object({
        max_capacity_breach_behavior = optional(string)
        max_capacity_buffer          = optional(number)
        mode                         = optional(string)
        scheduling_buffer_time       = optional(number)
        metric_specification = list(object({
          target_value = number
          customized_capacity_metric_specification = optional(object({
            metric_data_query = list(object({
              expression  = optional(string)
              id          = string
              label       = optional(string)
              return_data = optional(bool)
              metric_stat = optional(object({
                metric = object({
                  dimension   = optional(set(object({ name = string, value = string })))
                  metric_name = optional(string)
                  namespace   = optional(string)
                })
                stat = string
                unit = optional(string)
              }))
            }))
          }))
          customized_load_metric_specification = optional(object({
            metric_data_query = list(object({
              expression  = optional(string)
              id          = string
              label       = optional(string)
              return_data = optional(bool)
              metric_stat = optional(object({
                metric = object({
                  dimension   = optional(set(object({ name = string, value = string })))
                  metric_name = optional(string)
                  namespace   = optional(string)
                })
                stat = string
                unit = optional(string)
              }))
            }))
          }))
          customized_scaling_metric_specification = optional(object({
            metric_data_query = list(object({
              expression  = optional(string)
              id          = string
              label       = optional(string)
              return_data = optional(bool)
              metric_stat = optional(object({
                metric = object({
                  dimension   = optional(set(object({ name = string, value = string })))
                  metric_name = optional(string)
                  namespace   = optional(string)
                })
                stat = string
                unit = optional(string)
              }))
            }))
          }))
          predefined_load_metric_specification = optional(object({
            predefined_metric_type = string
            resource_label         = optional(string)
          }))
          predefined_metric_pair_specification = optional(object({
            predefined_metric_type = string
            resource_label         = optional(string)
          }))
          predefined_scaling_metric_specification = optional(object({
            predefined_metric_type = string
            resource_label         = optional(string)
          }))
        }))
      }))

      step_scaling_policy_configuration = optional(object({
        adjustment_type          = optional(string)
        cooldown                 = optional(number)
        metric_aggregation_type  = optional(string)
        min_adjustment_magnitude = optional(number)

        step_adjustment = optional(set(object({
          metric_interval_lower_bound = optional(number)
          metric_interval_upper_bound = optional(number)
          scaling_adjustment          = number
        })))
      }))

      target_tracking_scaling_policy_configuration = optional(object({
        target_value       = number
        disable_scale_in   = optional(bool)
        scale_in_cooldown  = optional(number)
        scale_out_cooldown = optional(number)

        customized_metric_specification = optional(object({
          dimensions = optional(set(object({
            name  = string
            value = string
          })))

          metric_name = optional(string)
          namespace   = optional(string)
          statistic   = optional(string)
          unit        = optional(string)

          metrics = optional(set(object({
            expression = optional(string)
            id         = string
            label      = optional(string)

            metric_stat = optional(object({
              metric = object({
                dimensions = optional(set(object({
                  name  = string
                  value = string
                })))

                metric_name = string
                namespace   = string
              })

              stat = string
              unit = optional(string)
            }))

            return_data = optional(bool)
          })))
        }))

        predefined_metric_specification = optional(object({
          predefined_metric_type = string
          resource_label         = optional(string)
        }))
      }))
    })), {})

    scheduled_actions = optional(map(object({
      name               = string
      resource_id        = optional(string)
      scalable_dimension = optional(string)
      service_namespace  = optional(string)
      region             = optional(string)

      scalable_target_action = object({
        max_capacity = optional(number)
        min_capacity = optional(number)
      })

      schedule   = string
      start_time = optional(string)
      end_time   = optional(string)
      timezone   = optional(string)
    })), {})
  }))

  description = "Keyed collection of appautoscaling definitions. Policies and scheduled actions inherit the target region when resource_id and region are omitted. Terraform continues to manage configured capacity bounds after scheduled actions change them."
}
