# dynatrace-admin

This repository is a foundational Terraform scaffold for Dynatrace administration.

## Repository layout

- modules/management-zones: reusable Terraform module for creating a Dynatrace management zone.
- sandbox/: example implementation for a sandbox Dynatrace tenant.
- nonprod/ and prod/: placeholders for future environment-specific compositions.

## Current module

The first module provisions a Dynatrace management zone using the official Dynatrace Terraform provider.

## Getting started

1. Copy sandbox/terraform.tfvars.example to sandbox/terraform.tfvars.
2. Fill in your Dynatrace environment URL and API token.
3. From the sandbox directory, run:
   - terraform init
   - terraform plan
   - terraform apply

## Notes

- The module currently focuses on a simple attribute-based rule so it is easy to extend.
- Make sure the API token has the settings read/write scopes required by the management zone v2 resource.

## GitHub Actions

- Terraform validation runs on pull requests and pushes to main/master.
- A GitHub release is created automatically when a tag matching `v*` is pushed.
- See [.github/RELEASE.md](.github/RELEASE.md) for the release steps.
# dynatrace-admin
