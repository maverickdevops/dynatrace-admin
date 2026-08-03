# dynatrace-admin

This repository is a foundational Terraform scaffold for Dynatrace administration.

## Repository layout

- modules/management-zones: reusable Terraform module for creating a Dynatrace management zone.
- modules/alert-profile: reusable Terraform module for creating a Dynatrace alerting profile.
- modules/auto-tagging: reusable Terraform module for creating a Dynatrace auto-tag.
- sandbox/: example implementation for a sandbox Dynatrace tenant.
- nonprod/ and prod/: placeholders for future environment-specific compositions.

## Current module

The repository now includes modules for Dynatrace management zones, alerting profiles, and auto-tags using the official Dynatrace Terraform provider.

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

The repository uses two workflows:

### 1. Module CI and release pipeline

This workflow validates Terraform formatting and module/sandbox configuration on pull requests and pushes. It also creates a version tag on successful pushes to main/master.

```mermaid
flowchart TD
    A[Push or PR] --> B[Checkout code]
    B --> C[Setup Terraform]
    C --> D[Terraform fmt -check]
    D --> E[Validate modules]
    E --> F[Validate sandbox]
    F --> G{Push to main/master?}
    G -- Yes --> H[Create version tag]
    G -- No --> I[Done]
```

### 2. Terraform deployment pipeline

This workflow runs Terraform format/init/validate/plan on branch pushes so you can review the plan early while you work. When a pull request is opened or updated for main/master, the same checks run again. After the PR is reviewed and approved, merging to main/master triggers the deployment path, where apply proceeds only after the GitHub environment approval gate is satisfied.

```mermaid
flowchart TD
    A[Developer pushes branch] --> B[Terraform fmt / init / validate / plan]
    B --> C[Plan results shown in GitHub Actions]
    C --> D[Developer opens PR]
    D --> E[PR reviewed and approved]
    E --> F[Merge PR to main/master]
    F --> G[Workflow runs again on main/master]
    G --> H[Terraform fmt / init / validate / plan]
    H --> I[Approval gate for deployment]
    I --> J[Terraform apply]
```

- Terraform validation runs on pull requests and pushes to main/master.
- A GitHub release is created automatically when a tag matching `v*` is pushed.
- See [.github/RELEASE.md](.github/RELEASE.md) for the release steps.

# dynatrace-admin
