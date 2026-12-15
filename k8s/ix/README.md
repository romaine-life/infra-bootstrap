# ix.romaine.life

The front door of the world's web pages (kb web-front-door-aks-tailnet,
ix-romaine-life-one-host-folders). Everything the world serves is a folder under the one
hostname ix.romaine.life. The shared Envoy gateway ends TLS here and passes each folder over
the tailnet to the world on a home PC, which serves it. Nothing of the world runs on AKS
beyond the tailnet connector.

- `certificate.yaml`, `listenerset.yaml`: the hostname's one certificate and HTTPS listener,
  as k8s/argocd and every app have theirs.
- `route-source.yaml`: `/source` (ix/source, the git service replacing Forgejo) goes to
  upstairspc with `/source` taken off, so source sees `/ix/house.git/info/refs` for
  `https://ix.romaine.life/source/ix/house.git`. Each new folder is a route of its own.
- `upstairspc.yaml`: the Service the routes name for upstairspc. Its pods are the tailnet
  connector, which forwards whatever reaches it to upstairspc's tailnet address; until the
  connector runs the Service has no endpoints and the gateway answers 503.
- `front-door-certificate.yaml`: how upstairspc knows a request comes from this gateway (kb
  ix-takes-no-anonymous-calls). A private CA of this namespace's, used for nothing else, signs the
  one certificate Envoy shows ix, `front-door`, and cert-manager renews it. ix trusts that CA and
  that name alone, both built into it. The CA's certificate, which is public, goes into ix/source's
  `release/access.json` as the gateway's `client_ca`. It is read from the certificate's request, so
  that no Secret is read for it:
  `kubectl -n ix get certificaterequests -o jsonpath='{range .items[?(@.spec.issuerRef.name=="front-door-ca")]}{.status.ca}{"\n"}{end}' | tail -1 | base64 -d`
- `upstairspc-source.yaml`: source's port as Envoy reaches it, showing that certificate and taking only
  ix's own, `upstairspc-source.crt`: a copy of `D:\Programs\ix\source\gateway.crt` on upstairspc, which
  is public. ix makes its key there once, and it never leaves the PC.
- `network-policy.yaml`: only the gateway's Envoy pods may reach the connector.

ExternalDNS makes ix.romaine.life's A record from the route's parent on Gateway `main`
(ExternalDNS doesn't follow ListenerSet parents), and cert-manager answers HTTP-01 through
that Gateway's port 80 listener.

`tailnet-connector.yaml` is that connector: a Tailscale node in kernel mode
(TS_TAILNET_TARGET_FQDN upstairspc), its node key kept in the Secret tailnet-connector-state.
It joins as tag:front-door through Tailscale's workload identity federation, with its own
service account token, so no key is stored anywhere.

What tag:front-door may reach on the tailnet (one rule per port: tag:pc:9443 for `/source`)
is in the tailnet's policy file, `tofu/tailnet-policy.hujson`, applied by
tofu (`tofu/tailnet.tf`, IB-27). A new folder's port is a rule there in the same change as its
route.
