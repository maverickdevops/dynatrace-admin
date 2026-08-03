terraform {
  required_providers {
    dynatrace = {
      source  = "dynatrace-oss/dynatrace"
      version = "~> 1.101"
    }
  }
}

resource "dynatrace_management_zone_v2" "this" {
  name        = var.name
  description = var.description

  rules {
    rule {
      type            = "ME"
      enabled         = var.enabled
      entity_selector = ""

      attribute_rule {
        entity_type = var.entity_type

        host_to_pgpropagation       = var.host_to_pgpropagation
        pg_to_host_propagation      = var.pg_to_host_propagation
        pg_to_service_propagation   = var.pg_to_service_propagation
        service_to_host_propagation = var.service_to_host_propagation
        service_to_pgpropagation    = var.service_to_pgpropagation

        attribute_conditions {
          condition {
            key      = var.attribute_key
            operator = var.attribute_operator

            case_sensitive = var.case_sensitive
            string_value   = var.string_value
            enum_value     = var.enum_value
            integer_value  = var.integer_value
            tag            = var.tag
          }
        }
      }
    }
  }
}
