variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "name" {
  type        = string
  description = "(Required) Name of the policy. Must be between 1 and 255 characters in length."
}

variable "policy_type" {
  type        = string
  default     = null
  description = "(Optional) Policy type. Valid values are StepScaling, TargetTrackingScaling, and PredictiveScaling. Defaults to StepScaling. Certain services only support one policy type."
}

variable "resource_id" {
  type        = string
  description = "(Required) Resource type and unique identifier string for the resource associated with the scaling policy."
}

variable "scalable_dimension" {
  type        = string
  description = "(Required) Scalable dimension of the scalable target."
}

variable "service_namespace" {
  type        = string
  description = "(Required) AWS service namespace of the scalable target."
}

variable "predictive_scaling_policy_configuration" {
  type = object({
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
              dimension = optional(set(object({
                name  = string
                value = string
              })))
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
              dimension = optional(set(object({
                name  = string
                value = string
              })))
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
              dimension = optional(set(object({
                name  = string
                value = string
              })))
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
  })
  default     = null
  description = "(Optional) Predictive scaling policy configuration, requiring policy_type = PredictiveScaling."
}

variable "step_scaling_policy_configuration" {
  type = object({
    adjustment_type = optional(string)
    # (Optional) Whether the adjustment is an absolute number or a percentage of the current capacity.
    cooldown = optional(number)
    # (Optional) Amount of time, in seconds, after a scaling activity completes and before the next scaling activity can start.
    metric_aggregation_type = optional(string)
    # (Optional) Aggregation type for the policy's metrics. Valid values are "Minimum", "Maximum", and "Average". Without a value, AWS will treat the aggregation type as "Average".
    min_adjustment_magnitude = optional(number)
    # (Optional) Minimum number to adjust your scalable dimension as a result of a scaling activity. If the adjustment type is PercentChangeInCapacity, the scaling policy changes the scalable dimension of the scalable target by this amount.

    step_adjustment = optional(set(object({
      # (Optional) Set of adjustments that manage scaling.
      metric_interval_lower_bound = optional(number)
      # (Optional) Lower bound for the difference between the alarm threshold and the CloudWatch metric. Without a value, AWS will treat this bound as negative infinity.
      metric_interval_upper_bound = optional(number)
      # (Optional) Upper bound for the difference between the alarm threshold and the CloudWatch metric. Without a value, AWS will treat this bound as infinity. The upper bound must be greater than the lower bound.
      scaling_adjustment = number
      # (Required) Number of members by which to scale, when the adjustment bounds are breached. A positive value scales up. A negative value scales down.
    })))
  })
  default     = null
  description = "(Optional) Step scaling policy configuration, requires policy_type = StepScaling (default)."
}

variable "target_tracking_scaling_policy_configuration" {
  type = object({
    target_value = number
    # (Required) Target value for the metric.
    disable_scale_in = optional(bool)
    # (Optional) Whether scale in by the target tracking policy is disabled. If the value is true, scale in is disabled and the target tracking policy won't remove capacity from the scalable resource. Otherwise, scale in is enabled and the target tracking policy can remove capacity from the scalable resource. The default value is false.
    scale_in_cooldown = optional(number)
    # (Optional) Amount of time, in seconds, after a scale in activity completes before another scale in activity can start.
    scale_out_cooldown = optional(number)
    # (Optional) Amount of time, in seconds, after a scale out activity completes before another scale out activity can start.

    customized_metric_specification = optional(object({
      # (Optional) Custom CloudWatch metric.
      dimensions = optional(set(object({
        # (Optional) Configuration block(s) with the dimensions of the metric if the metric was published with dimensions.
        name = string
        # (Required) Name of the dimension.
        value = string
        # (Required) Value of the dimension.
      })))

      metric_name = optional(string)
      # (Optional) Name of the metric.
      namespace = optional(string)
      # (Optional) Namespace of the metric.
      statistic = optional(string)
      # (Optional) Statistic of the metric. Valid values: Average, Minimum, Maximum, SampleCount, and Sum.
      unit = optional(string)
      # (Optional) Unit of the metric.

      metrics = optional(set(object({
        # (Optional) Metrics to include, as a metric data query.
        expression = optional(string)
        # (Optional) Math expression used on the returned metric. You must specify either expression or metric_stat, but not both.
        id = string
        # (Required) Short name for the metric used in target tracking scaling policy.
        label = optional(string)
        # (Optional) Human-readable label for this metric or expression.

        metric_stat = optional(object({
          #(Optional) Structure that defines CloudWatch metric to be used in target tracking scaling policy. You must specify either expression or metric_stat, but not both.
          metric = object({
            # (Required) Structure that defines the CloudWatch metric to return, including the metric name, namespace, and dimensions.
            dimensions = optional(set(object({
              # (Optional) Dimensions of the metric.
              name = string
              # (Required) Name of the dimension.
              value = string
              # (Required) Value of the dimension.
            })))

            metric_name = string
            # (Required) Name of the metric.
            namespace = string
            # (Required) Namespace of the metric.
          })

          stat = string
          # (Required) Statistic of the metrics to return.
          unit = optional(string)
          # (Optional) Unit of the metrics to return.
        }))

        return_data = optional(bool)
        # (Optional) Boolean that indicates whether to return the timestamps and raw data values of this metric, the default is true.
      })))
    }))

    predefined_metric_specification = optional(object({
      # (Optional) Predefined metric.
      predefined_metric_type = string
      # (Required) Metric type.
      resource_label = optional(string)
      # (Optional) Reserved for future use if the predefined_metric_type is not ALBRequestCountPerTarget. If the predefined_metric_type is ALBRequestCountPerTarget, you must specify this argument.
    }))
  })
  default     = null
  description = "(Optional) Target tracking policy, requires policy_type = TargetTrackingScaling"
}
