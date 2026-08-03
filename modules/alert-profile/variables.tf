variable "name" {
  description = "Name of the Dynatrace alerting profile."
  type        = string
}

variable "management_zone" {
  description = "Optional __management zone to scope the alerting profile to."
  type        = string
  default     = ""
}

variable "rules" {
  description = "List of alerting profile rules."
  type = list(object({
    include_mode     = string
    tags             = optional(list(string), [])
    delay_in_minutes = number
    severity_level   = string
  }))
  default = []
}
