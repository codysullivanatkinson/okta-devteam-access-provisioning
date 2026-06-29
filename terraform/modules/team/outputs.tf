output "parent_group_id" {
  description = "Okta ID of the team's parent group. Membership here drives all downstream access."
  value       = okta_group.team_parent.id
}

output "parent_group_name" {
  description = "Name of the parent group, e.g. Feature-Team_Payments."
  value       = okta_group.team_parent.name
}

output "app_group_ids" {
  description = "Map of SSO app group name (AWS, Zscaler ZPA, Octopus) to its Okta group ID."
  value       = { for k, g in okta_group.team_app : k => g.id }
}

output "cjis_group_id" {
  description = "Okta ID of the CJIS-gated Zscaler ZPA group."
  value       = okta_group.team_cjis.id
}

output "onepassword_group_id" {
  description = "Okta ID of the 1Password group, or null when enable_1password is false."
  value       = one(okta_group.team_1password[*].id)
}

output "incidentio_group_id" {
  description = "Okta ID of the incident.io group, or null when enable_incidentio is false."
  value       = one(okta_group.team_incidentio[*].id)
}
