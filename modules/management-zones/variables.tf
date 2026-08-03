variable "name" {
  description = "Name of the Dynatrace management zone."
  type        = string
}

variable "description" {
  description = "Optional __description for the management zone."
  type        = string
  default     = ""
}

variable "enabled" {
  description = "Whether the rule is enabled."
  type        = bool
  default     = true
}

variable "entity_type" {
  description = "Dynatrace entity type for the rule, such as HOST, SERVICE, or KUBERNETES_CLUSTER."
  type        = string
}

variable "attribute_key" {
  description = "Attribute key used for the condition, such as HOST_NAME or KUBERNETES_CLUSTER_NAME."
  type        = string
}

variable "attribute_operator" {
  description = "Operator used for the condition."
  type        = string
  default     = "EQUALS"
}

variable "case_sensitive" {
  description = "Whether the comparison is case-sensitive."
  type        = bool
  default     = false
}

variable "string_value" {
  description = "String value used for the condition."
  type        = string
  default     = null
  nullable    = true
}

variable "enum_value" {
  description = "Enum value used for the condition."
  type        = string
  default     = null
  nullable    = true
}

variable "integer_value" {
  description = "Integer value used for the condition."
  type        = number
  default     = null
  nullable    = true
}

variable "tag" {
  description = "Tag value used for the condition in the format [CONTEXT]tagKey:tagValue."
  type        = string
  default     = null
  nullable    = true
}

variable "host_to_pgpropagation" {
  description = "Apply the management zone to underlying process groups of matching hosts."
  type        = bool
  default     = false
}

variable "pg_to_host_propagation" {
  description = "Apply the management zone to underlying hosts of matching process groups."
  type        = bool
  default     = false
}

variable "pg_to_service_propagation" {
  description = "Apply the management zone to all services provided by matching process groups."
  type        = bool
  default     = false
}

variable "service_to_host_propagation" {
  description = "Apply the management zone to underlying hosts of matching services."
  type        = bool
  default     = false
}

variable "service_to_pgpropagation" {
  description = "Apply the management zone to underlying process groups of matching services."
  type        = bool
  default     = false
}
