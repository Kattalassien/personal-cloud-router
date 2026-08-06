# Network Topologies

Three approaches to integrate your personal cloud/router with your Spectrum internet setup.

## Current Setup

```
[Spectrum Modem] → [Spectrum Router/WiFi] → [Your Devices]
                     $10/month rental fee
```

## Option A: Full Replace (Recommended)

Replace Spectrum's router entirely with your own hardware.

```
[Spectrum Modem] → [Your Mini PC (OPNsense)] → [TP-Link Archer A8 (AP Mode)] → [Your Devices]
                     ↓                          ↓
                     AdGuard Home               WiFi for phones/laptops
                     WireGuard VPN              (no routing, just WiFi)
                     Docker Cloud Services
```

**Pros:**
- Save $10/month by returning Spectrum router
- Full control over firewall, DNS, routing
- SQM/bufferbloat management for lower gaming latency
- No Spectrum data collection through their router

**Cons:**
- You own the support (no calling Spectrum for router issues)
- Need to configure VLANs if you want guest network isolation
- Hardware must be reliable (no single point of failure)

**Requirements:**
- Mini PC with at least 2 NICs (or 1 NIC + USB Ethernet)
- OPNsense or pfSense installed on the mini PC
- TP-Link Archer A8 switched to "Access Point Mode"

**Setup Steps:**
1. Call Spectrum (1-855-707-7328) to have them put the modem in bridge mode
2. Install OPNsense on your mini PC
3. Configure WAN port to Spectrum modem, LAN port to TP-Link
4. Set TP-Link Archer A8 to Access Point mode (disable DHCP, set static IP)
5. Connect TP-Link LAN port to mini PC LAN port

---

## Option B: Add-On (Keep Spectrum Router)

Add your cloud server behind the existing Spectrum router. Use it for cloud services and a secondary network.

```
[Spectrum Modem] → [Spectrum Router] → [Your Mini PC (Docker Cloud)] → [Your Devices]
                                   ↓            ↓
                                   WiFi        AdGuard Home (DNS)
                                              WireGuard VPN
                                              Jellyfin, Nextcloud, etc.
```

**Pros:**
- Zero network disruption — Spectrum router stays as-is
- Easier to set up (no router configuration needed)
- Can still use Spectrum's WiFi as primary
- Good for testing before going to Option A

**Cons:**
- Still paying $10/month for Spectrum WiFi
- Double NAT if you run services (port forwarding needed)
- No SQM/bufferbloat management
- Spectrum router still controls your traffic

**When to use:**
- You're testing the waters before committing
- You want cloud services but not router replacement yet
- You're learning OPNsense before going full replace

---

## Option C: Bypass (Modem → Switch → Multiple Devices)

Put the modem in bridge mode and use a managed switch to connect multiple independent devices.

```
[Spectrum Modem (Bridge)] → [Managed Switch] → [Mini PC (OPNsense)]
                                              → [Mini PC (Docker Cloud)]
                                              → [TP-Link Archer A8 (AP Mode)]
```

**Pros:**
- Separate router and cloud hardware (no single point of failure)
- Can reboot/reconfigure router without losing cloud services
- Clean separation of concerns
- Best for homelab growth

**Cons:**
- Need a managed switch ($20-40 extra)
- Need 2+ devices (higher total cost)
- More cables and power usage
- Spectrum may only give 1 public IP (need router before switch)

**When to use:**
- You've outgrown a single device
- You want maximum uptime for cloud services
- You enjoy homelab tinkering

---

## Recommended Path

1. **Start with Option B** — Set up your mini PC behind the Spectrum router. Get Docker cloud services running. Test AdGuard Home and WireGuard.
2. **Move to Option A** — Once comfortable, switch to full replace. Call Spectrum to bridge the modem, install OPNsense, switch TP-Link to AP mode, return Spectrum router for $10/month savings.
3. **Grow to Option C** — If you add more services later, split router and cloud onto separate hardware.

## Spectrum Modem Bridge Mode

To use Option A or C, you need Spectrum to put your modem in bridge mode:

- Call: 1-855-707-7328 (Customer Solutions)
- Request: "Bridge mode on my modem, I'm using my own router"
- They may need to push a config change remotely
- Some Spectrum modems let you do this in the modem's web UI (192.168.0.1 or 192.168.1.1)

If they won't bridge it, you can still use Option A with the modem in router mode and your OPNsense WAN port set to DHCP — you'll have double NAT but it still works for most things.
