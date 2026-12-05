terraform {
  required_providers {
    azuread = {
      source = "hashicorp/azuread"
    }
    azurerm = {
      source = "hashicorp/azurerm"
      # `azurerm.cluster` lets this module grant role assignments / write
      # resources in the cluster's subscription (var.cluster_subscription_id)
      # using a provider configured with that sub. The root module is
      # required to pass it through `providers = { azurerm.cluster = ... }`.
      configuration_aliases = [azurerm.cluster]
    }
  }
}

# ── Core variables (all apps) ───────────────────────────────────────

variable "name" {
  type = string
}

variable "key_vault_name" {
  type = string
}

variable "key_vault_id" {
  type = string
}

variable "arm_tenant_id" {
  type = string
}

variable "arm_subscription_id" {
  type = string
}

variable "cluster_subscription_id" {
  description = "Azure subscription ID for the AKS cluster. Per-app SPs get Owner here unconditionally — app-specific cluster-scope grants (workload UAMIs, federated credentials, etc.) belong in the app's own tofu, not in infra-bootstrap, and Owner is what enables that."
  type        = string
}

variable "default_branch" {
  type    = string
  default = "main"
}

variable "github_owner" {
  description = "Owner of the app's GitHub repository, for its GitHub Actions federated credentials."
  type        = string
  default     = "romaine-life"
}

variable "github_owner_id" {
  description = "Numeric GitHub ID of github_owner, for the durable-ID federated credential subjects."
  type        = number
}

variable "github_repo_id" {
  description = "Numeric GitHub ID of the app's repository, for the durable-ID federated credential subjects."
  type        = number
}

variable "ci_only" {
  description = "When true, only create OIDC identity + KV read access (no web app roles)."
  type        = bool
  default     = false
}

# ── Optional capability opt-ins ──────────────────────────────────────
# Independent of ci_only. Each flag turns on the specific Azure plumbing
# required for a downstream capability. Defaults are
# false; the root module enables them per-app via locals.

variable "tfstate_access" {
  description = "When true, grant Storage Blob Data Contributor at subscription scope so this app's CI SP can read/write the shared `nelsontofu` state backend. Required for any repo that runs its own `tofu` pipeline."
  type        = bool
  default     = false
}

variable "manages_subscription_resources" {
  description = "When true, grant Contributor at subscription scope so this app's CI SP can create/update/destroy ordinary ARM resources (managed identities, federated credentials, key vault secrets at control-plane, Cosmos data-plane role assignments, Postgres Flexible Server admins, etc.). Excludes role assignment write — that's gated separately on `manages_role_assignments`. Required for any repo whose `tofu` plan creates Azure resources."
  type        = bool
  default     = false
}

variable "manages_role_assignments" {
  description = "When true, grant Role Based Access Control Administrator at subscription scope so this app's CI SP can create/destroy `azurerm_role_assignment` resources. Contributor explicitly excludes role assignment write, so apps whose `tofu` declares role assignments need this in addition to `manages_subscription_resources`."
  type        = bool
  default     = false
}

# ── Web-only variables (ignored when ci_only = true) ────────────────

variable "app_config_id" {
  type    = string
  default = ""
}

variable "cosmos_account_id" {
  type    = string
  default = ""
}

variable "cosmos_account_name" {
  type    = string
  default = ""
}

variable "cosmos_resource_group_name" {
  type    = string
  default = ""
}

variable "extra_graph_app_role_values" {
  description = "Additional Microsoft Graph application role values to grant to the app CI service principal."
  type        = set(string)
  default     = []
}

# ── Core resources (all apps) ──────────────────────────────────────

# `azuread_client_config` resolves to whichever identity is currently
# running this apply — i.e. infra-bootstrap's own tofu CI SP. Used below
# to register that SP as owner of every per-app Application + Service
# Principal we create, so the same SP that creates them can also destroy
# them on a future apply via `Application.ReadWrite.OwnedBy`.
data "azuread_client_config" "current" {}

# Per-app Azure AD application + service principal
resource "azuread_application" "app" {
  display_name = var.name
  # Microsoft Graph implicitly adds the creator as an Application owner on
  # POST /applications, but setting it explicitly here makes the behavior
  # contractual rather than implicit and keeps Application and Service
  # Principal owners symmetrical.
  owners = [data.azuread_client_config.current.object_id]
}

resource "azuread_service_principal" "app" {
  client_id = azuread_application.app.client_id
  # Unlike Application, the Graph SP creation endpoint does NOT
  # implicitly assign an owner — `azuread_service_principal` docs:
  # "By default, no owners are assigned." Without this line, every SP
  # the for_each created has empty owners, so the corresponding
  # `Application.ReadWrite.OwnedBy` permission on `infra_ci` doesn't
  # allow deleting them on a later destroy (Graph 403). That's what
  # left the `tank-operator-oauth` / `tank-operator-oauth-test` SPs
  # un-destroyable in tank-operator's tofu state after #471. Setting
  # this on every new SP closes the gap; existing SPs in the for_each
  # gain an owner in-place on the next apply.
  owners = [data.azuread_client_config.current.object_id]
}

# Key Vault Administrator at subscription scope. These app registrations are
# CI principals; app repos own their app-specific vaults and should not need a
# per-vault bootstrap grant before writing secrets. Runtime identities
# (External Secrets, pods, MCP servers, etc.) still get narrow app-owned grants
# in the repo that provisions the vault.
resource "azurerm_role_assignment" "keyvault_admin_workload_subscription" {
  scope                = "/subscriptions/${var.arm_subscription_id}"
  role_definition_name = "Key Vault Administrator"
  principal_id         = azuread_service_principal.app.object_id
}

resource "azurerm_role_assignment" "keyvault_admin_cluster_subscription" {
  provider             = azurerm.cluster
  scope                = "/subscriptions/${var.cluster_subscription_id}"
  role_definition_name = "Key Vault Administrator"
  principal_id         = azuread_service_principal.app.object_id
}

# Subscription Contributor — broad ARM resource management. Opt-in via
# var.manages_subscription_resources. Does NOT grant role assignment
# write (that's gated on var.manages_role_assignments via the resource
# below); Contributor explicitly excludes Microsoft.Authorization/*.
resource "azurerm_role_assignment" "subscription_contributor" {
  count                = var.manages_subscription_resources ? 1 : 0
  scope                = "/subscriptions/${var.arm_subscription_id}"
  role_definition_name = "Contributor"
  principal_id         = azuread_service_principal.app.object_id
}

# Role Based Access Control Administrator — needed to create/destroy
# `azurerm_role_assignment` resources. Opt-in via
# var.manages_role_assignments.
resource "azurerm_role_assignment" "rbac_admin" {
  count                = var.manages_role_assignments ? 1 : 0
  scope                = "/subscriptions/${var.arm_subscription_id}"
  role_definition_name = "Role Based Access Control Administrator"
  principal_id         = azuread_service_principal.app.object_id
}

# Cluster subscription Owner — always-on for every per-app SP whenever the
# cluster lives in a different sub than the workload subscription. Owner
# (not Contributor + RBAC Admin) so each app's tofu can do whatever it
# needs against its own cluster-scope resources: write role assignments on
# the cluster for its workload UAMI (e.g. runCommand), federate new pod
# identities to the cluster OIDC issuer, etc. — without infra-bootstrap
# having to know about each app's specific needs.
#
# This replaces the historical anti-pattern of granting app-specific
# identities directly from infra-bootstrap/tofu/aks.tf (see the deleted
# `mcp_azure_personal_cluster_contributor` resource): app-specific grants
# belong in the app's own tofu.
#
# Skipped when cluster sub == workload sub (no dedicated cluster sub) —
# the existing workload-sub opt-in flags already cover that case.
resource "azurerm_role_assignment" "cluster_subscription_owner" {
  provider             = azurerm.cluster
  count                = var.cluster_subscription_id != "" && var.cluster_subscription_id != var.arm_subscription_id ? 1 : 0
  scope                = "/subscriptions/${var.cluster_subscription_id}"
  role_definition_name = "Owner"
  principal_id         = azuread_service_principal.app.object_id
}

# OIDC federated credentials for the app's GitHub Actions — default branch + pull requests.
# Tofu no longer reads GitHub (IB-15): the repository's owner, its owner's numeric ID and the
# repository's numeric ID are fixed values, recorded from the state the GitHub provider left.
locals {
  github_full_name = "${var.github_owner}/${var.name}"
  github_durable   = "${var.github_owner}@${var.github_owner_id}/${var.name}@${var.github_repo_id}"
}

resource "azuread_application_federated_identity_credential" "github_actions_main" {
  application_id = azuread_application.app.id
  display_name   = "${var.name}-github-actions-${var.default_branch}"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${local.github_full_name}:ref:refs/heads/${var.default_branch}"
}

resource "azuread_application_federated_identity_credential" "github_actions_pr" {
  application_id = azuread_application.app.id
  display_name   = "${var.name}-github-actions-pr"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${local.github_full_name}:pull_request"
}

# GitHub mints repos created after its durable-ID OIDC rollout with subjects
# embedding immutable numeric IDs (repo:OWNER@ownerid/REPO@repoid:...), and on
# those repos no subject-claim customization template restores the classic
# form (verified on crenellation, the org's first post-rollout repo — its CI
# failed Azure login with AADSTS700213 three times, template pinned or not).
# Pre-rollout repos still present classic subjects. Register both forms: FIC
# matching is exact, so whichever form a repo doesn't present is inert.
resource "azuread_application_federated_identity_credential" "github_actions_main_durable" {
  application_id = azuread_application.app.id
  display_name   = "${var.name}-github-actions-${var.default_branch}-durable"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${local.github_durable}:ref:refs/heads/${var.default_branch}"
}

resource "azuread_application_federated_identity_credential" "github_actions_pr_durable" {
  application_id = azuread_application.app.id
  display_name   = "${var.name}-github-actions-pr-durable"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${local.github_durable}:pull_request"
}

# ── Tofu state backend access (opt-in via var.tfstate_access) ──────
# Lives in the parent module so a ci_only app like mcp-azure-personal
# can opt in without becoming a web app. Previously these two resources
# lived in the web sub-module, gated implicitly on `ci_only = false`;
# `tofu/app/moved.tf` carries the state addresses forward.

resource "azurerm_role_assignment" "storage_blob_contributor" {
  count                = var.tfstate_access ? 1 : 0
  scope                = "/subscriptions/${var.arm_subscription_id}"
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.app.object_id
}

# ── Web app resources (skipped when ci_only = true) ────────────────

module "web" {
  source = "./web"
  count  = var.ci_only ? 0 : 1

  repo_name                   = var.name
  repo_full_name              = local.github_full_name
  principal_id                = azuread_service_principal.app.object_id
  application_id              = azuread_application.app.id
  arm_subscription_id         = var.arm_subscription_id
  key_vault_id                = var.key_vault_id
  app_config_id               = var.app_config_id
  cosmos_account_id           = var.cosmos_account_id
  cosmos_account_name         = var.cosmos_account_name
  cosmos_resource_group_name  = var.cosmos_resource_group_name
  extra_graph_app_role_values = var.extra_graph_app_role_values
}
