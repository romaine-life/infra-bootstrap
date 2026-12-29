# ArgoCD GitHub App

ArgoCD uses a dedicated org-owned GitHub App for repository credentials and
push webhooks. This app is separate from `infra-bootstrap-github-app`, from
Tank's host app, and from app-specific runtime apps such as Glimmung.

Key Vault secrets in `ng6-argocd`:

- `argocd-github-app-id`
- `argocd-github-app-installation-id`
- `argocd-github-app-private-key`
- `argocd-github-webhook-secret`

Create the app through the GitHub App manifest flow. Do not rely on settings
page query parameters for webhook events; GitHub can ignore them silently.

```json
{
  "name": "romaine-life-argocd",
  "url": "https://argocd.romaine.life",
  "hook_attributes": {
    "url": "https://argocd.romaine.life/api/webhook"
  },
  "redirect_url": "http://localhost:9/github-app-manifest-callback",
  "public": false,
  "default_permissions": {
    "contents": "read",
    "metadata": "read"
  },
  "default_events": [
    "push"
  ]
}
```

Install it on the `romaine-life` organization, all repositories. After
creation, write the app id, installation id, and private key into the Key Vault
secrets above, and set the app webhook secret to the value in
`argocd-github-webhook-secret`.

# Our own git

Since 2026-12-29 every Application of ours reads from git-service at home, https://git.home.romaine.life, through the tailnet, and no longer from GitHub's
copies: `home-git.yaml` here is the sign-in, `k8s/ix/home-git.yaml` the way. git-service tells Argo CD of each push (Gogs's message, signed with
`webhook.gogs.secret`), and Argo CD deploys it seconds later; it also looks by itself every five minutes. With home away the sites run on and see no new
release. nelsong6/home-cluster's `switch/azure-source.sh` turns all of them to GitHub's copies and back.

The GitHub App above is what Argo CD reads those copies with. It stays for that.
