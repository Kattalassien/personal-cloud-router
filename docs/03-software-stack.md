# Software Stack

The complete software stack for your personal cloud + router/firewall.

## Router/Firewall OS

### OPNsense (Recommended)
- **What:** FreeBSD-based firewall/router OS with web UI
- **Why:** More modern UI than pfSense, better update cadence, built-in WireGuard plugin, free plugins for AdGuard Home, Unbound DNS, etc.
- **Install:** Download ISO from https://opnsense.org/, flash to USB with Rufus/balenaEtcher, boot and install
- **Min specs:** 2 cores, 2GB RAM, 8GB storage
- **License:** Open source (BSD)

### Alternatives
| OS | Pros | Cons | Best For |
|---|---|---|---|
| **pfSense** | Battle-tested, huge community | Slower updates, no built-in WireGuard | Stability-first setups |
| **OpenWrt** | Runs on routers/SBCs, lightweight | Less powerful than OPNsense | SBCs, single-NIC devices |
| **vyOS** | CLI-first, very flexible | No web UI by default | Advanced users |

## DNS Ad Blocking

### AdGuard Home (Recommended)
- **What:** Network-wide ad/tracker blocker with DNS server
- **Why:** Modern UI, DNS-over-HTTPS/TLS support, client-specific filtering, parental controls
- **Install:** OPNsense plugin (os-adguardhome) or standalone Docker container
- **Blocklists:** Auto-updated from multiple sources
- **License:** Open source (GPL)

### Pi-hole
- **What:** Original network-wide ad blocker
- **Why:** Huge community, stable, well-documented
- **Cons:** Less modern UI, no native DoH/DoT, slower feature development

## VPN

### WireGuard (Recommended)
- **What:** Modern VPN protocol, ~3x faster than OpenVPN
- **Why:** Built into OPNsense, simple config, excellent performance
- **Use case:** Connect to home network from phone/laptop anywhere

### Tailscale
- **What:** Mesh VPN built on WireGuard
- **Why:** Zero config, automatic NAT traversal, no port forwarding needed
- **Use case:** Connect multiple devices across locations without opening ports
- **Free tier:** 100 devices

### Both Together
Use WireGuard for direct phone→home VPN and Tailscale for device-to-device mesh. They can coexist.

## Cloud Services (Docker)

All services run in Docker containers managed by Docker Compose.

### Core Infrastructure
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **Portainer** | Container management UI | 9443 | Web UI for Docker |
| **Caddy** | Reverse proxy + auto HTTPS | 80/443 | Automatic Let's Encrypt certs |
| **AdGuard Home** | DNS ad blocking | 53/3000 | Network-wide ad blocking |

### File & Productivity
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **Nextcloud** | File sync, calendar, contacts | 8080 | Replace Google Drive |
| **Vaultwarden** | Password manager | 8222 | Bitwarden-compatible, lightweight |

### Media & Entertainment
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **Jellyfin** | Media streaming | 8096 | Open-source Plex alternative |
| **Audiobookshelf** | Audiobook server | 13378 | iOS/Android apps |
| **Sonarr** | TV show automation | 8989 | Auto-download new episodes |
| **Radarr** | Movie automation | 7878 | Auto-download movies |

### Development & Automation
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **code-server** | VS Code in browser | 8443 | Code from any device |
| **Gitea** | Self-hosted Git | 3002 | Lightweight GitHub alternative |
| **Home Assistant** | Smart home automation | 8123 | Local IoT control |

### Monitoring
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **Uptime Kuma** | Uptime monitoring | 3001 | Get alerts when services go down |
| **Grafana** | Dashboards & visualization | 3000 | Beautiful metrics display |
| **Prometheus** | Metrics collection | 9090 | Feeds Grafana |

### Search & AI
| Service | Purpose | Port | Notes |
|---|---|---|---|
| **SearXNG** | Privacy search engine | 8888 | Meta-search, no tracking |
| **Ollama** | Local LLM hosting | 11434 | Run AI models locally |

## Network Services (on OPNsense)

| Feature | Plugin/Service | Purpose |
|---|---|---|
| **Unbound DNS** | Built-in | Local DNS resolver with caching |
| **DHCP Server** | Built-in | Assign IPs to devices |
| **WireGuard** | Plugin (os-wireguard) | VPN server |
| **SQM (CAKE)** | Built-in | Bufferbloat/latency management |
| **HAProxy** | Plugin (os-haproxy) | Load balancer for services |
| **ACME** | Plugin (os-acme-client) | Let's Encrypt certs for OPNsense |
| **NetFlow** | Built-in | Traffic analysis & accounting |
| **IDS/IPS** | Suricata plugin | Intrusion detection/prevention |

## Installation Order

1. Install OPNsense on hardware
2. Configure WAN (Spectrum modem) and LAN
3. Install AdGuard Home plugin
4. Configure WireGuard VPN
5. Enable SQM for bufferbloat management
6. Install Docker on a separate machine/VM (or OPNsense plugin)
7. Deploy Docker Compose stack
8. Configure Caddy reverse proxy with HTTPS
9. Set up monitoring (Uptime Kuma)
10. Add services incrementally

## Security Notes

- Change all default passwords immediately
- Enable OPNsense firewall rules: default deny inbound, allow outbound
- Use SSH keys only (disable password auth)
- Keep OPNsense and all containers updated
- Back up OPNsense config regularly
- Consider VLANs: separate IoT, guest, and trusted networks
