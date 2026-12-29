# Firewall Configuration

## OPNsense Setup Guide

### Initial Configuration

1. **Install OPNsense**
   - Download ISO from https://opnsense.org/
   - Flash to USB: `dd if=OPNsense.iso of=/dev/sdX bs=4M` (Linux) or use balenaEtcher
   - Boot from USB, install to disk
   - Assign WAN (to ISP modem) and LAN (to switch/access point) interfaces

2. **Basic Firewall Rules (LAN)**
   ```
   # Default LAN rule: allow all outbound
   Action: Pass
   Interface: LAN
   Protocol: any
   Source: LAN net
   Destination: any
   
   # Block IoT VLAN from accessing LAN
   Action: Block
   Interface: LAN (IoT VLAN)
   Protocol: any
   Source: IoT VLAN net
   Destination: LAN net
   ```

3. **Port Forwarding (if running services)**
   ```
   # Example: Forward 443 to Caddy reverse proxy
   Interface: WAN
   Protocol: TCP
   Destination port: 443
   Redirect to: <cloud-server-ip>:443
   ```

### Key Plugins to Install

| Plugin | Command | Purpose |
|---|---|---|
| os-wireguard | `opnsense-plugin install os-wireguard` | VPN server |
| os-adguardhome | `opnsense-plugin install os-adguardhome` | DNS ad blocking |
| os-haproxy | `opnsense-plugin install os-haproxy` | Load balancer |
| os-acme-client | `opnsense-plugin install os-acme-client` | Let's Encrypt |
| os-suricata | `opnsense-plugin install os-suricata` | IDS/IPS |

### WireGuard VPN Configuration

```
# Server config (OPNsense WireGuard plugin)
# VPN > WireGuard > Server
Listen Port: 51820
Network: 10.10.10.0/24

# Peer (phone/laptop)
Allowed IPs: 10.10.10.2/32
Public Key: <generated on client>
```

### SQM / Bufferbloat (CAKE)

For lower gaming latency:
```
# Firewall > Traffic Shaper > SQM
Interface: WAN
Download: <your ISP download speed in Kbps>
Upload: <your ISP upload speed in Kbps>
Queue Discipline: CAKE
```

### VLAN Setup (Optional)

```
# VLAN 10: Trusted (laptops, phones)
# VLAN 20: IoT (smart devices)
# VLAN 30: Guest
# VLAN 40: Servers

# Firewall rules prevent IoT/guest from accessing server VLAN
```

### Backup

```
# System > Configuration > Backups
# Save config to local disk and cloud
# Schedule weekly auto-backup
```

## OpenWrt (for SBC / single-NIC setups)

If using a Raspberry Pi or single-NIC device:

```bash
# Install OpenWrt on Raspberry Pi
# Flash OpenWrt image to SD card
# Configure as router with VLAN-aware switch
# Use USB Ethernet for WAN, built-in for LAN
```

Key OpenWrt packages:
- `luci-app-adblock` (AdGuard Home integration)
- `luci-app-wireguard` (VPN)
- `sqm-scripts` (bufferbloat management)
- `luci-app-dockerman` (Docker on OpenWrt)
