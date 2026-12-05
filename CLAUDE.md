# infra-bootstrap

Root infrastructure repo. Creates shared Azure resources (tofu) and manages the AKS cluster platform (ArgoCD + GitOps).

## Architecture

Two layers:

- **`tofu/`** — OpenTofu run by pipeline-templates' tofu suite (its `ci-tofu` topic, which `tofu/forgejo-repositories.tf` sets). Creates AKS cluster, VNet, ACR, DNS zone, Cosmos DB, App Configuration, Key Vault references, managed identity, federated credentials, Entra app registrations. Plan on PR, apply on push to main.
- **`k8s/`** — Kubernetes manifests managed by ArgoCD. Everything deployed to the cluster lives here. ArgoCD auto-syncs from git.

### Kubernetes Layout

```text
k8s/
  apps/              # ArgoCD Application manifests (one per component)
  argocd/            # Kustomize: Helm chart + ArgoCD-specific resources (cert, route, reference grant)
  cert-manager/      # Chart wrapper: subchart + ClusterIssuer template
  envoy-gateway/     # Chart wrapper: subchart + Gateway + GatewayClass templates
  external-dns/      # Chart wrapper: subchart + ExternalSecret for azure.json
  external-secrets/  # Chart wrapper: subchart + ClusterSecretStore template
```

### Chart Wrapper Pattern

Each component that needs config resources alongside its Helm chart gets a local wrapper: `Chart.yaml` declares the upstream chart as a dependency, `values.yaml` configures it, and `templates/` holds config resources (ClusterIssuer, ClusterSecretStore, Gateway, ExternalSecrets, etc.). ArgoCD points at the wrapper directory. Resources live alongside their concern.

### Secrets Flow

Tofu outputs → Key Vault → ExternalSecrets Operator → K8s Secrets. No manual `kubectl create secret`. `romaine-kv` is the platform/shared store; app-owned secrets belong in Key Vaults provisioned by the app repos, with matching External Secrets stores defined alongside the app chart. CI app registrations created here get subscription-scope Key Vault Administrator in both the workload and cluster subscriptions.

### Bootstrap

`tofu/argocd.tf` installs ArgoCD once on `infra-aks`, with the chart and values ArgoCD then self-manages from (`k8s/argocd`), and never changes or uninstalls that release afterwards; it also keeps the Docker Hub registry secret (from `romaine-kv`) and the root app, the app of apps over `k8s/apps/`, which ArgoCD doesn't manage itself. After that, ArgoCD owns everything. `.forgejo/workflows/checks.yaml` keeps the file conventions and the NATS chart guard; providers come from the tofu suite's shared set (pipeline-templates `suites/tofu/providers`).

## Cluster Components

- **AKS** (`infra-aks`) — Free tier, system-mode pool is `system`, pinned at one Standard_B2s_v2 (2 vCPU, 8 GiB) since the 2026-06-21 cost spin-down (`tofu/aks.tf`), Azure CNI Overlay, workload identity. The cluster intentionally runs mixed platform and app workloads in one pool; add a separate pool only for a concrete scheduling boundary such as GPU, spot, isolation, or a high-churn workload class. The one such pool is `chess_trainer` (`tofu/aks-trainer-pool.tf`), a scale-to-zero Standard_D8als_v7 for training jobs.
- **ACR** (`romainecr`) — Basic SKU, AcrPull for kubelet identity
- **Envoy Gateway** — Gateway API controller + shared Gateway with HTTP/HTTPS listeners
- **ExternalDNS** — Azure DNS via workload identity, watches HTTPRoute resources
- **cert-manager** — Let's Encrypt HTTP-01 via Gateway API
- **ExternalSecrets** — ClusterSecretStore for Key Vault, workload identity
- **ArgoCD** — GitOps, native OIDC SSO direct to auth.romaine.life (no Dex), Kustomize self-management
- **ServerSideApply** — Default sync option for all apps (large CRDs, AKS-injected labels)

## App Onboarding

The app module (`tofu/app/main.tf`) creates per-app: Azure AD app registration + service principal and OIDC federated credentials (its Forgejo CI's in `tofu/forgejo-ci.tf`, its Actions variables in `tofu/forgejo-variables.tf`). Tofu makes no GitHub API call: GitHub repositories and their settings are outside tofu (IB-15). Setting `ci_only = true` skips web roles.

## Tofu → workflow wiring

For values produced by tofu that an internal workflow needs (SP client IDs, storage account names, secret URIs), use `output "x" { value = ... }` + `tofu output -raw x` at runtime against this repo's state. State stays the single source of truth, no drift between vars and reality, rotations don't need a tofu re-apply just to push the new value. App repos read the state by minting their CI SP an OIDC Azure token and granting it `Storage Blob Data Reader` on `nelsontofu/tfstate` (see e.g. `tofu/agent-screenshots.tf::glimmung_ci_tfstate_reader`); the workflow then runs `tofu init -backend-config=...` against the infra-bootstrap state and reads outputs. The only Actions variables tofu writes are the Tier-0 ones a workflow needs *before* it can `tofu init` (`ARM_CLIENT_ID`, `ARM_TENANT_ID`, `ARM_SUBSCRIPTION_ID`), on Forgejo (`tofu/forgejo-variables.tf`).

## SSO

ArgoCD authenticates humans as a **native OIDC relying party** directly to **auth.romaine.life** (`oidc.config`, public client + PKCE via `enablePKCEAuthentication`, no client secret — same shape as Grafana). auth.romaine.life is the single source of truth for who gets in across every romaine.life app; it mirrors each user's platform `role` into a `groups` claim on the id_token, and ArgoCD RBAC maps `g, admin, role:admin`. The in-cluster **mcp-argocd** server authenticates to the ArgoCD API with an auth.romaine.life `role=service` JWT (minted via `/api/auth/exchange/k8s`, `sub=svc:mcp-argocd:mcp-argocd`), verified through the same `oidc.config` provider and mapped to `role:mcp-argocd` — so `scopes: '[groups, sub]'`. **Dex is fully retired** (`dex.enabled: false`); both humans and mcp-argocd go straight to auth.romaine.life. Grant/revoke admin by changing a user's role in auth.romaine.life — there is no email list in this repo. Admin fallback via local credentials.

## Related Repos

- **infra-bootstrap** (this repo) — root infrastructure + cluster platform
- **my-homepage**, **kill-me**, **plant-agent**, **investing**, **house-hunt**, **llm-explorer**, **ambience**, **tank-operator**, **glimmung**, **chess-tactics**, **pokemon-generator**, **pokosmari**, **dungeon-crawler**, **travel** — apps on AKS (each namespace + Deployment + HTTPRoute)
- **bender-world**, **eight-queens**, **lights**, **landing-page** — frontend-only SWAs (intentional, kept as SWAs)
- **macrocraft** — Godot RTS about programmable unit behavior; desktop game, repo + CI identity only (`ci_only`, no hosting)
- **pipeline-templates** — the shared CI suites

## Historical Notes

- The shared `api` repo hosted every app's backend routes until 2026-04-20; each app now owns its own K8s Deployment with inline routes. api repo is archived.
- Static Web Apps used to be the default hosting; apps that need backends migrated to AKS. SWAs remain for intentionally frontend-only apps.
- The shared Container App Environment (`infra-aca`) was decommissioned 2026-04-20 — all apps moved to AKS.

- **fzt-frontend** left Azure for home (FORGEJO-6) and now runs on the home cluster (nelsong6/home-cluster, HOMEINFRA-1) at fzt-frontend.home.romaine.life, its manifests in its own repository's `k8s/`, which the cluster's Argo CD syncs.
