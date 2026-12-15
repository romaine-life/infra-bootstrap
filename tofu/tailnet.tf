# The romaine.life tailnet's policy file (IB-27): its ACLs, tag owners and grants, kept in
# tailnet-policy.hujson and changed only by pull request. Before this it lived in the admin
# console alone, and each front-door port (tag:front-door -> tag:pc:9443 for /source, k8s/ix)
# was added there by hand.
#
# tofu signs in to Tailscale with no stored secret, the way forgejo-variables.tf signs in to
# Forgejo: this Forgejo Actions job's own short-lived OIDC token (forgejo-job-token.sh, which
# picks the audience by event), exchanged at Tailscale through one of two trust credentials
# made once in the console (IB-27 lists them):
# - infra-bootstrap-tofu: subject repo:romaine-life/infra-bootstrap:ref:refs/heads/main,
#   scope policy_file, for the apply on main;
# - infra-bootstrap-tofu-plan: subject repo:romaine-life/infra-bootstrap:pull_request, scope
#   policy_file:read, for a pull request's plan.
# Their client ids and audiences are identifiers, not secrets.
locals {
  tailscale_apply = {
    client_id = "T6vFBk1dAa11CNTRL-kZrhpBweyJ11CNTRL"
    audience  = "api.tailscale.com/T6vFBk1dAa11CNTRL-kZrhpBweyJ11CNTRL"
  }
  tailscale_plan = {
    client_id = "T6vFBk1dAa11CNTRL-kzxHCnFUjQ11CNTRL"
    audience  = "api.tailscale.com/T6vFBk1dAa11CNTRL-kzxHCnFUjQ11CNTRL"
  }
}

data "external" "tailscale_job" {
  program = ["sh", "${path.module}/forgejo-job-token.sh"]
  query = {
    forgejo_apply_audience = local.tailscale_apply.audience
    forgejo_plan_audience  = local.tailscale_plan.audience
  }
}

provider "tailscale" {
  oauth_client_id = (data.external.tailscale_job.result.event == "pull_request" ?
  local.tailscale_plan.client_id : local.tailscale_apply.client_id)
  identity_token = data.external.tailscale_job.result.forgejo_jwt
}

# The policy as the console held it when tofu took it over (2026-12-14), adopted rather than
# written over: tailnet-policy.hujson's first version is the console's text verbatim, so the
# adoption's plan shows no change. Each rule since is a pull request to that file.
import {
  to = tailscale_acl.policy
  id = "acl"
}

resource "tailscale_acl" "policy" {
  acl = file("${path.module}/tailnet-policy.hujson")
}
