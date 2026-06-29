# Members land in this group only when they belong to BOTH the team's parent
# group AND the org's CJIS-authorized group (see the team_cjis rule in
# rules.tf). That compound rule keeps regulated ZPA access least-privilege.
resource "okta_group" "team_cjis" {
  name        = "SSO-ZScaler_ZPA_${local.parent_name}_CJIS"
  description = "CJIS-gated Zscaler ZPA access for ${local.parent_name}"
}