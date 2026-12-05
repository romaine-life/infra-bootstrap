# ============================================================================
# Landing Page CI/CD
# ============================================================================
# The landing page itself runs in AKS (namespace `landing-page`, ArgoCD app
# at k8s/apps/landing-page.yaml, source manifests in romaine-life/landing-page).
# This file owns the federated identity that lets that repo's GitHub Actions
# push images to ACR via OIDC; tofu no longer manages the GitHub repository
# or its Actions variables (IB-15). The previous Static Web
# App + apex A record + custom domain were retired when the splash moved to
# AKS — apex DNS for romaine.life is now created by external-dns from the
# landing-page HTTPRoute hostname.
# ============================================================================

data "azuread_application" "main" {
  client_id = data.azurerm_client_config.current.client_id
}

resource "azuread_application_federated_identity_credential" "landing_page_github_actions_main" {
  application_id = data.azuread_application.main.id
  display_name   = "landing-page-github-actions-main"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:romaine-life/landing-page:ref:refs/heads/main"
}

resource "azuread_application_federated_identity_credential" "landing_page_github_actions_prod" {
  application_id = data.azuread_application.main.id
  display_name   = "landing-page-github-actions-prod"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:romaine-life/landing-page:environment:prod"
}
