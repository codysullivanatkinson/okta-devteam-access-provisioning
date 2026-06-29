resource "okta_group" "team_1password" {
  count       = var.enable_1password ? 1 : 0
  name        = "SSO-1Password_${local.parent_name}"
  description = "1Password access for ${local.parent_name}"
}

resource "okta_group" "team_incidentio" {
  count       = var.enable_incidentio ? 1 : 0
  name        = "SSO-Incident.io_${local.parent_name}"
  description = "incident.io access for ${local.parent_name}"
}