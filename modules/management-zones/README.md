# Management zones module

This module creates a Dynatrace management zone using the dynatrace_management_zone_v2 resource.

## Change log

- 2026-08-03: Added initial module README and usage example for management zone provisioning.

## Example

```hcl
module "management_zone" {
  source = "./modules/management-zones"

  name               = "sandbox-foundation"
  description        = "Foundation management zone"
  entity_type        = "HOST"
  attribute_key      = "HOST_NAME"
  attribute_operator = "EQUALS"
  string_value       = "sandbox-host"
}
```

<!-- CHANGELOG_START -->
n| Version | Date | Commit | Notes |
| :--- | :--- | :--- | :--- |
| `v0.1.0` | 2026-08-03 | `d4f5408` | Automated release |
<!-- CHANGELOG_END -->
