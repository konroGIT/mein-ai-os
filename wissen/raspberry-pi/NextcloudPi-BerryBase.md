# NextcloudPi auf dem Raspberry Pi – BerryBase Anleitung

**Quelle:** [blog.berrybase.de](https://blog.berrybase.de/nextcloud-auf-dem-raspberry-pi/)  
**Kategorie:** Raspberry Pi, Selbstgehostete Cloud, Nextcloud, NextCloudPi  
**Alternative:** Offizielle Nextcloud / heise-Anleitung

---

## ⚡ KURZANLEITUNG (Quick-Start)

### Hardware
- Raspberry Pi (3/3+/4 empfohlen) + Netzteil
- microSD-Karte (≥ 8 GB, Class 10 / A1/A2)
- USB-Festplatte/SSD (für Nutzdaten)
- Ethernet-Kabel (LAN empfohlen)

### 1. Installation – Weg A: Skript auf bestehendem Raspberry Pi OS
```bash
# Terminal öffnen (lokal oder via SSH)
curl -sSL https://raw.githubusercontent.com/nextcloud/nextcloudpi/master/install.sh | sudo bash
# Skript führt durch die Einrichtung
```

### 2. Installation – Weg B: Fertiges NextCloudPi-Image (empfohlen)

**Download:**
- GitHub: https://github.com/nextcloud/nextcloudpi → Ordner `NextCloudPi_RpI_xyz` → neueste `.tar.bz2`

**Linux/macOS – Terminal:**
```bash
cd /home/${USER}/Downloads
tar -xvf NextCloudPi_XX-XX-XX.tar.bz2
sudo dd bs=4M if=NextCloudPi_XX-XX-XX.img of=/dev/sdX   # sdX = microSD-Gerät!
sync
```

**Linux/macOS – GUI (BalenaEtcher):**
1. `.tar.bz2` entpacken → `.img` Datei
2. BalenaEtcher starten → "Select Image" → `.img` wählen
3. SD-Karte prüfen → "Flash"

**Windows:**
1. 7-Zip installieren → `.tar.bz2` → "hier entpacken" → `.tar` → erneut "hier entpacken" → `.img`
2. BalenaEtcher starten → Image + SD-Karte wählen → "Flash"

**Nach dem Flashen (optional, für SSH):**
- Leere Datei `ssh` (ohne Endung) auf der Boot-Partition der SD-Karte anlegen

### 3. Erste Aktivierung
```bash
# Pi booten (LAN + Strom), ca. 1-2 Min warten
# Browser: https://nextcloudpi.local:4443  (oder Pi-IP aus Router)
# Sicherheitswarnung akzeptieren (selbstsigniert)
# User: ncp
# Passwort: WIRD ANGEZEIGT → SOFORT KOPIEREN & SICHERN!
# Klick: "Activate"
```

### 4. Wizard (Einrichtungsassistent)
```
https://<pi-ip>:4443/wizard/
```

**USB-Configuration:**
- USB-Festplatte/SSD anschließen
- "Yes" → "Continue" → **"Format USB"** (löscht alles!)
- "Move data to USB" → Datenverzeichnis verschieben

**External Access (Fernzugriff, optional):**
- DNS-Dienst: FreeDNS (https://freedns.afraid.org/) oder NoIp
- Portfreigabe im Router: 443/4443 → Pi-IP

### 5. Nextcloud Web-UI
```
URL: https://<pi-ip>  oder  https://nextcloudpi.local
User: ncp
Passwort: (bei Aktivierung gesetzt)
```
- Passwort ändern: oben rechts → Benutzer → Passwort
- Clients installieren (Desktop/Mobile) → IP + Login

### 6. Administration (NextCloudPi-Panel)
```
https://<pi-ip>:4443/wizard/   oder   :4443
```
- **nc-admin / NCP Password** – Passwörter ändern
- **SSL-Zertifikate** – Let’s Encrypt
- **Updates** – Nextcloud & NextCloudPi
- **Backups** – Config & Daten
- **Dienste** – MariaDB, Redis, Cron, Fail2Ban, UFW

---

## Detaillierter Original-Artikel

Du möchtest nicht, dass deine Daten bei großen Technologiekonzernen landen? Dann haben wir hier etwas für dich! Mit NextCloud sind deine Daten sicher!

Schon jetzt ist die Cloud nicht mehr aus unserem Leben wegzudenken. Ob Dropbox, Apple Cloud oder Google Drive, die Cloud ist ein ständiger Begleiter geworden. Auch viele Softwareherausgeber stellen ihr Angebot um. Viele Programme die du kennst kannst du nur noch in der Cloud nutzten, man denke beispielsweise an die Creative Cloud von Adobe. Wenn du nicht möchtest, dass deine Daten bei einem großen Techkonzern landen, dann haben wir hier eine Lösung für dich!

---

## Was benötigst du für das Projekt

- Zunächst benötigst du einen Raspberry Pi mit Netzteil.
- Eine MicroSD-Karte für das Betriebssystem des Raspberrys.
- Eine USB-Festplatte zur Speicherung deiner Daten.

---

## Was ist Nextcloud?

Nextcloud ist eine OpenSource-Lösung, mit der du Dateien in einer Cloud speichern kannst, ohne die Kontrolle über diese zu verlieren. Die Lösung stammt vom gleichen Anbieter wie OwnCloud und bietet dabei höchste Sicherheitsstandards. Mit Features wie Zugriffskontrolle und Schutz vor Bruteforce-Attacken bleibt deine Datenübertragung und -speicherung sicher und verschlüsselt.

**Neu in Nextcloud Hub 7:**

- **Unified Search:** Durchsuche alle deine Daten und externe Quellen wie GitHub in einer zentralen Suche.
- **Global Out-of-Office-Funktion:** Setze einen Abwesenheitsstatus, der überall auf der Plattform angezeigt wird.
- **Integration von KI-Assistenten:** Nutze den Aleph Alpha Large Language Model für mehr Privatsphäre und Datenhoheit.
- **Verbesserungen in Nextcloud Files und Photos:** Eine neu geschriebene Benutzeroberfläche und Unterstützung für iOS Live Photos sowie EXIF-Metadaten.

---

## Wie installiere ich mir eine Nextcloud Pi auf dem Raspberry Pi?

Die Installation von Nextcloud auf einem Raspberry Pi ist unkompliziert und kann auf verschiedene Arten erfolgen. Wir stellen dir zwei Methoden vor, einschließlich der neuesten Version – Nextcloud Hub 7.

### Möglichkeit 1: Installationsskript auf bestehendem System

Wenn du bereits einen Raspberry Pi im Betrieb hast, kannst du einfach den Terminal deines Raspberrys öffnen und ein Installationsskript ausführen lassen. Das Skript kannst du dir [hier](https://raw.githubusercontent.com/nextcloud/nextcloudpi/master/install.sh) ansehen. Um NextcloudPi zu installieren, musst du einfach den folgenden Befehl in den Terminal deines Raspberrys eingeben:

```bash
curl -sSL https://raw.githubusercontent.com/nextcloud/nextcloudpi/master/install.sh | sudo bash
```

Im Anschluss wird dich das Skript durch den Installationsprozess leiten. Dies ist die wohl einfachste Möglichkeit NextcloudPi zu installieren.

### Möglichkeit 2: Fertiges NextCloudPi-Image

Um NextCloudPi auf deinem Raspberry Pi zu installieren, besuche zunächst die Webseite [GitHub](https://github.com/nextcloud/nextcloudpi). Dort findest du unter einem spezifischen Verzeichnis, benannt als "NextCloudPi_RpI_xyz", die aktuellste Version für den Raspberry Pi. Lade diese Datei herunter.

#### Linux & MacOS – GUI

1. Im ersten Schritt gehst du auf die Webseite von GitHub und lädst dir das richtige Image für deinen Raspberry herunter. Die Dateien befinden sich im Ordner `NextCloudPi_Rpi_xx-xx-xx`.
2. Lade dir die Dateien im Ordner `NextCloudPi_Rpi_xx-xx-xx` herunter und speichere die Datei auf deiner MicroSD-Karte. Die `.img` Datei `NextCloudPi_Rpi_xx-xx-xx.img` befindet sich in der `.tar.bz2`-Datei.
3. Doppelklicke auf die `.tar.bz2`-Datei, dann klicke auf "Extrahieren".
4. Klicke auf "Show the files".
5. Lade Etcher von deren [Website](https://www.balena.io/etcher/) herunter.
6. Doppelklicke auf die `.zip`-Datei.
7. Klicke doppelt auf die `.AppImage`-Datei.
8. Nun klicke im soeben geöffneten Fenster auf "Select Image". Suchen Sie Ihr Image (die `.img`-Datei), das du gerade entpackt hast, und klicken Sie auf "Öffnen".
9. Etcher erkennt automatisch deine SD-Karte, aber vergewissere dich, dass es diejenige ist, auf der du das Image installieren möchtest.
10. Klicke in Etcher auf "Flash".

#### Linux & MacOS – Terminal

1. Lade das NextcloudPi Image herunter. Die `NextCloudPi_Rpi_xx-xx-xx.img`-Datei kannst du im Ordner `NextCloudPi_Rpi_xx-xx-xx` finden. Sie befindet sich in der `.tar.bz2`-Datei.
2. Öffne den Terminal und führe die folgenden Befehle aus.
3. Mit dem Befehl `cd /home/${USER}/Downloads` (oder Name des Verzeichnisses) wechselst du in das Verzeichnis, in dem du die Datei gespeichert hast.

```bash
cd /home/${USER}/VerzeichnisName
```

4. Ersetzen Sie XX-XX-XX mit der Version, die du heruntergeladen hast und führen Sie den Befehl `tar -xvf NextCloudPi_XX-XX-XX.tar.bz2` aus, um das Image zu extrahieren.

```bash
tar -xvf NextCloudPi_XX-XX-XX.tar.bz2
```

5. Führen den Befehl `sudo dd bs=4M if=NextCloudPi_XX-XX-XX.img of=/dev/sdx` aus. `/dev/sdx` ist dabei der Name deiner MicroSD-Karte.

```bash
sudo dd bs=4M if=NextCloudPi_XX-XX-XX.img of=/dev/sdx
```

6. Führen Sie den Befehl `sync` aus.

```bash
sync
```

#### Windows

1. Im ersten Schritt installierst du Etcher von deren [Website](https://www.balena.io/etcher/).
2. Nun installierst du 7-Zip von der Website des Herstellers.
3. Starte den 7-Zip-Manager und suche die heruntergeladene `.tar.bz2`-Datei. Klicken nun mit der rechten Maustaste auf die Datei und wähle "hier entpacken" aus. Wählen Sie dann die gerade entpackte `.tar`-Datei aus, klicken Sie mit der rechten Maustaste und wählen Sie erneut "hier entpacken". Sie sollten nun eine `.img`-Datei sehen.
4. Jetzt starten Sie Etcher und klicken Sie auf "Select Image". Suchen Sie Ihr Image (die `.img`-Datei), das Sie gerade extrahiert haben, und klicken Sie auf "Öffnen".
5. Etcher erkennt automatisch die SD-Karte, aber vergewissern Sie sich, dass es diejenige ist, auf der Sie das Image installieren möchten.
6. Klicken Sie in Etcher auf "Flash".

---

## So konfigurierst du Nextcloud auf deinem Raspberry Pi

Wenn du die Installation mit einer der beiden vorgestellten Möglichkeiten abgeschlossen hast, verbinde deinen Raspberry mit dem gleichen Netzwerk wie deinen anderen Computer.

Dein Raspberry ist ab sofort für andere Computer erreichbar. Alles was du dafür machen musst ist, die folgende Adresse in die Adresszeile deines Browsers einzugeben.

```
https://nextcloudpi.local:4443
```

Gebe diese Adresse in deinen Browser ein um deinen Raspberry Pi zu erreichen.

- Beim erstmaligen Anmelden zeigt dein Nextcloud System nun das Passwort und den Standardnutzernamen "ncp" an. Das Passwort kopierst du dir.
- **Das Passwort solltest du unbedingt kopieren!**
- Jetzt musst du auf "Activate" klicken. Wenn du nun das nächste mal die Adresse wirst du nun von einem Einrichtungsassistenten begrüßt. Sollte sich dieser nicht automatisch öffnen, kannst du die IP-Adresse deines NextcloudPi auch im Browser mit dem Zusatz `:4443/wizard/` aufrufen.
- Klicke hier auf "Ausführen"

### Der Einrichtungsassistent

- Im Schritt "External access" hilft dir der Einrichtungsassistent deinen Raspberry für den Fernzugriff zu konfigurieren. Damit dies klappt benötigst du einen DNS-Dienst wie [FreeDNS](https://freedns.afraid.org/) und eine Portfreigabe auf deinem Router.

---

## Herzlichen Glückwunsch du hast es geschafft!

Falls du deine Installation und Konfiguration erfolgreich abgeschlossen hast, solltest du nun in der Lage sein NextcloudPi zu nutzen!

Das Userinterface deiner Nextcloud sieht dabei so aus:

*Deine Nextcloud.*

Wir wünschen dir viel Spaß dabei die Möglichkeiten deiner Cloud zu entdecken!

Dein BerryBase-Team!

---

*Gespeichert am: 06.12.2026*