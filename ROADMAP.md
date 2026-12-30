# Roadmap — Personal Cloud Router

Tracks repository-level milestones synced with the detailed phased guide in [`docs/04-roadmap.md`](docs/04-roadmap.md).

| Phase | Item | Status | Notes |
|---|---|---|---|
| P0 | Hardware options, network topologies, software stack, and starter Compose docs | done | Initial framework docs and 13-service starter Compose stack |
| P1 | Privacy scrub, Compose/Caddy/script hardening, `.env.example`, and CI validation | done | Scrub personal/ISP specifics, fix `install.sh` SSH guard, `healthcheck.sh`, and `validate.yml` |
| P2 | Operating docs parity (`BRAIN.md`, `ROADMAP.md`, `AGENTS.md`, etc.) | done | Public-safe operating docs with zero private URLs or personal data |
| P3 | Optional Cloudflare Zero-Trust Tunnel (`cloudflared`) & Caddy DNS-01 TLS overlay | in progress | Separate Compose overlay (`--profile cloudflare`), `Dockerfile.cloudflare`, and guide |
| P4 | Backup & restore scripts (OPNsense config + Docker volumes) | todo | Automated encrypted backup workflow with restore verification |
| P5 | Expanded OPNsense/VLAN rule templates & Suricata hardening examples | todo | Isolated Trusted, IoT, Guest, and Server VLAN examples |
| P6 | Monitoring stack overlay (Prometheus + Grafana dashboards) | todo | Optional Compose profile for host and container metrics |
