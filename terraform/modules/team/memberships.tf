data "okta_user" "members" {
  for_each = toset(var.members)

  search {
    name  = "profile.login"
    value = each.value
  }
}

resource "okta_group_memberships" "parent" {
  group_id        = okta_group.team_parent.id
  users           = [for u in data.okta_user.members : u.id]
  track_all_users = true
}