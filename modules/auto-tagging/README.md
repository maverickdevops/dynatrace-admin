# Dynatrace auto-tag module

This module creates a Dynatrace auto-tag using the dynatrace_autotag_v2 resource.

## Change log

- 2026-08-03: Added initial module README and usage example for auto-tag provisioning.

## Example

```hcl
module "autotag" {
  source = "../modules/auto-tagging"

  name = "Production services"

  rules = [{
    enabled             = true
    type                = "ME"
    value_normalization = "Leave text as-is"
    value_format        = "prod"
    attribute_rule = [{
      entity_type = "SERVICE"
      conditions = [{
        key      = "SERVICE_TAGS"
        operator = "TAG_KEY_EQUALS"
        tag      = "prod"
      }]
    }]
  }]
}
```

<!-- CHANGELOG_START -->
n| Version | Date | Commit | Notes |
| :--- | :--- | :--- | :--- |
| `v0.1.1` | 2026-08-03 | `d4f5408` | Automated release |
<!-- CHANGELOG_END -->
