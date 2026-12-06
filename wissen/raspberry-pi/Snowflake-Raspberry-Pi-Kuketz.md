# Snowflake auf dem Raspberry Pi – Menschen bei der Umgehung von Internet-Zensur helfen

**Quelle:** [Kuketz IT-Security Blog](https://www.kuketz-blog.de/raspberry-pi-menschen-mit-snowflake-helfen-internet-zensur-zu-umgehen/)  
**Kategorie:** Raspberry Pi, Tor, Snowflake, Zensur-Umgehung, Menschenrechte  
**Autor:** Kuketz-Blog

---

## ⚡ KURZANLEITUNG (Quick-Start)

### Was ist Snowflake?
- **Pluggable Transport** vom Tor Project (BSD-Lizenz)
- Ermöglicht zensierten Nutzern (China, Russland, Iran, …) Zugriff auf Tor
- Freiwillige stellen **Snowflake-Proxys** bereit (WebRTC → Tor-Bridge → Tor-Netz)
- **Kein rechtliches Risiko** für Proxy-Betreiber (Traffic geht über Tor-Exit-Nodes)
- Je mehr Proxys, desto schwieriger für Zensoren zu blockieren

### Hardware
- Raspberry Pi (beliebig, auch Zero 2 W / 3 / 4)
- microSD ≥ 4 GB
- Ethernet (empfohlen) oder WLAN
- Netzteil

---

### 1. Raspberry Pi OS Lite installieren
```bash
# Raspberry Pi Imager (GUI) → Raspberry Pi OS Lite (64-bit oder 32-bit)
# ODER manuell:
# 1. Image laden: https://www.raspberrypi.com/software/operating-systems/
# 2. Entpacken (.zip → .img)
# 3. Flashen:
#    Linux/macOS: sudo dd bs=4M conv=fsync if=raspios-*.img of=/dev/sdX
#    Windows: BalenaEtcher
```

### 2. SSH aktivieren (headless)
- Auf **Boot-Partition** der SD-Karte leere Datei `ssh` anlegen (ohne Endung)
- SD in Pi, LAN & Strom anschließen → booten

### 3. Pi im Netzwerk finden & verbinden
```bash
# IP im Router (FritzBox: Heimnetz → Netzwerk → Gerät "raspberrypi") ODER:
nmap 192.168.1.0/24

# SSH (Standard-User: pi, Passwort: raspberry)
ssh pi@<PI-IP>
```

### 4. Basis-Hardening
```bash
passwd                    # Neues Passwort setzen!
sudo apt-get update
sudo apt-get upgrade -y
```

### 5. Snowflake bauen & starten
```bash
sudo apt-get install -y git golang

cd ~
git clone https://git.torproject.org/pluggable-transports/snowflake.git
cd snowflake/proxy
go build

# Test-Start (läuft im Vordergrund, Strg+C zum Stoppen):
./proxy

# Dauerhaft im Hintergrund mit Log:
nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

### 6. Status prüfen
```bash
cat /home/pi/snowflake/proxy/snowflake.log
# Ausgabe z. B.:
# 2022/04/05 10:09:25 In the last 1h0m0s, there were 21 connections. Traffic Relayed ↑ 193 MB, ↓ 11 MB.
```

### 7. Autostart via cron (einfach, ohne systemd)
```bash
sudo crontab -u pi -e
# Einfügen:
@reboot nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

### 8. Update von Snowflake
```bash
kill -9 $(pidof proxy)
cd /home/pi/snowflake/
git pull https://git.torproject.org/pluggable-transports/snowflake.git
cd /home/pi/snowflake/proxy
go build
nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

### 9. Alternative: Docker / Ansible
- Docker: `docker run -d --restart unless-stopped thetorproject/snowflake-proxy`
- Ansible Role: `galaxy.ansible.com/nvjacobo/snowflake`

---

## Detaillierter Original-Artikel

## 1. Internet-Zensur

Für eines der größten Probleme unserer Zeit halte ich neben dem Klimawandel die unerträgliche Verbreitung von [Propaganda](https://de.wikipedia.org/wiki/Propaganda) und Desinformation ([Fake-News](https://de.wikipedia.org/wiki/Fake_News)). Der Schaden, der dadurch entsteht, ist kaum zu benennen/fassen. Daher ist es so wichtig, etwas dagegen zu unternehmen. Wenn euer Internetzugang also nicht zensiert ist, dann solltet ihr die Installation bzw. den Betrieb von [Snowflake](https://snowflake.torproject.org/) in Betracht ziehen, um Menschen einen Zugang zu freien Informationen zu ermöglichen.

Snowflake wird als Browser-Add-on für [Firefox](https://addons.mozilla.org/de/firefox/addon/torproject-snowflake/) oder [Chrome](https://chromewebstore.google.com/detail/snowflake/mafpmfcccpbjnhfhjnllmmalhifmlcie) angeboten. Solange der Browser geöffnet ist, helft ihr Menschen in repressiven Staaten wie China oder Russland bei der Umgehung der Internet-Zensur. Im vorliegenden Beitrag erläutere ich die Installation von Snowflake auf einem [Raspberry Pi](https://de.wikipedia.org/wiki/Raspberry_Pi). Der Vorteil dieser Variante: Der kleine Raspberry Pi verbraucht kaum Strom und kann 24/7 den unzensierten Zugang zu Informationen ermöglichen.

## 2. Snowflake

Snowflake wird vom [Tor Project](https://www.torproject.org/) entwickelt. Der Quellcode steht unter der [BSD-Lizenz](https://de.wikipedia.org/wiki/BSD-Lizenz) und kann [von jedem eingesehen](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake) werden. Offiziell wird Snowflake wie folgt beschrieben:

> Snowflake is a system to defeat internet censorship. People who are censored can use Snowflake to access the internet. Their connection goes through Snowflake proxies, which are run by volunteers. For more detailed information about how Snowflake works see our [documentation wiki](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/wikis/home).

Wie auch [Obfs4](https://github.com/Yawning/obfs4/) oder [Meek-Azure](https://support.torproject.org/de/tor-browser/circumvention/unblocking-tor/) ist Snowflake ein [Pluggable Transport](https://obfuscation.github.io/), das mit Techniken wie [Domain-Fronting](https://de.wikipedia.org/wiki/Domain_Fronting) in der Lage ist, die staatlichen Blockademaßnahmen zu umgehen. [Pluggable Transports](https://obfuscation.github.io/) sind Teil des Tor-Browsers und lassen sich über Settings -> Tor -> Bridges aktivieren.

Aktiviert nun jemand innerhalb des Tor-Browsers Snowflake, braucht es Snowflake-Gegenstellen, zu denen der Browser dann eine Verbindung aufbauen kann. Und hier kommen wir ins Spiel: Jeder kann mit Snowflake mithelfen, dass Menschen in repressiven Staaten wie Russland eine Verbindung zum Tor-Netzwerk herstellen können. Es genügt ein Browser-Add-on in [Firefox](https://addons.mozilla.org/de/firefox/addon/torproject-snowflake/) oder [Chrome](https://chromewebstore.google.com/detail/snowflake/mafpmfcccpbjnhfhjnllmmalhifmlcie) zu installieren und schon wird der eigene Rechner zum Snowflake-Proxy. Der Tor-Client (integriert im Tor-Browser) stellt dann eine [WebRTC-Verbindung](https://de.wikipedia.org/wiki/WebRTC) [4] zu eurem Browser her (auf dem Snowflake installiert ist), der dann den Datenverkehr zwischen dem Snowflake-Proxy und der Snowflake-Bridge [5] bzw. dem Tor-Netzwerk vermittelt. Positiv: Snowflake-Nutzer haben keinen juristischen Ärger zu befürchten, da die angefragten Websites nicht über seinen Internetanschluss abgerufen werden, sondern über den Proxy ins Tor-Netzwerk geleitet werden. Die "letzte Meile" bzw. der finale Aufruf zum Dienst/Website erfolgt in diesem Konzept weiterhin durch den Exit-Node.

Je mehr Nutzer Snowflake installiert haben, desto schwieriger können die Verbindungen blockiert werden. Jeder Proxy hat eine eigene IP-Adresse, die die Zensoren blockieren müssen. Bei der Vielzahl an IP-Adressen, die ständig wechseln und damit ungültig werden, ist es nicht möglich, alle zu sperren.

Nachfolgend wird die Installation von Snowflake auf einem [Raspberry Pi](https://de.wikipedia.org/wiki/Raspberry_Pi) beschrieben. Alternativ zu diesem Weg wird ebenfalls ein [Docker-Image](https://hub.docker.com/r/thetorproject/snowflake-proxy) oder [Ansible Role](https://galaxy.ansible.com/nvjacobo/snowflake) angeboten.

## 3. Basisinstallation

Für die Installation ist mindestens eine microSD-Karte mit 4 Gigabyte erforderlich. Nachfolgend sind alle Schritte beschrieben, mit denen zunächst das [Raspberry Pi OS](https://www.raspberrypi.com/software/) (Debian Bullseye) auf die microSD-Karte installiert wird.

### 3.1 Raspberry Pi OS laden und entpacken

Mit dem [Raspberry Pi Imager](https://www.raspberrypi.com/software/), der für Windows, macOS und Linux (Ubuntu) bereitgestellt wird, lässt sich das Raspberry-Pi-OS-Image einfach auf die SD-Karte transferieren. Nach der Installation der Software muss im Grunde lediglich die SD-Karte mit dem Rechner verbunden und das entsprechende Image (Raspberry Pi OS Lite) ausgewählt werden. Ein kurzes Video [How to use Raspberry Pi Imager](https://piped.kavin.rocks/watch?v=ntaXWS8Lk34) beschreibt den Vorgang.

Es gibt aber auch andere Wege, um das Raspberry-Pi-OS-Image auf die SD-Karte zu transferieren. Nachfolgend wird dies kurz beschrieben. Vorab muss dazu das Raspberry-Pi-OS-Image auf den Rechner geladen werden. Klickt auf den [Link](https://www.raspberrypi.com/software/operating-systems/) und klickt anschließend auf den Download-Button bei Raspberry Pi OS Lite.

Das gepackte Image (bspw. 2022-01-28-raspios-bullseye-armhf-lite.zip) muss zunächst entpackt werden:

- Windows: Mit [7Zip](https://www.7-zip.org/) oder [Winrar](https://www.winrar.de/) entpacken
- Linux: Je nach Distribution ist ein grafisches Entpack-Tool bereits mitgeliefert
- macOS: Anklicken und auspacken

Steckt anschließend die SD-Karte in euren Rechner bzw. das Lesegerät.

### 3.2 Image auf SD-Karte transferieren

Anschließend muss das entpackte Image (bspw. 2022-01-28-raspios-bullseye-armhf-lite.img) auf die SD-Karte übertragen werden. Am einfachsten funktioniert das mit [Etcher](https://etcher.balena.io/) – einem quelloffenen Tool für Windows, Linux und macOS.

- Etcher: Zunächst wählt ihr Select Image und navigiert dann zum Ordner, in dem sich das entpackte Image befindet und wählt es aus. Anschließend wählt ihr das Ziellaufwerk, in unserem Fall also die eingelegte SD-Karte. Mit einem Mausklick auf Flash wird der Vorgang gestartet.
- Linux (Terminal): `sudo dd bs=4M conv=fsync if=2022-01-28-raspios-bullseye-armhf-lite.img of=/dev/sdX` – stellt unbedingt sicher, dass ihr bei `/dev/sdX` das korrekte Device/Gerät angegeben habt (also die SD-Karte). Eine ausführliche Beschreibung zur Installation über das Linux-Terminal findet ihr [hier](https://www.raspberrypi.com/documentation/computers/getting-started.html#installing-images-on-linux).
- macOS (Terminal): `sudo dd bs=1m if=2022-01-28-raspios-bullseye-armhf-lite.img of=/dev/rdiskN; sync` – stellt unbedingt sicher, dass ihr bei `/dev/rdiskN` das korrekte Device/Gerät angegeben habt (also die SD-Karte). Eine ausführliche Beschreibung zur Installation über das macOS-Terminal findet ihr [hier](https://www.raspberrypi.com/documentation/computers/getting-started.html#installing-images-on-mac-os).

### 3.3 SSH-Zugriff ermöglichen

Damit der SSH-Zugriff auf den Raspberry Pi möglich ist, muss dies zunächst [aktiviert](https://www.raspberrypi.com/documentation/computers/remote-access.html#enabling-the-server) werden:

> For headless setup, SSH can be enabled by placing a file named ssh, without any extension, onto the boot partition of the SD Card. When the Raspberry Pi boots, it looks for the ssh file. If it is found, SSH is enabled and the file is deleted. The content of the file does not matter; it could contain text, or nothing at all.

Legt also einfach eine neue Datei mit der Bezeichnung `ssh` auf der Boot-Partition der SD-Karte an. Das veranlasst den Raspberry Pi, den SSH-Zugriff zu aktivieren.

### 3.4 Raspberry Pi anschließen

Nachdem der Flash-Vorgang abgeschlossen ist, wird die SD-Karte vom Rechner entfernt und in das vorgesehene Einschubfach im Raspberry Pi gesteckt. Verkabelt den Raspberry Pi nun vollständig und schließt ihn mit dem Netzwerk- bzw. Ethernet-Kabel direkt an einem freien Port an eurem Router an.

### 3.5 Im Netzwerk erkennen

Ihr könnt den Raspberry Pi nun zum ersten Mal starten. Im Normalfall sollte euer Router einen bestimmten IP-Adressbereich reserviert haben, um mittels [DHCP](https://de.wikipedia.org/wiki/Dynamic_Host_Configuration_Protocol) eine IP-Adresse an den Pi zu vergeben. Da die IP-Adresse dynamisch vergeben wird, müsst ihr natürlich herausfinden, über welche IP-Adresse der Pi nun erreichbar ist:

- Router-Interface: Über das Router-Interface solltet ihr die IP-Adresse ablesen können. Bei einer Fritz!Box findet ihr die vergebene Adresse unter Heimnetz -> Netzwerk. Der Gerätename lautet `raspberrypi`. Mit einem Klick auf den Stift am Ende der Zeile könnt ihr die IP-Adresse ändern.
- nmap: Mit [nmap](https://nmap.org/) einfach kurz das lokale LAN scannen: `nmap 192.168.1.0/24`

## 4. Snowflake-Installation

Nachfolgend wird die Installation auf einem frisch ausgerollten Raspberry Pi OS dargestellt. Damit Snowflake funktioniert, sollte mindestens Debian Bullseye installiert sein. Das aktuelle Raspberry Pi OS erfüllt diese Anforderungen.

### 4.1 Installation

Zunächst wird eine SSH-Verbindung zum Raspberry Pi hergestellt – nachfolgend müsst ihr die IP-Adresse natürlich anpassen:

```bash
ssh pi@192.168.50.100 [Standardpasswort lautet raspberry]
```

Das Standard-Passwort sollte aus Sicherheitsgründen verändert werden:

```bash
passwd
```

Danach erfolgt erstmal eine Aktualisierung des Systems bzw. der installierten (Debian-)Pakete:

```bash
sudo apt-get update
sudo apt-get upgrade
```

Für den Betrieb von Snowflake müssen die folgenden (Debian-)Pakete installiert werden:

```bash
sudo apt-get install git
sudo apt-get install golang
```

Danach kann der Quellcode von Snowflake mittels [git](https://de.wikipedia.org/wiki/Git) heruntergeladen werden:

```bash
cd
git clone https://git.torproject.org/pluggable-transports/snowflake.git
```

Anschließend wechseln wir in das Snowflake-Verzeichnis und lösen den Build-Vorgang aus:

```bash
cd snowflake/proxy
go build
```

Danach ist Snowflake einsatzbereit. Mittels [nohup](https://de.wikipedia.org/wiki/Nohup) wird der Snowflake-Proxy gestartet und alle Aktivitäten in ein Logfile geschrieben:

```bash
nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

Mit dem nachfolgenden Befehl lässt sich der Status ausgeben bzw. wie viele Verbindungen über Snowflake initiiert wurden:

```bash
cat /home/pi/snowflake/proxy/snowflake.log
```

Beispielausgabe:

```
2022/04/05 08:09:25 In the last 1h0m0s, there were 14 connections. Traffic Relayed ↑ 32 MB, ↓ 2 MB.
2022/04/05 09:09:25 In the last 1h0m0s, there were 20 connections. Traffic Relayed ↑ 23 MB, ↓ 4 MB.
2022/04/05 10:09:25 In the last 1h0m0s, there were 21 connections. Traffic Relayed ↑ 193 MB, ↓ 11 MB.
2022/04/05 11:09:25 In the last 1h0m0s, there were 28 connections. Traffic Relayed ↑ 176 MB, ↓ 14 MB.
2022/04/05 12:09:25 In the last 1h0m0s, there were 13 connections. Traffic Relayed ↑ 45 MB, ↓ 4 MB.
[...]
```

### 4.2 Autostart

Nach einem Neustart des Raspberry Pi müsst ihr den Start-Befehl erneut ausführen. Da kann man mit [systemd](https://de.wikipedia.org/wiki/Systemd) sicherlich ein schickes Service-Script basteln, um Snowflake automatisch zu starten. Nachfolgend eine einfache Lösung, die ohne systemd auskommt:

```bash
sudo crontab -u pi -e
```

Und dort einfügen:

```bash
@reboot nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

### 4.3 Update

Ein Update der Snowflake-Umgebung sollte wie folgt möglich sein:

```bash
kill -9 $(pidof proxy)
cd /home/pi/snowflake/
git pull https://git.torproject.org/pluggable-transports/snowflake.git
cd /home/pi/snowflake/proxy
go build
```

Anschließend muss Snowflake wieder gestartet werden:

```bash
nohup /home/pi/snowflake/proxy/proxy > /home/pi/snowflake/proxy/snowflake.log 2>&1 &
```

## 5. Technische Details

Wer sich für die technischen Details hinter Snowflake interessiert, dem sei ein Blick auf das [Technical Overview](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/wikis/Technical-Overview) empfohlen. Anbei ein Auszug, wie der Vermittlungsprozess zwischen zwei Snowflake-Peers abläuft:

- Ein Nutzer in einer Region mit Internet-Zensur möchte auf das freie und offene Internet zugreifen. Er öffnet dazu den Tor-Browser und wählt Snowflake als [Pluggable Transport](https://obfuscation.github.io/) aus. Dadurch wird der Snowflake-Client gestartet.
- Freiwillige außerhalb der gefilterten/blockierten Region stellen mit dem Add-on ([Firefox](https://addons.mozilla.org/de/firefox/addon/torproject-snowflake/) / [Chrome](https://chromewebstore.google.com/detail/snowflake/mafpmfcccpbjnhfhjnllmmalhifmlcie)) oder als Stand-Alone-Lösung einen Snowflake-Proxy bereit.
- Der Snowflake-Client findet mittels Rendezvous-Strategie automatisch einige dieser freiwilligen Snowflake-Proxys.
- Diese beiden Snowflake-Peers stellen anschließend eine Peer-to-Peer-Verbindung über [WebRTC](https://de.wikipedia.org/wiki/WebRTC) her.
- Sobald WebRTC bereit ist, gibt der Snowflake-Client den WebRTC-Transport für die Nutzung durch Tor frei.
- In der Zwischenzeit verbindet sich der Snowflake-Proxy des Freiwilligen mit einem Tor-Relay und beginnt, den Verkehr zwischen dem Snowflake-Client und dem Tor-Relay weiterzuleiten.
- Der Snowflake-Proxy ermöglicht also den Zugriff auf das Tor-Netzwerk, mit dem ein Nutzer aus einer gefilterten/blockierten Region anschließend ungefiltert auf das Internet zugreifen kann.

Für diesen Vorgang sind drei Komponenten notwendig:

- **Snowflake-Client:** Der Snowflake-Client ist Teil des Tor-Browsers. Mittels Rendezvous-Strategie (siehe Broker) baut er eine Verbindung zu einem Snowflake-Proxy auf.
- **Snowflake-Proxy:** Der Snowflake-Proxy vermittelt Daten zwischen Snowflake-Clients und einem Ziel bzw. Website im Tor-Netzwerk. Damit der Snowflake-Proxy gefunden werden kann, meldet er sich bei einem Broker.
- **Broker:** Damit sich Snowflake-Clients und Snowflake-Proxys finden können, ist eine Rendezvous-Strategie erforderlich. Diese Aufgabe erfüllt der Broker, der den (Erst-)Kontakt zwischen Snowflake-Client und Snowflake-Proxy herstellt.

Der komplette Vorgang ist auf einem Diagramm skizziert (siehe Original-Artikel).

## 6. Fazit

Ein freies und unzensiertes Internet ist zu einem wichtigen Bestandteil unserer Demokratie und Zivilgesellschaft geworden. Wenn euer Internetzugang also nicht zensiert ist, dann solltet ihr die Installation bzw. den Betrieb von [Snowflake](https://snowflake.torproject.org/) in Betracht ziehen, um Menschen in repressiven Staaten einen Zugang zu freien Informationen zu ermöglichen.

---

**Bildquellen:**
- Snowflake: Tor Project from [Snowflake Tor Project](https://snowflake.torproject.org/)
- Snowflake diagram: Tor Project from [Technical Overview](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/wikis/Technical-Overview)

---

**Weiterführende Links:**
- [Snowflake Webseite](https://snowflake.torproject.org/)
- [Firefox Add-on](https://addons.mozilla.org/de/firefox/addon/torproject-snowflake/)
- [Chrome Extension](https://chromewebstore.google.com/detail/snowflake/mafpmfcccpbjnhfhjnllmmalhifmlcie)
- [Tor Project GitLab](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake)
- [Docker Image](https://hub.docker.com/r/thetorproject/snowflake-proxy)
- [Ansible Role](https://galaxy.ansible.com/nvjacobo/snowflake)
- [Technical Overview](https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/wikis/Technical-Overview)

---

*Gespeichert am: 06.12.2026*