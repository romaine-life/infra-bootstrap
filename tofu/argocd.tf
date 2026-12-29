# Argo CD on infra-aks (PIPT-89). tofu installs it once: after that Argo CD manages itself from
# k8s/argocd (the argocd Application in k8s/apps), so the release takes no later change from
# here and is never uninstalled from here. The root app, the app of apps over k8s/apps, is the
# one piece Argo CD doesn't manage, so it is tofu's for good. The Docker Hub repository secret
# lets Argo CD pull OCI charts from Docker Hub as the account in romaine-kv.
#
# On a cluster with no Argo CD the root app can't be planned until the release has installed
# Argo CD's CRDs: kubernetes_manifest reads its kind from the cluster when it plans.

locals {
  # The release name, namespace and values Argo CD manages itself with.
  argocd_chart = one([for chart in yamldecode(file("${path.module}/../k8s/argocd/kustomization.yaml")).helmCharts : chart if chart.name == "argo-cd"])
  aks          = azurerm_kubernetes_cluster.cluster.kube_config[0]
}

provider "kubernetes" {
  host                   = local.aks.host
  client_certificate     = base64decode(local.aks.client_certificate)
  client_key             = base64decode(local.aks.client_key)
  cluster_ca_certificate = base64decode(local.aks.cluster_ca_certificate)
}

provider "helm" {
  kubernetes = {
    host                   = local.aks.host
    client_certificate     = base64decode(local.aks.client_certificate)
    client_key             = base64decode(local.aks.client_key)
    cluster_ca_certificate = base64decode(local.aks.cluster_ca_certificate)
  }
}

# The chart is the file argo-cd beside this one: argo-helm's argo-cd-9.5.2.tgz as published
# (sha256 6348e1ed5e7e83877a3034e9fecf5ae77570cb8913cd31ebb9f307fa87fac1cd), the version of
# the release imported from the cluster. The provider loads the chart on every plan, by the
# name an imported release records, a bare "argo-cd" it can only read as a path here. Never
# replace it with another version: the plan would take the new version as an upgrade of the
# live release. A new cluster gets 9.5.2, and Argo CD then moves itself to k8s/argocd's.
resource "helm_release" "argocd" {
  name             = local.argocd_chart.releaseName
  namespace        = local.argocd_chart.namespace
  create_namespace = true
  chart            = "argo-cd"
  values           = [file("${path.module}/../k8s/argocd/${local.argocd_chart.valuesFile}")]

  lifecycle {
    ignore_changes  = all
    prevent_destroy = true
  }
}

data "azurerm_key_vault_secret" "docker_hub" {
  for_each = toset(["username", "token"])

  name         = "docker-hub-${each.key}"
  key_vault_id = data.azurerm_key_vault.main.id
}

resource "kubernetes_secret_v1" "docker_hub_repo" {
  metadata {
    name      = "docker-hub-repo"
    namespace = local.argocd_chart.namespace
    labels = {
      "argocd.argoproj.io/secret-type" = "repository"
    }
  }

  depends_on = [helm_release.argocd]

  data = {
    type      = "helm"
    url       = "registry-1.docker.io"
    enableOCI = "true"
    username  = data.azurerm_key_vault_secret.docker_hub["username"].value
    password  = data.azurerm_key_vault_secret.docker_hub["token"].value
  }
}

resource "kubernetes_manifest" "root_app" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name       = "apps"
      namespace  = local.argocd_chart.namespace
      finalizers = ["resources-finalizer.argocd.argoproj.io"]
    }
    spec = {
      project = "default"
      source = {
        # Our own git, by the tailnet (k8s/argocd/home-git.yaml). A new cluster has no way there yet: nelsong6/home-cluster's switch/azure-source.sh fills
        # GitHub's copies and turns everything to them, until k8s/ix and k8s/argocd are in.
        repoURL        = "https://git.home.romaine.life/romaine-life/infra-bootstrap.git"
        targetRevision = "main"
        path           = "k8s/apps"
      }
      destination = {
        server = "https://kubernetes.default.svc"
      }
      syncPolicy = {
        automated = {
          prune    = true
          selfHeal = true
        }
      }
    }
  }

  depends_on = [helm_release.argocd]

  # kubectl created it; tofu takes its fields over.
  field_manager {
    force_conflicts = true
  }
}
