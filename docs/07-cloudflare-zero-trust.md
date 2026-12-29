# Cloudflare Zero-Trust Tunnel & Private DNS-01 TLS

This guide adds optional, **free-tier** Cloudflare integration to the personal cloud stack using two complementary patterns:

1. **Cloudflare Tunnel (`cloudflared`) + Cloudflare Access:** Remote HTTPS access to selected web apps with **zero open WAN ports** — works reliably behind residential CGNAT, double NAT, or dynamic IPs.
2. **Caddy Cloudflare DNS-01 ACME:** Valid, browser-trusted Let's Encrypt wildcard certificates (`*.home.example.com`) for **private LAN, WireGuard, and Tailscale services** without exposing ports 80 or 443 to the internet.

> **Free-tier friendly:** Both Cloudflare Tunnel and Cloudflare Access (up to 50 users) are included on Cloudflare's free plan. You only need a domain using Cloudflare DNS.

---

## Architecture Overview

```text
[Remote Browser]
   │  HTTPS (Cloudflare Access policy: email OTP / SSO)
   ▼
[Cloudflare Edge] ◄══ Outbound encrypted tunnel (zero open router ports) ══ [cloudflared container]
                                                                                   │ (Docker `cloud` network)
                                                                                   ├──▶ vaultwarden:80
                                                                                   ├──▶ nextcloud:80
                                                                                   ├──▶ gitea:3000
                                                                                   ├──▶ uptime-kuma:3001
                                                                                   └──▶ code-server:8080

[LAN / WireGuard / Tailscale Client]
   │  Local DNS (*.home.example.com -> private server IP)
   ▼
[Caddy + cloudflare-dns plugin] ──▶ Valid Let's Encrypt TLS via DNS-01 TXT challenge (no WAN exposure)
   └──▶ jellyfin:8096, audiobookshelf:13378, host.docker.internal:8123 (Home Assistant), etc.
```

---

## 1. Cloudflare Tunnel (`cloudflared`) Setup

The optional overlay [`compose/docker-compose.cloudflare.yml`](../compose/docker-compose.cloudflare.yml) defines a `cloudflared` container on the `cloud` Docker network behind the `cloudflare` profile. It **fails closed** if `CLOUDFLARE_TUNNEL_TOKEN` is missing.

### Start the stack with Cloudflare Tunnel

1. Copy the template variables from [`compose/.env.cloudflare.example`](../compose/.env.cloudflare.example) into your local untracked `compose/.env` file and set `CLOUDFLARE_TUNNEL_TOKEN`.
2. Validate the merged Compose configuration before starting:

```bash
docker compose \
  -f compose/docker-compose.yml \
  -f compose/docker-compose.cloudflare.yml \
  --env-file compose/.env \
  --profile cloudflare \
  config --quiet
```

3. Start the stack:

```bash
docker compose \
  -f compose/docker-compose.yml \
  -f compose/docker-compose.cloudflare.yml \
  --env-file compose/.env \
  --profile cloudflare \
  up -d
```

### Recommended Public Hostname Routes (in Cloudflare Dashboard)

Because `cloudflared` joins the internal `cloud` Docker network, route directly to internal container hostnames without publishing extra host ports:

| Public Hostname | Service Target | Access Policy |
|---|---|---|
| `vault.example.com` | `http://vaultwarden:80` | Cloudflare Access (optional: bypass `/api` if using mobile Bitwarden clients, or require WireGuard/WARP) |
| `cloud.example.com` | `http://nextcloud:80` | Cloudflare Access or Nextcloud 2FA + strict rate limits |
| `git.example.com` | `http://gitea:3000` | Cloudflare Access (email OTP / GitHub SSO) |
| `status.example.com` | `http://uptime-kuma:3001` | Cloudflare Access (admin email allowlist) |
| `code.example.com` | `http://code-server:8080` | **Strongly recommended:** Cloudflare Access required |

---

## 2. Cloudflare Access (Zero Trust Authentication)

Before exposing admin or personal tools (`code-server`, `uptime-kuma`, `gitea`, `portainer`), put **Cloudflare Access** in front of each hostname:

- Free tier supports **up to 50 users** with one-time email PINs or identity providers (GitHub, Google, etc.).
- Unauthenticated requests are blocked at Cloudflare's edge before ever reaching your home connection.
- Keep `portainer` (`:9443`) LAN/VPN-only whenever possible; it mounts `/var/run/docker.sock` and should never be publicly reachable without strict Zero-Trust controls.

---

## 3. Private LAN & VPN Wildcard TLS (Caddy DNS-01)

Self-signed certificates cause browser warnings and break features like Vaultwarden passkeys/WebAuthn. With Cloudflare DNS-01 ACME, Caddy proves domain ownership by creating a temporary DNS TXT record — **no inbound port 80/443 forwarding required**:

1. Copy [`compose/caddy/Caddyfile.cloudflare.example`](../compose/caddy/Caddyfile.cloudflare.example) to `compose/caddy/Caddyfile.cloudflare`.
2. Add a scoped `CLOUDFLARE_API_TOKEN` (`Zone -> DNS -> Edit` for your single zone only) and `CLOUDFLARE_DOMAIN` to `compose/.env`.
3. Uncomment the optional `caddy:` build override in [`compose/docker-compose.cloudflare.yml`](../compose/docker-compose.cloudflare.yml), which builds [`compose/caddy/Dockerfile.cloudflare`](../compose/caddy/Dockerfile.cloudflare) (`xcaddy build --with github.com/caddy-dns/cloudflare`).
4. Add a wildcard DNS rewrite in AdGuard Home or OPNsense Unbound pointing `*.home.example.com` to your server's private LAN IP (or Tailscale/WireGuard IP).
5. Build and restart Caddy (note: because Docker Compose validates required variables across the overlay file at parse time, either have `CLOUDFLARE_TUNNEL_TOKEN` set in `compose/.env` or comment out the `cloudflared` service if you only want local DNS-01 TLS without a Tunnel):

```bash
docker compose \
  -f compose/docker-compose.yml \
  -f compose/docker-compose.cloudflare.yml \
  --env-file compose/.env \
  up -d --build caddy
```

---

## 4. Cloudflare Terms of Service & Media Streaming (Important!)

> **Keep Jellyfin and bulk media streaming on WireGuard or Tailscale — NOT Cloudflare Tunnel.**

Cloudflare's free CDN/Tunnel proxy is designed for web applications and HTML/API traffic. Proxying disproportionate volumes of non-HTML content such as continuous high-bitrate video streaming (for example, Jellyfin movies/TV) can violate Cloudflare's Service-Specific Terms and lead to rate-limiting or account suspension.

- **Use Cloudflare Tunnel + Access for:** lightweight personal web apps (`vaultwarden`, `gitea`, `uptime-kuma`, `code-server`, small `nextcloud` docs/calendars).
- **Use WireGuard (OPNsense) or Tailscale for:** `jellyfin`, large `nextcloud` media transfers, `portainer`, SSH, and router administration.

---

## Needs Human (Dashboard & Secret Setup Checklist)

Nothing in this repository connects to Cloudflare automatically or stores credentials. To enable it on your own host:

- [ ] Add your domain to a free Cloudflare account (DNS managed by Cloudflare).
- [ ] In **Cloudflare Zero Trust Dashboard -> Networks -> Tunnels -> Create a tunnel -> Cloudflared**, create a tunnel and copy the generated token into local `compose/.env` as `CLOUDFLARE_TUNNEL_TOKEN=...` (never commit `.env`).
- [ ] In the tunnel's **Public Hostname** tab, map only the lightweight web services you want exposed (exclude Jellyfin video streaming).
- [ ] In **Zero Trust -> Access -> Applications -> Add an application (Self-hosted)**, attach an email-allowlist policy to every admin/private hostname.
- [ ] *(Optional for private LAN wildcard TLS)* In **Cloudflare Dashboard -> My Profile -> API Tokens -> Create Token**, create a token restricted strictly to **Zone -> DNS -> Edit** for your single zone and save it in local `compose/.env` as `CLOUDFLARE_API_TOKEN=...`.
- [ ] *(Optional for private LAN wildcard TLS)* Configure a split-horizon DNS rewrite (`*.home.example.com` -> server LAN IP) in AdGuard Home or OPNsense Unbound.
