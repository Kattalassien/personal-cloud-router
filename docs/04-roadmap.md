# Phased Implementation Roadmap

## Phase 0: Planning (Week 1)
- [ ] Review hardware options in [01-hardware-options.md](01-hardware-options.md)
- [ ] Choose network topology in [02-network-topologies.md](02-network-topologies.md)
- [ ] Set budget and order hardware
- [ ] Download OPNsense ISO and Docker images
- [ ] Back up current network config (existing router settings, passwords)

## Phase 1: Basic Router (Week 2)
- [ ] Receive hardware
- [ ] Install OPNsense
- [ ] Configure WAN (ISP modem) and LAN
- [ ] Set up DHCP server
- [ ] Switch existing Wi-Fi router to Access Point mode (or connect dedicated AP)
- [ ] Put ISP modem/gateway into bridge mode (via modem UI or ISP support)
- [ ] Verify internet works through new setup
- [ ] Return ISP rental router (if applicable, to stop monthly rental fees)
- [ ] Configure SSH access to OPNsense

## Phase 2: Network Hardening (Week 3)
- [ ] Install AdGuard Home plugin (network-wide ad blocking)
- [ ] Configure Unbound DNS with caching
- [ ] Set up SQM/CAKE for bufferbloat (lower gaming latency)
- [ ] Configure firewall rules (default deny inbound)
- [ ] Enable SSH key-only auth
- [ ] Set up VLANs (Trusted, IoT, Guest)
- [ ] Configure WireGuard VPN
- [ ] Install Suricata IDS/IPS (optional)

## Phase 3: Cloud Foundation (Week 4)
- [ ] Install Docker and Docker Compose
- [ ] Deploy Portainer (container management)
- [ ] Deploy Caddy (reverse proxy with auto HTTPS)
- [ ] Configure local DNS entries for services
- [ ] Set up Uptime Kuma (monitoring)
- [ ] Create backup strategy

## Phase 4: Core Services (Weeks 5-6)
- [ ] Deploy Nextcloud (file sync, calendar, contacts)
- [ ] Deploy Vaultwarden (password manager)
- [ ] Deploy Jellyfin (media streaming)
- [ ] Deploy Audiobookshelf (audiobook server)
- [ ] Migrate data to Nextcloud
- [ ] Import passwords to Vaultwarden
- [ ] Copy media library to Jellyfin

## Phase 5: Development & Automation (Weeks 7-8)
- [ ] Deploy code-server (VS Code in browser)
- [ ] Deploy Gitea (self-hosted Git)
- [ ] Set up GitHub Actions self-hosted runner
- [ ] Deploy SearXNG (privacy search)
- [ ] Configure Home Assistant (if smart devices)
- [ ] Deploy Ollama (local LLM hosting)

## Phase 6: Advanced (Future)
- [ ] Media automation (Sonarr, Radarr, Prowlarr)
- [ ] Grafana + Prometheus (metrics dashboards)
- [ ] Tailscale mesh VPN (multi-device)
- [ ] Custom PCB for power monitoring (optional, advanced)
- [ ] Rack mount setup (if expanding)
- [ ] Secondary server for redundancy
- [ ] Off-site backup to cloud storage

## Budget Timeline

| Phase | Est. Cost | Savings |
|---|---|---|
| Phase 0-1 | $0-150 (hardware) | -$10/mo typical (return ISP rental router) |
| Phase 2 | $0 (software only) | - |
| Phase 3 | $0-20 (USB drive for backup) | - |
| Phase 4 | $0-50 (storage upgrade) | - |
| Phase 5 | $0 (software only) | - |
| Phase 6 | $50-200+ (optional hardware) | - |
| **Total Year 1** | **$50-200** | **$120/yr savings** |
| **Net Year 1** | **-$70 to +$80** | (savings offset hardware cost) |

## Monthly Savings After Setup

| Item | Monthly Savings |
|---|---|
| ISP router/Wi-Fi rental fee removed (typical) | $5-15/mo |
| Google Drive (if replaced by Nextcloud) | $2-10/mo |
| Password manager (if replaced by Vaultwarden) | $0.50-3/mo |
| Plex Pass (if replaced by Jellyfin) | $5/mo |
| **Total** | **$17-28/mo** |

The hardware pays for itself in 2-12 months depending on which build you choose.
