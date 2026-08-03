terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.101"
    }
  }
}

resource "dynatrace_alerting" "this" {
  name            = var.name
  management_zone = var.management_zone

  dynamic "rules" {
    for_each = length(var.rules) > 0 ? [1] : []
    content {
      dynamic "rule" {
        for_each = var.rules
        content {
          include_mode     = rule.value.include_mode
          tags             = rule.value.tags
          delay_in_minutes = rule.value.delay_in_minutes
          severity_level   = rule.value.severity_level
        }
      }
    }
  }
}
