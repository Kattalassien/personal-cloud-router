# Network Topologies

Three approaches to integrate your personal cloud/router with your ISP internet setup.

## Typical ISP Setup

```
[ISP Modem] → [ISP Router/WiFi] → [Your Devices]
                 (often carries a monthly rental fee)
```

## Option A: Full Replace (Recommended)

Replace your ISP's router entirely with your own hardware.

```
[ISP Modem] → [Your Mini PC (OPNsense)] → [Wi-Fi Router (AP Mode)] → [Your Devices]
                 ↓                          ↓
                 AdGuard Home               WiFi for phones/laptops
                 WireGuard VPN              (no routing, just WiFi)
                 Docker Cloud Services
```

**Pros:**
- Save on monthly equipment fees by returning your ISP rental router (if applicable)
- Full control over firewall, DNS, routing
- SQM/bufferbloat management for lower gaming latency
- No ISP telemetry or management through a provider-controlled router

**Cons:**
- You own the support (your ISP will only troubleshoot up to the modem)
- Need to configure VLANs if you want guest network isolation
- Hardware must be reliable (no single point of failure)

**Requirements:**
- Mini PC with at least 2 NICs (or 1 NIC + USB Ethernet)
- OPNsense or pfSense installed on the mini PC
- Existing Wi-Fi router switched to "Access Point Mode" (or a dedicated AP)

**Setup Steps:**
1. Put your ISP modem/gateway into bridge mode (via its web UI or by contacting ISP support)
2. Install OPNsense on your mini PC
3. Configure WAN port to ISP modem, LAN port to your switch/access point
4. Set your Wi-Fi router to Access Point mode (disable DHCP, set static LAN IP)
5. Connect the AP's LAN port to the mini PC's LAN port

---

## Option B: Add-On (Keep ISP Router)

Add your cloud server behind the existing ISP router. Use it for cloud services and a secondary network.

```
[ISP Modem] → [ISP Router] → [Your Mini PC (Docker Cloud)] → [Your Devices]
                     ↓            ↓
                     WiFi        AdGuard Home (DNS)
                                 WireGuard VPN
                                 Jellyfin, Nextcloud, etc.
```

**Pros:**
- Zero network disruption — ISP router stays as-is
- Easier to set up (no router configuration needed)
- Can still use your ISP router's WiFi as primary
- Good for testing before going to Option A

**Cons:**
- Continues any monthly ISP Wi-Fi/router rental fee
- Double NAT if you run services (port forwarding or a tunnel is needed)
- No SQM/bufferbloat management
- ISP router still controls your primary routing

**When to use:**
- You're testing the waters before committing
- You want cloud services but not router replacement yet
- You're learning OPNsense before going full replace

---

## Option C: Bypass (Modem → Switch → Multiple Devices)

Put the modem in bridge mode and use a managed switch to separate routing and cloud workloads.

```
[ISP Modem (Bridge)] → [Mini PC (OPNsense)] → [Managed Switch] → [Mini PC (Docker Cloud)]
                                                                → [Wi-Fi Router (AP Mode)]
```

**Pros:**
- Separate router and cloud hardware (no single point of failure)
- Can reboot/reconfigure cloud server without dropping internet access
- Clean separation of concerns
- Best for homelab growth

**Cons:**
- Need a managed switch ($20-40 extra)
- Need 2+ devices (higher total cost)
- More cables and power usage
- Most residential ISPs issue only 1 public IP (keep the router between modem and switch)

**When to use:**
- You've outgrown a single device
- You want maximum uptime for cloud services
- You enjoy homelab tinkering

---

## Recommended Path

1. **Start with Option B** — Set up your mini PC behind your ISP router. Get Docker cloud services running. Test AdGuard Home and WireGuard.
2. **Move to Option A** — Once comfortable, switch to full replace. Put the ISP modem into bridge mode, install OPNsense, switch your Wi-Fi router to AP mode, and return any rented ISP router.
3. **Grow to Option C** — If you add more services later, split router and cloud onto separate hardware.

## ISP Modem Bridge Mode

To use Option A or C cleanly, switch your ISP modem/gateway to bridge mode (or IP passthrough):

- Check your modem/gateway web UI first (commonly `192.168.0.1`, `192.168.1.1`, or `192.168.100.1`)
- If bridge mode is locked, contact your ISP support and request bridge mode / IP passthrough for your own router
- Some standalone modems are already bridge-only and require only a reboot when connecting a new router MAC address

If your ISP gateway cannot be bridged, you can still use Option A with the OPNsense WAN port set to DHCP — you will have double NAT, though outbound tunnels (WireGuard/Tailscale) still work reliably.
