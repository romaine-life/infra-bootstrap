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
