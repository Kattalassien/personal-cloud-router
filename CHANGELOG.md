# Changelog — Personal Cloud Router

All notable changes to this repository are documented here.

## [Unreleased]
- Scrub personal profile and ISP specifics across documentation and scripts.
- Harden `compose/docker-compose.yml` (remove deprecated `version`, parameterize `VAULTWARDEN_DOMAIN`, add Caddy `host-gateway`), fix `compose/caddy/Caddyfile` Home Assistant upstream, and add `compose/.env.example` + `.gitignore`.
- Fix `scripts/install.sh` (`docker compose version` check and lockout-safe `--harden-ssh` guard) and `scripts/healthcheck.sh` (HTTPS Portainer check and Caddy `:80` probe).
- Add `.github/workflows/validate.yml` CI workflow and public-safe operating docs (`BRAIN.md`, `ROADMAP.md`, `CHANGELOG.md`, `PLANNEDFEATURES.md`, `CONTINUE.md`, `AGENTS.md`).

## [0.1.0] - 2026-08-06
- Initial public release of the Personal Cloud + Firewall/VPN/Adblock Router framework.
- Added hardware guides, network topologies, software stack reference, phased roadmap, source map, and feature overview in `docs/`.
- Added 13-service starter `compose/docker-compose.yml`, `compose/caddy/Caddyfile`, `firewall/README.md`, and `scripts/{install,healthcheck}.sh`.
