resource "okta_group" "team_app" {
  for_each = {
    "SSO-AWS"         = "AWS Single Sign-On access"
    "SSO-ZScaler_ZPA" = "Zscaler ZPA (private network) access"
    "SSO-Octopus"     = "Octopus Deploy access"
  }

  name        = "${each.key}_${local.parent_name}"
  description = each.value
}