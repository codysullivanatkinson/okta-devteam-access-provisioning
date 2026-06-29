resource "okta_group" "team_parent" {
  name        = local.parent_name
  description = "${local.type_label} ${var.team_name}, owner: ${var.owner}"
}