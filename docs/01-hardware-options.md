# Hardware Options: 5 Budget Builds

Five approaches to build your personal cloud + router/firewall, ranked from cheapest to most powerful. All prices verified as of August 2026.

---

## Build 1: Repurposed Old Laptop (Cheapest)

**Cost: $0-25** (if you already have a laptop)

| Component | Details | Price |
|---|---|---|
| Old laptop | Any 64-bit dual-core, 4GB+ RAM | Free (if owned) |
| USB 3.0 Ethernet adapter | Gigabit, RTL8153 or ASIX AX88179 chipset | $12-25 |
| USB flash drive (8GB+) | For OPNsense install | $5-8 |
| **Total** | | **$0-25** |

**How it works:** Install OPNsense or IPFire on the laptop. Built-in Ethernet = WAN (to your ISP modem), USB Ethernet = LAN (to your Wi-Fi access point). Laptop Wi-Fi card can act as a secondary AP.

**Pros:**
- Cheapest option — essentially free if you have a laptop
- Built-in battery = built-in UPS (stays on during brief power outages)
- Built-in screen for debugging without another device
- Laptop keyboard for direct console access
- Likely has more CPU/RAM than a Raspberry Pi

**Cons:**
- USB Ethernet adapters are less reliable than built-in NICs — may not be detected at boot ([Reddit r/PFSENSE](https://www.reddit.com/r/PFSENSE/comments/riiaor/repurpose_unused_laptop_as_a_firewall/))
- Higher power draw than SBCs (15-60W vs 3-6W for Pi)
- Laptop fans = noise
- Single NIC means USB adapter is your only LAN — no redundancy
- Older laptops may not support AES-NI (slower VPN)

**Budget alternative:** If you don't have an old laptop, check local thrift stores, Freecycle, or Facebook Marketplace. Many people give away 5-10 year old laptops. Look for Intel Core i3/i5 2nd gen or newer.

---

## Build 2: Raspberry Pi 5 / Orange Pi 5 Plus (Low-Power SBC)

### Option A: Raspberry Pi 5

| Component | Details | Price |
|---|---|---|
| Raspberry Pi 5 (4GB) | Official price | $70 ([raspberrypi.com](https://www.raspberrypi.com/news/1gb-raspberry-pi-5-now-available-at-45-and-memory-driven-price-rises/)) |
| Pi 5 (8GB) | More RAM for Docker | $95 |
| USB 3.0 Gigabit Ethernet | RTL8153-based adapter | $12-15 |
| Official power supply (27W) | 5V/5A USB-C PD | $8-12 |
| Case + fan | Official or third-party | $8-15 |
| MicroSD card (64GB) | Or NVMe via HAT | $8-12 |
| **Total (4GB)** | | **~$110-125** |
| **Total (8GB)** | | **~$135-150** |

**Note:** Raspberry Pi 5 prices increased in December 2025. The 16GB model now costs $145 ([raspberrypi.com](https://www.raspberrypi.com/news/1gb-raspberry-pi-5-now-available-at-45-and-memory-driven-price-rises/)).

### Option B: Orange Pi 5 Plus (Better for routing)

| Component | Details | Price |
|---|---|---|
| Orange Pi 5 Plus (8GB) | RK3588 8-core, 2x 2.5GbE NICs | ~$109-142 ([Amazon](https://www.amazon.com/Orange-Pi-Rockchip-Computer-Development/dp/B0C5MCHS8V)) |
| Power supply (5V/4A USB-C) | Included with some bundles | $0-8 |
| Case | Optional | $5-10 |
| NVMe SSD (128GB) | M.2 2280 slot onboard | $15-20 |
| **Total** | | **~$130-180** |

**Why Orange Pi 5 Plus is better for routing:** It has 2x 2.5GbE Ethernet ports built in (RTL8125BG) — no USB adapter needed. The RK3588 is an 8-core 64-bit processor with a 6 TOPS NPU for AI workloads. It also has an M.2 NVMe slot and Wi-Fi 6 support ([Amazon specs](https://www.amazon.com/Orange-Pi-Rockchip-Computer-Development/dp/B0C5MCHS8V)).

**Pros (Pi 5):**
- Huge community, excellent documentation
- Multiple OS options (Raspberry Pi OS, Ubuntu, OpenWrt)
- PCIe lane for NVMe HAT (fast storage)
- Low power draw (~3-5W idle)

**Pros (Orange Pi 5 Plus):**
- Dual 2.5GbE NICs built in — ideal for router/firewall
- 8-core CPU with NPU for AI tasks (Ollama, local inference)
- NVMe SSD support natively
- More powerful than Pi 5 for similar price

**Cons (both):**
- ARM architecture — some Docker images may not be available
- USB Ethernet on Pi 5 is a bottleneck (shared USB bus)
- No hardware AES-NI (VPN slower than x86)
- MicroSD card reliability concerns (use NVMe if possible)

**Budget alternative:** Buy a used Pi 4 (4GB) for ~$40-50 on eBay. It's slower but still capable for basic routing + Docker.

---

## Build 3: Used Mini PC / Thin Client with Dual NICs (Best Value)

**Cost: $80-150**

| Component | Details | Price |
|---|---|---|
| Used mini PC | Lenovo ThinkCentre M720q, HP ProDesk 600 G4, Dell OptiPlex 7070 | $60-100 (eBay) |
| PCIe NIC card | Intel i350-T2 dual Gigabit (if mini PC has PCIe/M.2 slot) | $25-40 |
| OR: USB Ethernet | If no PCIe slot available | $12-15 |
| NVMe SSD (256GB) | If not included | $15-20 |
| RAM upgrade (8-16GB) | DDR4 SODIMM if needed | $10-20 |
| **Total** | | **$80-150** |

**Specific models to look for on eBay:**
- **Lenovo ThinkCentre M720q/M920q Tiny** — M.2 slot for NVMe, some have PCIe slot for NIC
- **HP ProDesk 600 G4/G5 Mini** — some have replaceable Wi-Fi card slot you can swap for NIC
- **Dell OptiPlex 7060/7070 Micro** — compact, reliable, M.2 NVMe support
- **Fujitsu Futro S740/S940** — thin client, very cheap ($30-50), low power

**Key tip from homelab community:** The HP ProDesk G8/EliteDesk has an HDMI port that is actually a micro PCIe card — you can swap it for a 2.5GbE Ethernet card for ~$25-35 ([Reddit r/opnsense](https://www.reddit.com/r/opnsense/comments/1q0jry1/used_mini_pc_ex_nuc_that_somehow_allows_a_2nd_nic/)).

**Pros:**
- x86 architecture — all Docker images work
- Intel NICs (best for OPNsense/pfSense)
- Hardware AES-NI for fast VPN
- More powerful than any SBC
- Low power (5-15W idle for newer models)
- Quiet (especially fanless models)
- Upgradeable RAM and storage

**Cons:**
- Finding one with dual NICs requires research
- eBay condition varies (refurbished is safest)
- May need to buy RAM/SSD separately
- Not all have PCIe slots for adding a NIC

**Budget alternative:** Search eBay for "pfSense mini PC" — pre-built router boxes with 4+ LAN ports start at ~$103 ([eBay](https://www.ebay.com/shop/pfsense-mini-pc)).

---

## Build 4: Chinese Wholesale Mini PC (Best New Hardware Value)

**Cost: $112-185**

### N100 Dual-NIC Mini PC (Best for Routing)

| Component | Details | Price |
|---|---|---|
| N100 Dual-LAN Mini PC | Topton, CWWK, Qotom brands, Intel N100, 2x 2.5GbE | $112-155 ([AliExpress](https://www.aliexpress.com/i/1005008671114711.html)) |
| RAM (8-16GB DDR4) | Often included or add separately | $0-15 |
| NVMe SSD (256-512GB) | Often included or add | $0-20 |
| **Total** | | **$112-185** |

**Brands to look for:**
- **Topton** — Popular for router builds, 2x2.5G NIC N100 model ~$155 ([AliExpress](https://nl.aliexpress.com/w/wholesale-n100-%EB%AF%B8%EB%8B%88pc.html))
- **CWWK** — Quality boards, PCIe bus NICs (not USB), well-regarded in r/opnsense
- **Qotom** — Established brand, available on Amazon and AliExpress
- **TexHoo** — Budget option, N100/N95 dual LAN

### Higher-End Options

| Product | CPU | Price | Source |
|---|---|---|---|
| OpenClaw Mini PC | Intel i7-1365U (13th Gen) | ~$174 | AliExpress |
| OpenClaw Mini PC | Intel Ultra9-285H | ~$334-530 | AliExpress |
| Huawei Taishan 200/2280 | 32/48/64 core (ARM Kunpeng) | ~$324 | AliExpress |

**Note on the OpenClaw i7-1365U at $174:** This is a good deal for the CPU power, but verify it has dual NICs — product listings often show USB-C and OCuLink ports where it's unclear if the chassis includes 2x Ethernet. If it only has 1 NIC, you'd need a USB Ethernet adapter (~$15) which adds complexity.

**Note on the Huawei Taishan 200:** This is an enterprise rack server (2U). It's ARM-based (Kunpeng processor) and designed for data center use. It would be extremely loud and power-hungry for an apartment. Not recommended unless you have a garage/closet rack and don't mind 200W+ idle power draw.

**Pros:**
- Brand new hardware with warranty
- Intel N100 is the current sweet spot for home routers — 4 cores, 6W TDP, saturates 2.5GbE
- Dual 2.5GbE NICs built in on many models
- x86 = full Docker and OPNsense compatibility
- Fanless options available (silent)
- Often includes RAM and SSD

**Cons:**
- AliExpress shipping takes 2-4 weeks
- Quality control varies by brand
- Support/warranty is difficult (return to China)
- Topton/CWWK are not well-known brands (community-supported)
- Customs may apply

**Budget alternative:** The N100 dual-LAN mini PC at ~$112 is already the budget king. For even cheaper, check AliExpress for N95 or J4125-based dual-NIC boxes at ~$80-100.

---

## Build 5: Used Enterprise Rack Server (Homelab Monster)

**Cost: $100-500+**

| Component | Details | Price |
|---|---|---|
| Used Dell PowerEdge R630/R730 | 2x Xeon E5, 32-128GB RAM, dual NICs | $100-250 (eBay) |
| Used HP ProLiant DL360/DL380 Gen9 | Similar specs | $100-300 (eBay) |
| Rail kit (if rack mounting) | | $20-40 |
| **Total** | | **$100-500+** |

**Note on used ARM rack servers (e.g., Huawei Taishan 200, ~$324):** This is a 2U ARM server with 32-64 cores. It's designed for data centers, not apartments. Extremely powerful but ARM-based (less Docker image compatibility) and likely very loud. Overkill for a home router + cloud unless you're running many VMs.

**Pros:**
- Massive CPU and RAM (overkill in the best way)
- Dual or quad NICs built in
- Hot-swap drive bays for storage
- IPMI/iDRAC for remote management
- Enterprise-grade reliability
- Can run Proxmox with OPNsense VM + Docker VM + more

**Cons:**
- **LOUD** — 1U/2U server fans scream at 40-60 dB idle
- **Power hungry** — 100-300W idle (that's $15-40/month in electricity)
- **Large** — won't fit on a desk, needs a rack or closet
- **Heavy** — 30-50 lbs
- Enterprise NICs (i350, x710) are great but server management is complex
- Not suitable for an apartment (your neighbors will hear it)

**Budget alternative:** If you want enterprise power without the noise, look for a used mini tower server (Dell PowerEdge T30/T40, HP ProLiant ML30) — similar specs but much quieter. Or just go with Build 3 or 4.

---

## Summary Comparison

| Build | Cost | Power Draw | Noise | Router? | Cloud? | Best For |
|---|---|---|---|---|---|---|
| 1. Old Laptop | $0-25 | 15-60W | Moderate | Yes (USB NIC) | Light | Testing the waters |
| 2. Pi 5 / Orange Pi 5+ | $110-180 | 3-8W | Silent | Yes (USB or dual NIC) | Light | Low power, learning |
| 3. Used Mini PC | $80-150 | 5-15W | Quiet | Yes (dual NIC) | Full | **Best overall value** |
| 4. Chinese N100 Mini PC | $112-185 | 6-12W | Silent | Yes (dual 2.5GbE) | Full | Best new hardware |
| 5. Enterprise Rack | $100-500+ | 100-300W | Very Loud | Overkill | Heavy | Data center, not apartment |

## Recommended Build

**Build 3 (Used Mini PC) or Build 4 (Chinese N100 Mini PC)**

Both give you:
- x86 architecture (full Docker support)
- Dual Intel NICs (best for OPNsense)
- Low power draw (fits in an apartment)
- Enough CPU for router + Docker cloud services
- Hardware AES-NI for fast WireGuard VPN

**Build 3 wins on price** if you find a good deal on eBay.
**Build 4 wins on convenience** — brand new, dual 2.5GbE, often includes RAM/SSD.

Either way, pair it with an existing Wi-Fi router in AP mode (or a dedicated access point), and you've replaced your ISP rental router with a far more capable setup.

## About Custom PCBs

You don't need a custom PCB for this project. Off-the-shelf hardware is cheaper, safer, and more reliable. Custom PCBs are worth considering later for:
- Power monitoring/UPS HATs for a Raspberry Pi
- PoE (Power over Ethernet) injector boards
- Custom case/backplane for rack mounting multiple SBCs
- Sensor boards for temperature/humidity monitoring
- LED status displays

For v1, skip the PCB and use the money you saved for more RAM or a bigger SSD.
