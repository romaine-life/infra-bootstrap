terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
    azuread = {
      source = "hashicorp/azuread"
    }
    azapi = {
      source = "azure/azapi"
    }
    random = {
      source = "hashicorp/random"
    }
    # forgejo-variables.tf: the apps' Forgejo Actions variables, signed in by the job's token.
    # Nelson's fork of svalabs/forgejo (romaine-life/terraform-provider-forgejo), which adds
    # import for forgejo_repository_action_variable; published to Artifact Keeper.
    forgejo = {
      source = "artifacts.home.romaine.life/romaine-life/forgejo"
    }
    external = {
      source = "hashicorp/external"
    }
    # argocd.tf: Argo CD's install and root app on infra-aks.
    helm = {
      source = "hashicorp/helm"
    }
    kubernetes = {
      source = "hashicorp/kubernetes"
    }
  }
  backend "azurerm" {
    resource_group_name  = "infra"
    storage_account_name = "nelsontofu"
    container_name       = "tfstate"
    key                  = "infra-bootstrap.tfstate"
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  use_oidc                        = true
  resource_provider_registrations = "none"
}

provider "azurerm" {
  alias = "cluster"

  features {}
  use_oidc                        = true
  subscription_id                 = var.cluster_subscription_id != "" ? var.cluster_subscription_id : null
  resource_provider_registrations = "none"
}

provider "azapi" {
  use_oidc = true
}

provider "azapi" {
  alias = "cluster"

  use_oidc        = true
  subscription_id = var.cluster_subscription_id != "" ? var.cluster_subscription_id : null
}

provider "azuread" {
  use_oidc = true
}
