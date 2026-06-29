resource "okta_app_group_assignment" "aws" {
  app_id   = local.aws_app_id
  group_id = okta_group.team_app["SSO-AWS"].id
}

resource "okta_app_group_assignment" "octopus" {
  app_id   = local.octopus_app_id
  group_id = okta_group.team_app["SSO-Octopus"].id
}

# Zscaler ZPA gets both the standard ZPA group and the CJIS ZPA group
resource "okta_app_group_assignment" "zpa" {
  app_id   = local.zpa_app_id
  group_id = okta_group.team_app["SSO-ZScaler_ZPA"].id
}

resource "okta_app_group_assignment" "zpa_cjis" {
  app_id   = local.zpa_app_id
  group_id = okta_group.team_cjis.id
}

resource "okta_app_group_assignment" "onepassword_sso" {
  count    = var.enable_1password ? 1 : 0
  app_id   = local.onepassword_sso_app_id
  group_id = okta_group.team_1password[0].id
}

resource "okta_app_group_assignment" "onepassword_scim" {
  count    = var.enable_1password ? 1 : 0
  app_id   = local.onepassword_scim_app_id
  group_id = okta_group.team_1password[0].id
}

resource "okta_app_group_assignment" "incidentio" {
  count    = var.enable_incidentio ? 1 : 0
  app_id   = local.incidentio_app_id
  group_id = okta_group.team_incidentio[0].id
}