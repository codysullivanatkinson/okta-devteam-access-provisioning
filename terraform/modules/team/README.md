# `team` module

Provisions one team's complete Okta footprint: a parent group, managed
membership, SSO/app access groups, the CJIS-gated ZPA group, any opted-in SaaS
apps, and the group rules and application assignments that tie them together.

## Usage

```hcl
module "Payments" {
  source = "./modules/team"

  team_name         = "Payments"
  type              = "feature"
  owner             = "Alex Rivera"
  enable_1password  = true
  enable_incidentio = true

  members = [
    "alex.rivera@example.com",
    "jordan.lee@example.com",
  ]
}
```

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `team_name` | `string` | — | Team name; becomes the suffix of every group (`Feature-Team_<team_name>`). |
| `type` | `string` | `"feature"` | `feature` or `sme`. Controls the group-name prefix (`Feature-Team_` vs `SME-Team_`). Validated. |
| `owner` | `string` | — | Team owner; recorded in the parent group's description. |
| `members` | `list(string)` | `[]` | Member login emails. Each is resolved to an Okta user and synced into the parent group. |
| `enable_1password` | `bool` | `false` | Create the 1Password SSO + SCIM group and app assignments. |
| `enable_incidentio` | `bool` | `false` | Create the incident.io group and app assignment. |

## Outputs

| Name | Description |
| --- | --- |
| `parent_group_id` | Okta ID of the parent group (membership here drives all access). |
| `parent_group_name` | Parent group name, e.g. `Feature-Team_Payments`. |
| `app_group_ids` | Map of SSO app group name → Okta group ID. |
| `cjis_group_id` | Okta ID of the CJIS-gated ZPA group. |
| `onepassword_group_id` | 1Password group ID, or `null` when disabled. |
| `incidentio_group_id` | incident.io group ID, or `null` when disabled. |

## Resources created

- `okta_group.team_parent` — the team's membership group.
- `okta_group_memberships.parent` — managed membership (drift-correcting via `track_all_users`).
- `okta_group.team_app` (×3) — AWS, Zscaler ZPA, and Octopus access groups.
- `okta_group.team_cjis` — CJIS-gated ZPA group.
- `okta_group.team_1password` / `okta_group.team_incidentio` — optional, flag-gated.
- `okta_group_rule.team_basic` — assigns app/SaaS groups to parent-group members.
- `okta_group_rule.team_cjis` — assigns the CJIS group to members who are also CJIS-authorized.
- `okta_app_group_assignment.*` — bind each group to its Okta application.

## Notes

- Shared Okta app/group IDs live in [`locals.tf`](locals.tf) (placeholder values in this public copy).
- Members are matched by `profile.login`; the user must already exist in Okta.
