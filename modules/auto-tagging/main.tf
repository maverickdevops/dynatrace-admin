terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.101"
    }
  }
}

resource "dynatrace_autotag_v2" "this" {
  name        = var.name
  description = var.description

  dynamic "rules" {
    for_each = length(var.rules) > 0 ? [1] : []
    content {
      dynamic "rule" {
        for_each = var.rules
        content {
          enabled             = rule.value.enabled
          type                = rule.value.type
          value_normalization = rule.value.value_normalization
          value_format        = try(rule.value.value_format, null)
          entity_selector     = try(rule.value.entity_selector, null)

          dynamic "attribute_rule" {
            for_each = try(rule.value.attribute_rule, [])
            content {
              entity_type = attribute_rule.value.entity_type

              host_to_pgpropagation       = try(attribute_rule.value.host_to_pgpropagation, null)
              pg_to_host_propagation      = try(attribute_rule.value.pg_to_host_propagation, null)
              pg_to_service_propagation   = try(attribute_rule.value.pg_to_service_propagation, null)
              service_to_host_propagation = try(attribute_rule.value.service_to_host_propagation, null)
              service_to_pgpropagation    = try(attribute_rule.value.service_to_pgpropagation, null)

              dynamic "conditions" {
                for_each = length(attribute_rule.value.conditions) > 0 ? [attribute_rule.value.conditions] : []
                content {
                  dynamic "condition" {
                    for_each = conditions.value
                    content {
                      key                = condition.value.key
                      operator           = condition.value.operator
                      case_sensitive     = try(condition.value.case_sensitive, null)
                      dynamic_key        = try(condition.value.dynamic_key, null)
                      dynamic_key_source = try(condition.value.dynamic_key_source, null)
                      entity_id          = try(condition.value.entity_id, null)
                      enum_value         = try(condition.value.enum_value, null)
                      integer_value      = try(condition.value.integer_value, null)
                      string_value       = try(condition.value.string_value, null)
                      tag                = try(condition.value.tag, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
