import {
  to = module.app_org["house-hunt"].github_repository.repo
  id = "house-hunt"
}

import {
  to = module.app_org["fzt-terminal"].github_repository.repo
  id = "fzt-terminal"
}

import {
  to = module.app_org["mcp-tank-operator"].github_repository.repo
  id = "mcp-tank-operator"
}

# mcp-auth: pre-created via `gh repo create` so the scaffold could land
# before this PR — see initial commit in romaine-life/mcp-auth. Tofu adopts
# the existing repo on next apply.
import {
  to = module.app_org["mcp-auth"].github_repository.repo
  id = "mcp-auth"
}

# mcp-grafana: pre-created so the MCP scaffold could land before the
# infra-bootstrap PR adopts the repo into the per-app module.
import {
  to = module.app_org["mcp-grafana"].github_repository.repo
  id = "mcp-grafana"
}

# pokosmari's GitHub copy was created as the Forgejo push mirror's target before this PR
# (SES-234); the import adopts it into the per-app module.
import {
  to = module.app_org["pokosmari"].github_repository.repo
  id = "pokosmari"
}

# Argo CD, its Docker Hub repository secret and the root app, installed by the argocd.yaml
# workflow until tofu took them over (argocd.tf, PIPT-89).
import {
  to = helm_release.argocd
  id = "argocd/argocd"
}

import {
  to = kubernetes_secret_v1.docker_hub_repo
  id = "argocd/docker-hub-repo"
}

import {
  to = kubernetes_manifest.root_app
  id = "apiVersion=argoproj.io/v1alpha1,kind=Application,namespace=argocd,name=apps"
}
