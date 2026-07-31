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
