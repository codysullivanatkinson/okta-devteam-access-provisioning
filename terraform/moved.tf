# One-time state migration.
#
# The repo originally declared teams with a single `for_each` over a map
# (module.team["<name>"].*); it was refactored to an explicit module block
# per team (module.<name>.*). These `moved` blocks re-map the existing
# resources to their new addresses so `terraform apply` updates state in
# place — no Okta group is destroyed and recreated.
#
# Only teams that existed before the refactor need entries here; teams added
# afterward (e.g. DataPlatform) have no prior state to move. Safe to remove
# once every environment has applied past this migration.

# --- Payments: module.team["Payments"].* -> module.Payments.* ---
moved {
  from = module.team["Payments"].okta_group.team_parent
  to   = module.Payments.okta_group.team_parent
}

moved {
  from = module.team["Payments"].okta_group.team_app["SSO-AWS"]
  to   = module.Payments.okta_group.team_app["SSO-AWS"]
}

moved {
  from = module.team["Payments"].okta_group.team_app["SSO-Octopus"]
  to   = module.Payments.okta_group.team_app["SSO-Octopus"]
}

moved {
  from = module.team["Payments"].okta_group.team_app["SSO-ZScaler_ZPA"]
  to   = module.Payments.okta_group.team_app["SSO-ZScaler_ZPA"]
}

moved {
  from = module.team["Payments"].okta_group.team_cjis
  to   = module.Payments.okta_group.team_cjis
}

moved {
  from = module.team["Payments"].okta_group.team_1password[0]
  to   = module.Payments.okta_group.team_1password[0]
}

moved {
  from = module.team["Payments"].okta_group.team_incidentio[0]
  to   = module.Payments.okta_group.team_incidentio[0]
}

moved {
  from = module.team["Payments"].okta_group_rule.team_basic
  to   = module.Payments.okta_group_rule.team_basic
}

moved {
  from = module.team["Payments"].okta_group_rule.team_cjis
  to   = module.Payments.okta_group_rule.team_cjis
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.aws
  to   = module.Payments.okta_app_group_assignment.aws
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.octopus
  to   = module.Payments.okta_app_group_assignment.octopus
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.zpa
  to   = module.Payments.okta_app_group_assignment.zpa
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.zpa_cjis
  to   = module.Payments.okta_app_group_assignment.zpa_cjis
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.onepassword_sso[0]
  to   = module.Payments.okta_app_group_assignment.onepassword_sso[0]
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.onepassword_scim[0]
  to   = module.Payments.okta_app_group_assignment.onepassword_scim[0]
}

moved {
  from = module.team["Payments"].okta_app_group_assignment.incidentio[0]
  to   = module.Payments.okta_app_group_assignment.incidentio[0]
}


# --- Platform: module.team["Platform"].* -> module.Platform.* ---
# (incident.io is disabled for this team, so it has no incident.io entries.)
moved {
  from = module.team["Platform"].okta_group.team_parent
  to   = module.Platform.okta_group.team_parent
}

moved {
  from = module.team["Platform"].okta_group.team_app["SSO-AWS"]
  to   = module.Platform.okta_group.team_app["SSO-AWS"]
}

moved {
  from = module.team["Platform"].okta_group.team_app["SSO-Octopus"]
  to   = module.Platform.okta_group.team_app["SSO-Octopus"]
}

moved {
  from = module.team["Platform"].okta_group.team_app["SSO-ZScaler_ZPA"]
  to   = module.Platform.okta_group.team_app["SSO-ZScaler_ZPA"]
}

moved {
  from = module.team["Platform"].okta_group.team_cjis
  to   = module.Platform.okta_group.team_cjis
}

moved {
  from = module.team["Platform"].okta_group.team_1password[0]
  to   = module.Platform.okta_group.team_1password[0]
}

moved {
  from = module.team["Platform"].okta_group_rule.team_basic
  to   = module.Platform.okta_group_rule.team_basic
}

moved {
  from = module.team["Platform"].okta_group_rule.team_cjis
  to   = module.Platform.okta_group_rule.team_cjis
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.aws
  to   = module.Platform.okta_app_group_assignment.aws
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.octopus
  to   = module.Platform.okta_app_group_assignment.octopus
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.zpa
  to   = module.Platform.okta_app_group_assignment.zpa
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.zpa_cjis
  to   = module.Platform.okta_app_group_assignment.zpa_cjis
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.onepassword_sso[0]
  to   = module.Platform.okta_app_group_assignment.onepassword_sso[0]
}

moved {
  from = module.team["Platform"].okta_app_group_assignment.onepassword_scim[0]
  to   = module.Platform.okta_app_group_assignment.onepassword_scim[0]
}
