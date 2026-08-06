# 20 Cool Features of Your Own Personal Cloud

Having a personal cloud server you can SSH into transforms what you can do from home and remotely. Here are 20 features you get:

## Network & Security

1. **Network-Wide Ad Blocking** — AdGuard Home or Pi-hole blocks ads, trackers, and malware domains for every device on your network (phones, smart TV, IoT) without installing anything on them.

2. **Personal VPN (WireGuard)** — Connect to your home network from anywhere. Access your files, services, and local devices as if you were sitting at home. ~3x faster than OpenVPN.

3. **Mesh VPN (Tailscale)** — Connect multiple devices across locations into a secure mesh network. Your phone, laptop, and server all talk to each other directly, encrypted, anywhere.

4. **Custom DNS & DNS-over-HTTPS** — Run your own DNS resolver with caching for faster lookups, plus DNS-over-HTTPS/TLS to prevent ISP snooping on your browsing.

5. **Firewall Rules & Traffic Shaping** — OPNsense gives you enterprise-grade firewall rules. Block specific devices from the internet, prioritize gaming traffic, limit IoT device access, set up guest networks.

6. **Bandwidth Monitoring & SQM** — Active Queue Management (SQM/CAKE) eliminates bufferbloat, giving you lower latency in games even when someone else is streaming. Monitor per-device bandwidth usage.

## Media & Entertainment

7. **Personal Netflix (Jellyfin)** — Stream your own movies, TV shows, and music to any device. Jellyfin is fully open-source with no paywalls. Cast to Chromecast, AirPlay, or Roku.

8. **Media Automation (Sonarr/Radarr)** — Automatically grab new episodes and movies as they release. Manage your media library with metadata, posters, and subtitles.

9. **Self-Hosted Audiobook Server** — Audiobookshelf for your horror/splatterpunk audiobook collection with apps for iOS/Android, sync playback position across devices.

## Productivity & Files

10. **Personal Google Drive (Nextcloud)** — File sync, sharing, calendar, contacts, and document editing. Replace Google Drive/Dropbox entirely. 100% your data, no storage limits.

11. **Password Manager (Vaultwarden)** — Self-hosted Bitwarden-compatible password vault. Premium features (TOTP, file attachments, secure send) for free. Sync across all devices.

12. **Self-Hosted Notes & Wiki** — BookStack, Outline, or Obsidian Sync for your knowledge base. You already use Obsidian — host it with sync.

13. **Code Server (VS Code in Browser)** — Full VS Code accessible from any browser. Code from your iPad, phone, or any device with a browser. Your dev environment is always available.

## Automation & Development

14. **Docker Hosting Platform** — Run any containerized app. Portainer gives you a web UI to manage containers, images, volumes, and networks. Deploy new services in minutes.

15. **CI/CD Runner (GitHub Actions/Gitea)** — Run your own GitHub Actions runners or self-hosted Gitea with CI. Build, test, and deploy your code from your own hardware.

16. **API Gateway & Reverse Proxy** — Caddy or Traefik with automatic HTTPS (Let's Encrypt). Expose multiple services on one domain with SSL. You already use Caddy — extend it to your home lab.

17. **Home Automation (Home Assistant)** — Control smart lights, sensors, and IoT devices locally without cloud dependency. Automate routines, create dashboards, integrate with everything.

## Utility & Fun

18. **Personal Search Engine** — SearXNG aggregates results from multiple search engines with no tracking. Use it as your default search. You already explored this for your AI sovereignty stack.

19. **Game Server Hosting** — Run dedicated servers for Minecraft, Terraria, Factorio, or Valheim. Your friends connect and you control the mods and settings.

20. **Monitoring & Alerts (Uptime Kuma + Grafana)** — Monitor your services, get alerts when something goes down, visualize network traffic, system resources, and custom metrics on beautiful dashboards.

---

**Bonus:** Every service above runs on Docker and can be deployed with a single `docker-compose up -d`. See [`compose/docker-compose.yml`](../compose/docker-compose.yml) for starter configs.
