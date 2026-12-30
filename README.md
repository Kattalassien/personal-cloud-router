# Personal Cloud + Firewall/VPN/Adblock Router Framework

A budget-friendly, self-hosted personal cloud and network gateway built on open-source software. Replace your ISP router, run your own ad-blocking DNS, VPN, and a full Docker-based cloud stack — all on hardware you own.

## Quick Start

1. Pick a hardware build from [Hardware Options](docs/01-hardware-options.md)
2. Choose your [Network Topology](docs/02-network-topologies.md)
3. Install the [Software Stack](docs/03-software-stack.md)
4. Follow the [Phased Roadmap](docs/04-roadmap.md)
5. Explore [20 Personal Cloud Features](docs/06-personal-cloud-features.md)

## Recommended Build (v1)

**Used Mini PC with dual Intel NICs + Existing Wi-Fi Router in Access Point Mode**

- **Router/Firewall:** OPNsense on a used mini PC (Lenovo/HP/Dell) with dual Gigabit Intel NICs
- **Access Point:** Your existing consumer Wi-Fi router configured in Access Point (AP) mode
- **Adblock:** AdGuard Home (runs on OPNsense or separate container)
- **VPN:** WireGuard (built into OPNsense) or Tailscale for mesh
- **Cloud Services:** Docker Compose stack (Nextcloud, Jellyfin, Vaultwarden, etc.)

This gives you the cleanest path to replace an ISP rental router's monthly Wi-Fi fee, gain full network control, and run a personal cloud — all for ~$80-150 in hardware.

## Repo Structure

```
personal-cloud-router/
├── README.md                    # This file
├── docs/
│   ├── 01-hardware-options.md   # 5 budget builds with prices, pros/cons
│   ├── 02-network-topologies.md # Replace vs add-on vs AP mode
│   ├── 03-software-stack.md     # OPNsense, AdGuard, WireGuard, Docker apps
│   ├── 04-roadmap.md            # Phased implementation plan
│   ├── 05-source-map.md         # All sources with URLs and relevance
│   └── 06-personal-cloud-features.md  # 20 cool things you can do
├── compose/
│   ├── .env.example             # Environment variable template (copy to .env)
│   ├── docker-compose.yml       # Starter Docker Compose for cloud apps
│   └── caddy/
│       └── Caddyfile            # Reverse proxy configuration template
├── firewall/
│   └── README.md                # OPNsense/OpenWrt rule templates
├── scripts/
│   ├── install.sh               # Automated install script
│   └── healthcheck.sh           # Network and service health checks
└── .github/
    └── ISSUE_TEMPLATE/
        ├── hardware.md
        ├── network.md
        ├── security.md
        └── apps.md
```

## License

MIT — Use it, fork it, make it yours.
