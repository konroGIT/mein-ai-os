# Vertrauenswürdige DNS-Server – Übersicht & Konfiguration

**Quelle:** [privacy-handbuch.de](https://www.privacy-handbuch.de/handbuch_93d.htm)  
**Kategorie:** Privatsphäre, DNS, Sicherheit, Zensurfreiheit

---

## Warum eigene DNS-Server?

- **Provider-DNS** nutzen oft **kein DNSSEC** → keine Validierung
- Manche Kabelanbieter leiten zu **Google (8.8.8.8) / Cloudflare (1.1.1.1)** weiter
- **Datenschutz:** In angelsächsischen Ländern üblich, DNS-Daten zu sammeln/verkaufen; in DE eher nicht
- **Zensur:** 2022 EU-weite DNS-Sperren (z. B. Telekom, T-Mobile) → unzensierte DNS nötig
- **Fingerprinting-Risiko:** Tracker können via DNS-Subdomains den verwendeten Resolver ermitteln

---

## Empfohlene: Zensurfrei, No-Logging, DNSSEC, Anti-Spoofing

### 1. Freifunk München
| Protokoll | IPv4 | IPv6 | Hostname / URL |
|-----------|------|------|----------------|
| DNS (Plain) | 5.1.66.255 | 2001:678:e68:f000:: | — |
| DNS (Plain) | 185.150.99.255 | 2001:678:ed0:f000:: | — |
| DoT | — | — | `dot.ffmuc.net` |
| DoH | — | — | `https://doh.ffmuc.net/dns-query` |
| iOS 14+ Profil | — | — | [DoT.mobileconfig](https://www.privacy-handbuch.de/mobileconfig/ffmuc-dot.mobileconfig) |

### 2. Digitale Gesellschaft (CH)
| Protokoll | IPv4 | IPv6 | Hostname / URL |
|-----------|------|------|----------------|
| DoT | 185.95.218.42 | 2a05:fc84::42 | `dns.digitale-gesellschaft.ch` |
| DoT | 185.95.218.43 | 2a05:fc84::43 | `dns.digitale-gesellschaft.ch` |
| DoH | — | — | `https://dns.digitale-gesellschaft.ch/dns-query` |
| iOS 14+ Profil | — | — | [DoT.mobileconfig](https://www.privacy-handbuch.de/mobileconfig/digiges-ch-dot.mobileconfig) |

### 3. Censurfridns / UncensoredDNS (Denmark)
| Protokoll | IPv4 | IPv6 | Hostname |
|-----------|------|------|----------|
| DoT (Anycast) | 91.239.100.100 | 2001:67c:28a4:: | `anycast.uncensoreddns.org` |
| DoT (Unicast) | 89.233.43.71 | 2a01:3a0:53:53:: | `unicast.uncensoreddns.org` |
| iOS 14+ Profil | — | — | [DoT.mobileconfig](https://www.privacy-handbuch.de/mobileconfig/censurfidns-dot.mobileconfig) |

---

## DNS-Server mit Filterung (Werbung, Tracking, Malware)

> **Hinweis:** Grenze zur Zensur ist schmal – prüfen, welche Blocklisten genutzt werden!

### 4. dismail.de
| Protokoll | IPv4 | IPv6 | Hostname |
|-----------|------|------|----------|
| DoT | 116.203.32.217 | 2a01:4f8:1c1b:44aa::1 | `fdns1.dismail.de` |
| DoT | 159.69.114.157 | 2a01:4f8:c17:739a::2 | `fdns2.dismail.de` |
| iOS 14+ Profil | — | — | [Server1](https://www.privacy-handbuch.de/mobileconfig/fdns1.dismail.de.mobileconfig) / [Server2](https://www.privacy-handbuch.de/mobileconfig/fdns2.dismail.de.mobileconfig) |

### 5. dnsforge.de
| Protokoll | IPv4 | IPv6 | Hostname / URL |
|-----------|------|------|----------------|
| DoT | 176.9.93.198 | 2a01:4f8:151:34aa::198 | `dnsforge.de` |
| DoT | 176.9.1.117 | 2a01:4f8:141:316d::117 | `dnsforge.de` |
| DoH | — | — | `https://dnsforge.de/dns-query` |
| iOS 14+ Profil | — | — | [DoT](https://dnsforge.de/dnsforge-dot.mobileconfig) / [DoH](https://dnsforge.de/dnsforge-doh.mobileconfig) (signiert) |

### 6. BlahDNS.com (DE, CH, JP, SG)
| Standort | Protokoll | IPv4 | IPv6 | Hostname |
|----------|-----------|------|------|----------|
| DE | DoT | 78.46.244.143 | 2a01:4f8:c17:ec67::1 | `dot-de.blahdns.com` |
| CH | DoT | 45.91.92.121 | 2a0e:dc0:6:23::2 | `dot-ch.blahdns.com` |
| iOS 14+ DE | — | — | — | [DoT.mobileconfig](https://www.privacy-handbuch.de/mobileconfig/blahdns-de-dot.mobileconfig) |

---

## Professionelle DNS von VPN-Providern (unzensiert / gefiltert wählbar)

### 7. AdGuard DNS
| Variante | IPv4 | IPv6 | DoT Hostname | DoH URL |
|----------|------|------|--------------|---------|
| **Mit Filter** | 94.140.14.14 / .15 | 2a10:50c0::ad1:ff / ad2:ff | `dns.adguard-dns.com` | `https://dns.adguard-dns.com/dns-query` |
| **Ohne Filter** | 94.140.14.140 / .141 | 2a10:50c0::1:ff / ::2:ff | `unfiltered.adguard-dns.com` | `https://unfiltered.adguard-dns.com/dns-query` |
| iOS 14+ Profil | — | — | — | [signiert](https://cdn.adguard.com/public/Dns/adguard-dns.mobileconfig) |

### 8. Njalla (SE)
- **Ohne Filter**
- IPv4: `95.215.19.53` | IPv6: `2001:67c:2354:2::53`
- DoT: `dns.njal.la` | DoH: `https://dns.njal.la/dns-query`
- iOS 14+: [Profil](https://www.privacy-handbuch.de/mobileconfig/njalla.mobileconfig)

### 9. Mullvad (SE) – Server in DE, SE, UK, SG, US
| Filter-Stufe | IPv4 | IPv6 | DoT Hostname | DoH URL |
|--------------|------|------|--------------|---------|
| Adblock | 194.242.2.3 | 2a07:e340::3 | `adblock.dns.mullvad.net` | `https://adblock.dns.mullvad.net/dns-query` |
| Base (Ad+Malware) | 194.242.2.4 | 2a07:e340::4 | `base.dns.mullvad.net` | `https://base.dns.mullvad.net/dns-query` |
| Extended (+Social) | 194.242.2.5 | 2a07:e340::5 | `extended.dns.mullvad.net` | `https://extended.dns.mullvad.net/dns-query` |
| All (+Porn/Gambling) | 194.242.2.9 | 2a07:e340::9 | `all.dns.mullvad.net` | `https://all.dns.mullvad.net/dns-query` |
| **Kein Filter** | 194.242.2.2 | 2a07:e340::2 | `dns.mullvad.net` | `https://dns.mullvad.net/dns-query` |
| iOS 14+ Profile | — | — | — | [signiert auf GitHub](https://github.com/mullvad/encrypted-dns-profiles) |

---

## Big-Player DNS (weniger empfehlenswert für Privatsphäre)

| Anbieter | IPv4 | IPv6 | DoT/DoH | Hinweis |
|----------|------|------|---------|---------|
| **Google** | 8.8.8.8 / 8.8.4.4 | 2001:4860:4860::8888 / ::8844 | DoT/DoH | Logging, Profiling, Google Privacy Policy |
| **Quad9** (CH) | 9.9.9.9 / 149.112.112.112 | 2620:fe::fe / ::9 | DoT/DoH/DNScrypt | Fokus IT-Sicherheit (Blocklisten), 18+ Threat Intel Provider, Overblocking möglich |
| **Cloudflare** | 1.1.1.1 / 1.0.0.1 | 2606:4700:4700::1111 / ::1001 | DoT/DoH | 24h Logs, Domain-Analytics, US-Recht |
| **NextDNS** | Individuell | Individuell | DoT/DoH | Registrierung nötig, Tracking via Nutzer-ID/IP |

---

## Einrichtung (Kurz)

**Router (z. B. FritzBox):**
- Heimnetz → Netzwerk → Netzwerkeinstellungen → DNS-Server → „Andere DNSv4-Server verwenden“
- IPv4: z. B. `5.1.66.255` + `185.150.99.255` (Freifunk München)
- IPv6 analog
- Für DoT/DoH: Router muss unterstützen (z. B. FritzBox 7.50+ → „DNS over TLS“)

**Windows/macOS/Linux (systemd-resolved):**
```bash
# /etc/systemd/resolved.conf
[Resolve]
DNS=5.1.66.255 185.150.99.255
DNSOverTLS=yes
# oder DoH:
# DNSOverHTTPS=https://doh.ffmuc.net/dns-query
systemctl restart systemd-resolved
```

**Android (ab 9):**
- Einstellungen → Netzwerk & Internet → Privater DNS → „Hostname des DNS-Anbieters“
- z. B. `dot.ffmuc.net`

**iOS 14+:**
- Mobileconfig-Profil installieren (Links oben in der Tabelle)

---

## Test & Validierung

- **DNSSEC-Test:** https://www.grc.com/dns/dns.htm
- **Leak-Test:** https://dnsleaktest.com / https://ipleak.net
- **Resolver-Check:** `dig +dnssec example.com @5.1.66.255` → `ad` Flag im Header

---

*Gespeichert am: 06.12.2026*