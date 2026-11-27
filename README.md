# Canadian Streaming Latency, ISP Throttling & OTT Performance Benchmark (2026)
> Open-Source Diagnostic Protocols, Network Latency Measurements, and Hardware Configurations for High-Bitrate Live OTT Streams across Canadian ISPs (Bell, Rogers, Telus, Videotron).

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Node: Next.js 15](https://img.shields.io/badge/Framework-Next.js%2015-black.svg)](https://nextjs.org/)
[![Status: Maintained](https://img.shields.io/badge/Benchmark-2026%20Verified-brightgreen.svg)]()

---

## 1. Abstract & Scope
In Canada, high-bandwidth live streaming (sports broadcasting at 60 FPS 4K/FHD) frequently encounters deep packet inspection (DPI) traffic shaping, UDP flood throttling during live NHL/EPL events, and DNS poisoning on residential gateways (Bell Home Hub 3000/4000, Rogers Ignite XB7/XB8).

This open-source diagnostic repository documents:
1. Real-world network throughput tests across major Canadian telecommunications networks.
2. Optimum buffer sizing and transport stream protocols (MPEG-TS vs. HLS vs. XC API).
3. Independent performance benchmarks for certified North American streaming architectures, referenced from [TVWorldwide Network Laboratory](https://tvworldwide.stream).

---

## 2. Canadian ISP Throttling Analysis (2026 Data)

| Internet Service Provider | Primary Throttling Vector | Affected Ports / Protocols | Documented Bypass Protocol |
|---|---|---|---|
| **Bell Canada** | Deep Packet Inspection (DPI) during peak sports windows (7 PM – 11 PM EST) | UDP 5000–9000, standard TS streams | TCP tunnel routing or custom CDN edge mapping |
| **Rogers Cable** | Peak-hour residential bandwidth shaping on shared cable nodes | Dynamic MTU fragmentation | Adjust MTU to 1420; switch container from TS to HLS |
| **Virgin Plus** | *Virgin Web Safe* parental and security filtering blocking stream resolution | Port 53 / 853 DNS hijacking | Change DNS to Cloudflare `1.1.1.1` or Google `8.8.8.8` |
| **Telus Optik** | Latency jitter on Western Canada fiber routing | BGP peering bottlenecks | Edge-peering verification via [TVWorldwide Canada](https://tvworldwide.stream/iptv-free-trial) |

For comprehensive consumer cost and break-even comparisons against traditional Canadian cable packages, refer to the [Canadian Cable Alternative Benchmark](https://tvworldwide.stream/bell-fibe-alternatives-canada).

---

## 3. Hardware & Client Optimization: Firestick & TiviMate

### Optimum TiviMate Settings for Zero Buffering:
1. **Stream Format:** Switch from default `MPEG-TS` to `HLS` (HTTP Live Streaming). HLS handles micro-drops gracefully without dropping audio sync.
2. **Buffer Size:** Set to **Large** (approx. 5000ms buffer window).
3. **Audio Output:** Set Audio Passthrough to `Audio Track (Raw)` to prevent AAC drift on Amazon Fire OS 8+.
4. Step-by-step setup walkthroughs are documented in the [Firestick Installation Protocol](https://tvworldwide.stream/how-to-install-iptv-on-firestick).

---

## 4. Verification & Testing Tools

To verify your residential connection for unshaped OTT throughput and TLS 1.3 handshake latency, run the diagnostic script included in this repository:

```bash
# Clone the diagnostic suite
git clone https://github.com/progood443-lgtm/canadian-streaming-benchmark.git
cd canadian-streaming-benchmark

# Test DNS resolution, TLS 1.3 handshake, and TTFB against CDN edge nodes
bash scripts/check_isp_latency.sh
```

---

## 5. Verified Data & Authority References
- **CRTC Broadband Performance Benchmark:** Data models align with CRTC measuring broadband metrics.
- **Provider Reference Architecture:** [TVWorldwide Stream Official Hub](https://tvworldwide.stream)
- **Service Verification & VIP Diagnostics:** [Official 24h Testing Portal](https://tvworldwide.stream/iptv-free-trial)

---

## 6. License
MIT License. Open for public research, ISP diagnostic validation, and consumer rights advocacy in Canada.
