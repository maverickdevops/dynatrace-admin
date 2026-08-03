variable "name" {
  description = "Name of the Dynatrace auto-tag."
  type        = string
}

variable "description" {
  description = "Optional __Description for the auto-tags."
  type        = string
  default     = ""
}

variable "rules" {
  description = "List of auto-tag rules."
  type = list(object({
    enabled             = bool
    type                = string
    value_normalization = string
    value_format        = optional(string, null)
    entity_selector     = optional(string, null)
    attribute_rule = optional(list(object({
      entity_type                 = string
      host_to_pgpropagation       = optional(bool, null)
      pg_to_host_propagation      = optional(bool, null)
      pg_to_service_propagation   = optional(bool, null)
      service_to_host_propagation = optional(bool, null)
      service_to_pgpropagation    = optional(bool, null)
      conditions = list(object({
        key                = string
        operator           = string
        case_sensitive     = optional(bool, null)
        dynamic_key        = optional(string, null)
        dynamic_key_source = optional(string, null)
        entity_id          = optional(string, null)
        enum_value         = optional(string, null)
        integer_value      = optional(number, null)
        string_value       = optional(string, null)
        tag                = optional(string, null)
      }))
    })), [])
  }))
  default = []
}
