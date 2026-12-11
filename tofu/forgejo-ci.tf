# FORGEJO-3: additive trust for the active repositories whose current CI logs
# into Azure, including calls through pipeline-templates. Keep GitHub trust
# until each repository has completed its own migration.
#
# Verified against a real Forgejo 15 job token in infra-bootstrap run 1:
# https://forgejo.romaine.life/romaine-life/infra-bootstrap/actions/runs/1
# iss=https://forgejo.romaine.life/api/actions
# aud=api://AzureADTokenExchange
# sub=repo:romaine-life/infra-bootstrap:ref:refs/heads/FORGEJO-3-batch-azure-oidc
# Pull requests use repo:OWNER/REPO:pull_request (Forgejo 15 OIDC reference).
# https://forgejo.org/docs/v15.0/user/actions/security-openid-connect/
locals {
  forgejo_ci_apps = toset([
    "chess-tactics",
    "eight-queens",
    "fzt-browser",
    "kill-me",
    "lights",
    "my-homepage",
    "spirelens",
    "tank-operator",
  ])

  # An app whose repository moved out of romaine-life: its jobs' OIDC subject names the new
  # owner, and its variables are read there. None today: ambience's site left ix/ambience for
  # romaine-life/ambience-site (ORD-964).
  forgejo_app_owners = {}

  # An app whose Forgejo repository isn't named for it: auth's service is
  # romaine-life/auth-service, outside ordos's world, since ordos/auth (the world's
  # romaine-auth crate) may build no deployed image (AUT-19, ORD-72).
  forgejo_app_repos = {
    auth = "auth-service"
    # ambience's site (ORD-964): ix/ambience became the painter's C, a world component.
    ambience = "ambience-site"
  }

  # Reference the existing registrations, rather than provisioning new apps or
  # service principals. These are the same apps exported as ARM_CLIENT_ID.
  forgejo_ci_applications = merge(
    { for name in local.forgejo_ci_apps : "${lookup(local.forgejo_app_owners, name, "romaine-life")}/${name}" => module.app_org[name].application_id },
    {
      "romaine-life/infra-bootstrap" = data.azuread_application.infra_ci.id
      "romaine-life/landing-page"    = data.azuread_application.main.id
    },
    # Repos that enabled Actions after the Forgejo 16 upgrade get the id-based
    # subject, repo:<owner>-<owner id>/<repo>-<repo id>:... (services/actions/auth.go
    # generateOIDCSub in Forgejo v17.0).
    {
      "romaine-life-2/terminal-share-173"    = module.app_org["terminal-share"].application_id
      "romaine-life-2/pokemon-generator-178" = module.app_org["pokemon-generator"].application_id
      "romaine-life-2/pokosmari-180"         = module.app_org["pokosmari"].application_id
      "romaine-life-2/dungeon-crawler-182"   = module.app_org["dungeon-crawler"].application_id
      "romaine-life-2/travel-190"            = module.app_org["travel"].application_id
      "romaine-life-2/auth-service-299"      = module.app_org["auth"].application_id
      "romaine-life-2/ambience-site-325"     = module.app_org["ambience"].application_id
    },
    # nelsong6/openbao and nelsong6/openproject had Actions before that upgrade: their
    # Actions units' config in Forgejo's database reads
    # {"OIDCSubjectFormat":"legacy-forgejo-v15"} (BAO-15, OPADMIN-37), so their jobs carry
    # the name-based subject.
    {
      "nelsong6/openbao"     = azuread_application.openbao_ci.id
      "nelsong6/openproject" = azuread_application.openproject_ci.id
    },
  )
}

resource "azuread_application_federated_identity_credential" "forgejo_ci_main" {
  for_each = local.forgejo_ci_applications

  application_id = each.value
  display_name   = "${split("/", each.key)[1]}-forgejo-actions-main"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://forgejo.romaine.life/api/actions"
  subject        = "repo:${each.key}:ref:refs/heads/main"
}

resource "azuread_application_federated_identity_credential" "forgejo_ci_pr" {
  for_each = local.forgejo_ci_applications

  application_id = each.value
  display_name   = "${split("/", each.key)[1]}-forgejo-actions-pr"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://forgejo.romaine.life/api/actions"
  subject        = "repo:${each.key}:pull_request"
}
