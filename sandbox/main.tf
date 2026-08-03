terraform {
  required_version = ">= 1.5.0"

  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.101"
    }
  }
}

provider "dynatrace" {
  dt_env_url   = var.dt_env_url
  dt_api_token = var.dt_api_token
}

module "sandbox_management_zone" {
  source = "../modules/management-zones"

  name               = var.management_zone_name
  description        = var.management_zone_description
  entity_type        = var.entity_type
  attribute_key      = var.attribute_key
  attribute_operator = var.attribute_operator
  string_value       = var.string_value
  case_sensitive     = var.case_sensitive
}

module "sandbox_alerting_profile" {
  source = "../modules/alert-profile"

  name            = var.alerting_profile_name
  management_zone = var.alerting_management_zone
  rules           = var.alerting_rules
}

module "sandbox_autotag" {
  source = "../modules/auto-tagging"

  name        = var.autotag_name
  description = var.autotag_description
  rules       = var.autotag_rules
}
