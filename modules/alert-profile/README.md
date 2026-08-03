# Dynatrace alerting module

This module creates a Dynatrace alerting profile using the dynatrace_alerting resource.

## Change log

- 2026-08-03: Added initial module README and usage example for alerting profile provisioning.

## Example

```hcl
module "alerting_profile" {
  source = "../modules/alert-profile"

  name            = "Production alerts"
  management_zone = "production"

  rules = [{
    include_mode     = "INCLUDE_ALL"
    tags             = ["Environment:production"]
    delay_in_minutes = 0
    severity_level   = "PERFORMANCE"
  }]
}
```

<!-- CHANGELOG_START -->
n| Version | Date | Commit | Notes |
| :--- | :--- | :--- | :--- |
| `v0.1.1` | 2026-08-03 | `d4f5408` | Automated release |
<!-- CHANGELOG_END -->
