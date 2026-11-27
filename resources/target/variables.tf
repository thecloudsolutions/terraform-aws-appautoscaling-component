variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "max_capacity" {
  type        = number
  description = "(Required) Max capacity of the scalable target."
}

variable "min_capacity" {
  type        = number
  description = "(Required) Min capacity of the scalable target."
}

variable "resource_id" {
  type        = string
  description = "(Required) Resource type and unique identifier string for the resource associated with the scaling policy."
}

variable "role_arn" {
  type        = string
  default     = null
  description = "(Optional) ARN of the IAM role that allows Application AutoScaling to modify your scalable target on your behalf. This defaults to an IAM Service-Linked Role for most services and custom IAM Roles are ignored by the API for those namespaces."
}

variable "scalable_dimension" {
  type        = string
  description = "(Required) Scalable dimension of the scalable target."
}

variable "service_namespace" {
  type        = string
  description = "(Required) AWS service namespace of the scalable target."
}

variable "suspended_state" {
  type = object({
    dynamic_scaling_in_suspended  = optional(bool)
    dynamic_scaling_out_suspended = optional(bool)
    scheduled_scaling_suspended   = optional(bool)
  })
  default     = null
  description = "(Optional) Whether dynamic scaling in, dynamic scaling out, and scheduled scaling are suspended."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}
