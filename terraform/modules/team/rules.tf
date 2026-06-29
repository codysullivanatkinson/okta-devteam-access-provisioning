resource "okta_group_rule" "team_basic" {
  name             = "${local.parent_name} Assignments"
  status           = "ACTIVE"
  expression_value = "isMemberOfGroup(\"${okta_group.team_parent.id}\")"
  group_assignments = concat(
    [for g in okta_group.team_app : g.id],
    okta_group.team_1password[*].id,
    okta_group.team_incidentio[*].id,
  )
}

resource "okta_group_rule" "team_cjis" {
  name              = "${local.parent_name}_CJIS Assignments"
  status            = "ACTIVE"
  expression_value  = "isMemberOfGroup(\"${local.cjis_authorized_group_id}\") && isMemberOfGroup(\"${okta_group.team_parent.id}\")"
  group_assignments = [okta_group.team_cjis.id]
}