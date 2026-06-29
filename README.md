# Okta Team Access — Terraform

Infrastructure-as-Code that provisions an entire team's Okta footprint — groups,
group rules, and application assignments — from a single declarative block.
Onboarding a team to SSO, private-network access, and the right SaaS tools
becomes a short module call and a reviewed merge request, instead of a manual
click-path through the Okta admin console.

[![terraform](https://github.com/codysullivanatkinson/okta-devteam-access-provisioning/actions/workflows/terraform.yml/badge.svg)](https://github.com/codysullivanatkinson/okta-devteam-access-provisioning/actions/workflows/terraform.yml)

> **Note** — This is a sanitized portfolio copy of a system I built and ran in
> production. Member emails, owner/team names, and Okta instance IDs have been
> replaced with illustrative placeholders.

## What it does

- **One block per team.** Each team is a `module "TeamName"` call in
  [`terraform/main.tf`](terraform/main.tf) declaring its owner, members, and
  which SaaS apps it needs.
- **Membership-driven access.** Adding someone to a team's parent group
  automatically grants every downstream app through Okta **group rules** — no
  per-user, per-app clicks.
- **Least-privilege CJIS gating.** Regulated Zscaler ZPA access is granted only
  to members who are *also* in the org's CJIS-authorized group, enforced by a
  compound group-rule expression.
- **Opt-in SaaS apps.** Per-team boolean flags (`enable_1password`,
  `enable_incidentio`) conditionally create only the groups and assignments a
  team actually uses.
- **GitOps with a human gate.** CI validates and plans every change; applying to
  the live org requires a manual approval click.

## Access model

```mermaid
flowchart LR
    M["members<br/>(looked up by email)"] --> P["Parent group<br/>Feature-Team_X / SME-Team_X"]
    P -->|group rule| AG["App groups<br/>AWS · ZPA · Octopus"]
    P -->|group rule + CJIS check| C["CJIS ZPA group"]
    P -->|"flag-gated"| OPT["1Password · incident.io"]
    AG --> APPS[("Okta apps<br/>AWS · ZPA · Octopus")]
    C --> ZPA[("Zscaler ZPA")]
    OPT --> SAAS[("1Password · incident.io")]
```

The flow is: **add member → parent group → group rule fires → app groups
populated → Okta app access granted.** Each team module creates:

| Resource | Purpose |
| --- | --- |
| **Parent group** (`Feature-Team_X` / `SME-Team_X`) | Single source of truth for team membership. |
| **Managed memberships** | Members are resolved by email and synced; `track_all_users` corrects out-of-band drift. |
| **App access groups** (AWS, Zscaler ZPA, Octopus) | One group per SSO app, assigned to the matching Okta application. |
| **CJIS group** | ZPA access gated on CJIS authorization. |
| **Optional groups** (1Password, incident.io) | Created only when the team's flag is set. |
| **Group rules** | Auto-assign the app groups to anyone in the parent group (and, for CJIS, anyone also CJIS-authorized). |

## Defining a team

```hcl
module "Payments" {
  source = "./modules/team"

  team_name         = "Payments"
  type              = "feature"  # "feature" or "sme" — controls the group-name prefix
  owner             = "Alex Rivera"
  enable_1password  = true
  enable_incidentio = true

  members = [
    "alex.rivera@example.com",
    "jordan.lee@example.com",
  ]
}
```

Full input/output reference: [`terraform/modules/team/README.md`](terraform/modules/team/README.md).

## Repository layout

```
.
├── .github/workflows/terraform.yml   # GitHub Actions: fmt + validate on every push
├── .gitlab-ci.yml                    # Production pipeline: validate -> plan -> apply (manual gate)
└── terraform/
    ├── main.tf                       # One module block per team
    ├── provider.tf                   # Okta provider (credentials from env)
    ├── versions.tf                   # Provider pin + remote HTTP backend
    ├── moved.tf                      # State migration (for_each -> named modules)
    └── modules/team/                 # The reusable team module
        ├── team.tf                   # Parent group
        ├── memberships.tf            # Email lookup + managed membership
        ├── app_groups.tf             # SSO app access groups
        ├── optional_groups.tf        # Flag-gated 1Password / incident.io groups
        ├── cjis.tf                   # CJIS-gated ZPA group
        ├── rules.tf                  # Group rules (the automation)
        ├── app_assignments.tf        # Bind groups to Okta apps
        ├── variables.tf / locals.tf / outputs.tf / versions.tf
        └── README.md
```

## CI/CD

| Stage | GitLab (`.gitlab-ci.yml`) | GitHub Actions |
| --- | --- | --- |
| validate | `terraform validate` | `fmt -check` + `validate` |
| plan | `terraform plan` (diff posted to the MR) | — |
| apply | `terraform apply` — **manual gate** | — |

GitLab is the system of record: it holds the remote state and applies to the
live org behind a manual approval. The GitHub Actions workflow mirrors the
lint/validate stage so the public repo shows green checks without needing org
credentials.

## Design decisions

- **Explicit per-team modules over one big `for_each`.** The repo started with a
  single `for_each` over a map of teams and was refactored to one named `module`
  block per team. Named modules give readable plans (`module.Payments.…`), a
  per-team blast radius, and let each team carry its own flags. The migration
  used **`moved` blocks** ([`terraform/moved.tf`](terraform/moved.tf)) to
  re-address existing resources in state with **zero destroy/recreate**.
- **Group rules instead of direct user assignment.** Access is a function of
  *membership*, computed by Okta, so state stays small and the access logic
  stays declarative.
- **Compound rule for CJIS.** `isMemberOfGroup(team) && isMemberOfGroup(cjis)`
  enforces least-privilege regulated access without a separate approval system.
- **`count`-gated optional resources.** SaaS apps not every team uses are behind
  boolean flags, so a team's plan contains only what it needs.
- **No secrets in the repo.** The provider reads credentials from the
  environment; state lives in a remote backend configured by CI.
- **Typed, validated inputs.** `type` is constrained to `feature`/`sme` with a
  custom validation message.

## Local usage

```bash
# Okta provider credentials (never committed)
export OKTA_ORG_NAME=your-org
export OKTA_BASE_URL=okta.com
export OKTA_API_TOKEN=...      # provider auth; SSWS token or OAuth per your setup

cd terraform
terraform init                 # in CI, -backend-config supplies the remote state
terraform fmt -recursive
terraform validate
terraform plan
```

## License

[MIT](LICENSE)
