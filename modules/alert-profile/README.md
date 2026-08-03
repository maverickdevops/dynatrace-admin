# Dynatrace alerting module

This module creates a Dynatrace alerting profile using the dynatrace_alerting resource.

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
