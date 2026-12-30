# Agent Working Agreement — Personal Cloud Router

<!-- omni:begin agents v1 -->
## Shared agent rules
1. Read `BRAIN.md`, `ROADMAP.md`, and `CONTINUE.md` before working. Do not redo finished work.
2. Check official upstream documentation before writing router, Docker, Caddy, or Cloudflare configuration.
3. Make the smallest change that works. Use a branch `omni/<topic>` and open a Draft PR (< 600 changed lines). Never push or merge directly to `main`.
4. Preview before apply: dry-run or diff first. Destructive actions require explicit maintainer approval.
5. Never print, log, hardcode, or commit secrets or real `.env` files. Use placeholder variable names only in `.env*.example`.
6. Finish by updating `CHANGELOG.md` and `CONTINUE.md`. Add durable technical facts to `BRAIN.md` under `## Facts learned`.
7. Route work cleanly: keep PR-sized repo changes focused on one concern per PR with clear `Needs human` checklists for dashboard/secret steps.
<!-- omni:end agents -->

## Repository-Specific Rules (PUBLIC REPOSITORY)
1. **Strict public-repo privacy:** Never include personal names, cities/states, ISP provider names/pricing/promo dates, phone numbers, private repository URLs, or real credentials in any file, workflow, commit message, or PR description.
2. **Validate before proposing a PR:**
   - Run `bash -n scripts/*.sh` on all shell scripts.
   - Run `docker compose -f compose/docker-compose.yml config --quiet` (must pass with zero warnings).
   - If touching Cloudflare overlay files, also validate with `CLOUDFLARE_TUNNEL_TOKEN=dummy_test_token docker compose -f compose/docker-compose.yml -f compose/docker-compose.cloudflare.yml --profile cloudflare config --quiet`.
3. **Lockout safety:** Scripts must never disable SSH password authentication unless explicitly requested and a non-empty `authorized_keys` file is verified.
4. **Free-first & ToS-aware:** Prefer open-source and free-tier options. Document Cloudflare ToS constraints (keep bulk video streaming such as Jellyfin on WireGuard/Tailscale).
5. **Conventional Commits:** Use `feat(...)`, `fix(...)`, `docs(...)`, `chore(...)` commit messages.
