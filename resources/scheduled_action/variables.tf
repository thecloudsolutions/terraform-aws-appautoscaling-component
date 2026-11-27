variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "name" {
  type        = string
  description = "(Required) Name of the scheduled action."
}

variable "service_namespace" {
  type        = string
  description = "(Required) Namespace of the AWS service."
}

variable "resource_id" {
  type        = string
  description = "(Required) Identifier of the resource associated with the scheduled action."
}

variable "scalable_dimension" {
  type        = string
  description = "(Required) Scalable dimension."
}

variable "scalable_target_action" {
  type = object({
    max_capacity = optional(number)
    # (Optional) Maximum capacity. At least one of max_capacity or min_capacity must be set.
    min_capacity = optional(number)
    # (Optional) Minimum capacity. At least one of min_capacity or max_capacity must be set.
  })
  description = "(Required) New minimum and maximum capacity. You can set both values or just one."
}

variable "schedule" {
  type        = string
  description = "(Required) Schedule for this action. The following formats are supported: At expressions - at(yyyy-mm-ddThh:mm:ss), Rate expressions - rate(valueunit), Cron expressions - cron(fields). Times for at expressions and cron expressions are evaluated using the time zone configured in timezone."
}

variable "start_time" {
  type        = string
  default     = null
  description = "(Optional) Date and time for the scheduled action to start in RFC 3339 format. The timezone is not affected by the setting of timezone."
}

variable "end_time" {
  type        = string
  default     = null
  description = "(Optional) Date and time for the scheduled action to end in RFC 3339 format. The timezone is not affected by the setting of timezone."
}

variable "timezone" {
  type        = string
  default     = null
  description = "(Optional) Time zone used when setting a scheduled action by using an at or cron expression. Does not affect timezone for start_time and end_time. Valid values are the canonical names of the IANA time zones supported by Joda-Time, such as Etc/GMT+9 or Pacific/Tahiti. Default is UTC."
}
