variable "dt_env_url" {
  description = "Dynatrace environment URL, for example https://abc12345.live.dynatrace.com"
  type        = string
  sensitive   = true
}

variable "dt_api_token" {
  description = "Dynatrace API token with settings.read and settings.write scopes"
  type        = string
  sensitive   = true
}

variable "management_zone_name" {
  description = "Name of the management zone to create in the sandbox tenant."
  type        = string
  default     = "sandbox-foundation"
}

variable "management_zone_description" {
  description = "Description for the management zone."
  type        = string
  default     = "Managed by Terraform"
}

variable "entity_type" {
  description = "Entity type for the rule."
  type        = string
  default     = "HOST"
}

variable "attribute_key" {
  description = "Attribute key for the condition."
  type        = string
  default     = "HOST_NAME"
}

variable "attribute_operator" {
  description = "Operator for the condition."
  type        = string
  default     = "EQUALS"
}

variable "string_value" {
  description = "Value to match."
  type        = string
  default     = "sandbox-host"
}

variable "case_sensitive" {
  description = "Whether that match should be case-sensitive."
  type        = bool
  default     = false
}

variable "alerting_profile_name" {
  description = "Name of the alerting profile to create in the sandbox tenant."
  type        = string
  default     = "sandbox-alerting-profile"
}

variable "alerting_management_zone" {
  description = "Optional management zone for the alerting profile."
  type        = string
  default     = ""
}

variable "alerting_rules" {
  description = "Alerting rules to attach to the sample profile."
  type = list(object({
    include_mode     = string
    tags             = optional(list(string), [])
    delay_in_minutes = number
    severity_level   = string
  }))
  default = [{
    include_mode     = "INCLUDE_ALL"
    tags             = ["Environment:sandbox"]
    delay_in_minutes = 0
    severity_level   = "PERFORMANCE"
  }]
}

variable "autotag_name" {
  description = "Name of the auto-tag to create in the sandbox tenant."
  type        = string
  default     = "sandbox-autotag"
}

variable "autotag_description" {
  description = "Description for the auto-tag."
  type        = string
  default     = "Managed by Terraform"
}

variable "autotag_rules" {
  description = "Auto-tag rules to attach to the sample resource."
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
  default = [{
    enabled             = true
    type                = "ME"
    value_normalization = "Leave text as-is"
    value_format        = "sandbox"
    attribute_rule = [{
      entity_type = "HOST"
      conditions = [{
        key          = "HOST_NAME"
        operator     = "EQUALS"
        string_value = "sandbox-host"
      }]
    }]
  }]
}
