# BRAIN — Personal Cloud Router

<!-- omni:begin core v1 (public-safe summary; private hub URLs omitted) -->
## Shared core (public-safe)
- This repo: Personal Cloud Router (`personal-cloud-router`) — **PUBLIC** MIT-licensed self-hosting & router framework.
- Rules: one PR per concern (< 600 changed lines). Never push or merge directly to `main`. Never commit secrets, `.env` files, personal profile data, ISP account details, or private repository URLs.
- Free tiers first: prefer open-source self-hosted components and free-tier edge tooling; never enable paid services without explicit maintainer approval.
- Operating docs: `BRAIN.md`, `ROADMAP.md`, `CHANGELOG.md`, `PLANNEDFEATURES.md`, `CONTINUE.md`, plus `AGENTS.md`.
<!-- omni:end core -->

## Project Summary
- Budget-friendly self-hosted router/firewall (OPNsense / OpenWrt) and Docker Compose personal cloud stack (Caddy, Portainer, AdGuard Home, Nextcloud, Vaultwarden, Jellyfin, Audiobookshelf, code-server, Gitea, Home Assistant, Uptime Kuma, SearXNG).
- Supports optional free-tier Cloudflare Zero-Trust Tunnel (`cloudflared`) and Caddy DNS-01 ACME for zero-open-WAN-port deployments.

## Facts learned
- 2026-12-29: This repository is **PUBLIC**; all docs, scripts, workflows, and commit messages must remain generic and free of personal names, locations, ISP billing/account specifics, private repo URLs, or secrets.
- 2026-12-29: `homeassistant` runs with `network_mode: host`, so `caddy` requires `extra_hosts: ["host.docker.internal:host-gateway"]` and `reverse_proxy host.docker.internal:8123`.
- 2026-12-29: `scripts/install.sh` must never disable SSH password authentication automatically before a non-empty `authorized_keys` file is verified (use explicit `--harden-ssh`).
- 2026-12-29: Keep heavy media streaming (such as Jellyfin video) on private WireGuard or Tailscale VPN tunnels rather than proxying bulk non-HTML video through Cloudflare Tunnel.
