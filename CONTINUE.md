# Continue — Personal Cloud Router

## Current State
- Repository visibility: **PUBLIC** (MIT License).
- Base stack: OPNsense/OpenWrt router docs + 13-service Docker Compose stack (`compose/docker-compose.yml`), Caddy reverse proxy (`compose/caddy/Caddyfile`), and Bash helper scripts (`scripts/install.sh`, `scripts/healthcheck.sh`).
- Hardened stack: personal/ISP specifics scrubbed, Compose/Caddy/scripts hardened, `.env.example` + `.gitignore` + CI `validate.yml` + public-safe operating docs in place.

## Local Validation Commands
```bash
bash -n scripts/install.sh scripts/healthcheck.sh
docker compose -f compose/docker-compose.yml config --quiet
```

## Next Steps
1. Review and merge the optional Cloudflare Zero-Trust Tunnel & Caddy DNS-01 TLS PR (`omni/cloudflare-zero-trust`).
2. Decide whether to rewrite public git history for earlier commits or keep the cleaned `main` branch going forward.
3. Keep all future PRs strictly free of personal data, ISP account specifics, private URLs, and real credentials.
