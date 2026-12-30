# Planned Features — Personal Cloud Router

| Item | Status | Notes |
|---|---|---|
| Optional Cloudflare Zero-Trust Tunnel (`cloudflared`) profile | in progress | Expose selected web apps behind Cloudflare Access with zero open WAN ports |
| Caddy Cloudflare DNS-01 wildcard TLS builder | in progress | Multi-stage `xcaddy` Dockerfile + example Caddyfile for private LAN/VPN HTTPS |
| Encrypted Docker volume & OPNsense config backup script | todo | Local + off-site encrypted backups (e.g., Restic/Borg) with dry-run mode |
| Optional Prometheus + Grafana monitoring Compose overlay | todo | Separate Compose profile to keep base stack lightweight |
| Automated healthcheck JSON output mode | todo | Machine-readable status output for monitoring integrations |
| VLAN & Suricata OPNsense config examples | todo | Reference rule sets for Trusted, IoT, Guest, and Server subnets |
