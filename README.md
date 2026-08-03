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
    %% Triggers
    subgraph Triggers ["⚡ Workflow Triggers"]
        PR["Pull Request<br/>(paths: modules/**, workflows)"]
        PUSH["Push to main / master<br/>(paths: modules/**, workflows)"]
        DISPATCH["Manual Trigger<br/>(workflow_dispatch)"]
    end

    %% Job 1: Detect Changes
    subgraph Job1 ["🔍 detect-changes (Job)"]
        CHECKOUT1["Checkout Repository"]
        DIFF["Git Diff & Parsing"]
        COND1{"Any modules changed?"}
        OUT1["Outputs:<br/>• changed_modules<br/>• changed_modules_json"]

        CHECKOUT1 --> DIFF
        DIFF --> COND1
        COND1 -- Yes --> OUT1
    end

    %% Job 2: Validate Matrix
    subgraph Job2 ["🧪 validate (Matrix Job)"]
        INIT["terraform init -backend=false"]
        VAL["terraform validate"]
        FMT["terraform fmt -check"]
        SUMMARY1["Write Results to $GITHUB_STEP_SUMMARY"]

        INIT --> VAL --> FMT --> SUMMARY1
    end

    %% Job 3: Publish
    subgraph Job3 ["📦 publish (Job)"]
        PUB_LOG["Log Publishing Action"]
    end

    %% Job 4: Release
    subgraph Job4 ["🚀 release (Job)"]
        VER["Calculate Next SemVer<br/>(modules/NAME/vX.Y.Z)"]
        DOCS["Update README.md<br/>(Inject into CHANGELOG table)"]
        TAG["Create & Push Git Tag"]
        GH_REL["Create GitHub Release"]
        COMMIT["Commit README [skip ci]"]

        VER --> DOCS --> TAG --> GH_REL --> COMMIT
    end

    %% Flow Connections
    PR --> CHECKOUT1
    PUSH --> CHECKOUT1
    DISPATCH --> CHECKOUT1

    OUT1 -- "if changed_modules_json != '[]'" --> Job2

    Job1 --> Job3
    Job2 --> Job3

    Job3 -- "if push to main/master" --> Job4

    %% Styling
    style Triggers fill:#f9f9f9,stroke:#333,stroke-width:1px
    style Job1 fill:#e1f5fe,stroke:#0288d1,stroke-width:2px
    style Job2 fill:#fff3e0,stroke:#f57c00,stroke-width:2px
    style Job3 fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px
    style Job4 fill:#e8f5e9,stroke:#388e3c,stroke-width:2px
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
