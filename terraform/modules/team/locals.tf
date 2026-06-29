locals {
  type_prefix = var.type == "sme" ? "SME-Team" : "Feature-Team"
  type_label  = var.type == "sme" ? "SME Team" : "Feature Team"
  parent_name = "${local.type_prefix}_${var.team_name}"

  # Okta instance IDs for the org's shared apps and the CJIS-authorized group.
  # They're identical for every team, so they live in the module rather than
  # being passed in per call.
  #
  # NOTE: the values below are illustrative placeholders. Replace them with
  # your org's real IDs (Okta Admin > Applications, or the Okta API) before
  # running a plan/apply against a live org.
  aws_app_id               = "0oaEXAMPLE0000000aws"
  zpa_app_id               = "0oaEXAMPLE0000000zpa"
  octopus_app_id           = "0oaEXAMPLE000000octo"
  onepassword_sso_app_id   = "0oaEXAMPLE0001pwdsso"
  onepassword_scim_app_id  = "0oaEXAMPLE001pwdscim"
  incidentio_app_id        = "0oaEXAMPLE0incidntio"
  cjis_authorized_group_id = "00gEXAMPLE0cjisgroup"
}