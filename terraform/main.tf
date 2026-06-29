# Each module block below provisions one team's complete Okta footprint:
# a parent group, managed membership, SSO/app access groups, the CJIS-gated
# ZPA group, any opted-in SaaS apps, and the group rules that wire them up.
#
# To onboard a team, copy a block, fill in the inputs, and open a merge
# request. See ./modules/team for the full input reference.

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
    "sam.chen@example.com",
    "priya.patel@example.com",
    "morgan.diaz@example.com",
  ]
}

module "Platform" {
  source = "./modules/team"

  team_name         = "Platform"
  type              = "feature"
  owner             = "Jamie Park"
  enable_1password  = true  # 1Password vault access
  enable_incidentio = false # not on-call, so no incident.io

  members = [
    "jamie.park@example.com",
    "taylor.kim@example.com",
    "chris.nguyen@example.com",
  ]
}

# An "sme" team uses the SME-Team_ prefix instead of Feature-Team_, and here
# relies on the default `false` for both SaaS flags.
module "DataPlatform" {
  source = "./modules/team"

  team_name = "DataPlatform"
  type      = "sme"
  owner     = "Robin Shah"

  members = [
    "robin.shah@example.com",
    "casey.wong@example.com",
  ]
}
