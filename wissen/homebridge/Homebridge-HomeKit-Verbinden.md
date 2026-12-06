# Homebridge mit HomeKit verbinden – Offizielle Anleitung

**Quelle:** [Homebridge Wiki – GitHub](https://github.com/homebridge/homebridge/wiki/Connecting-Homebridge-To-HomeKit)  
**Kategorie:** Homebridge, HomeKit, Apple Home, Smart Home  
**Voraussetzung:** Homebridge bereits installiert & läuft (siehe [Homebridge Wiki](https://github.com/homebridge/homebridge/wiki))

---

## ⚡ KURZANLEITUNG (Quick-Start)

### Homebridge zur Home-App hinzufügen (Standard-Methode)

1. **Home-App** auf iPhone/iPad/Mac öffnen
2. **Home-Tab** → `+` (oben rechts) → **„Gerät hinzufügen“**
3. **QR-Code scannen** aus:
   - Homebridge UI → Seitenleiste → QR-Code
   - ODER Homebridge-Logs (Terminal: `homebridge` starten → QR im Log)
4. **Fertig** – Bridge wird hinzugefügt
   - Meldung „Zusätzliche Einrichtung erforderlich“ = OK (keine Accessoires Yet)
   - **Kameras & TVs** müssen **jeweils einzeln** gekoppelt werden!

### Homebridge manuell ohne QR-Code koppeln

1. Home-App → Home-Tab → `+` → **„Gerät hinzufügen“**
2. **„Ich habe keinen Code oder kann nicht scannen“**
3. Homebridge in der Liste auswählen
4. **PIN eingeben** (unter QR-Code in UI/Logs) ODER Kamera → QR scannen

### Homebridge aus Home-App entfernen

1. Home-App → Home-Tab → `•••` (oben links) → **„Home-Einstellungen“**
2. Nach unten scrollen → **„Home-Hubs & Bridges“**
3. Gewünschte Homebridge-Instanz wählen → **„Bridge aus Home entfernen“**
4. ⚠️ **Wichtig:** Nach Entfernen **muss Bridge zurückgesetzt werden** vor erneuter Hinzufügung!

---

## 🔧 Homebridge zurücksetzen (Reset)

### Via Homebridge UI (empfohlen)
1. Homebridge UI öffnen: `http://<pi-ip>:8581` (Standard-Port)
2. Seitenmenü → **Einstellungen** → **Bridges**
3. **„Alle Bridges zurücksetzen“** ODER **„Einzelne Bridges zurücksetzen“**

### Manuell (Dateisystem)
```bash
# Homebridge stoppen
sudo systemctl stop homebridge   # oder: pm2 stop homebridge / docker stop homebridge

# Persist- & Accessories-Ordner löschen
# Standard-Speicherort (systemd):
rm -rf /var/lib/homebridge/persist
rm -rf /var/lib/homebridge/accessories

# Falls anderer Speicherort (config.json → "storagePath"):
rm -rf <storagePath>/persist
rm -rf <storagePath>/accessories

# Homebridge neu starten
sudo systemctl start homebridge
```

---

## 🌐 Matter-Support (Homebridge v2+)

> **Optional, standardmäßig AUS.** Nur aktivieren, wenn Plugin Matter unterstützt!  
> Liste: [Matter Plugins Wiki](https://github.com/homebridge/homebridge/wiki/Matter-Plugins)

### Matter aktivieren
1. Homebridge UI → Einstellungen
2. **Haupt-Bridge:** Einstellungen → **Matter-Einstellungen** → Matter aktivieren
2. **Child Bridge:** Plugin-Child-Bridge-Config öffnen → Matter aktivieren
3. **Homebridge neustarten**
4. Matter-App (Apple Home, Google Home, Alexa, SmartThings…) öffnen
5. **Matter-QR-Code** in Homebridge UI scannen
5. Warnung „Unzertifiziertes Zubehör“ = **erwartet** (Homebridge ist kein zertifiziertes Matter-Produkt)

---

## 📋 Wichtige Hinweise & Troubleshooting

| Situation | Lösung |
|-----------|--------|
| Bridge lässt sich nicht hinzufügen | Homebridge UI → Bridges zurücksetzen (s. oben) |
| Bridge bereits entfernt, jetzt neu hinzufügen | **Reset nötig!** (s. oben) |
| Kameras / TVs fehlen | Jede Kamera/TV einzeln über „Gerät hinzufügen“ koppeln |
| Child Bridges | Werden als separate Bridges angezeigt, jeweils koppeln |
| PIN vergessen | Homebridge UI → QR-Code Bereich → PIN angezeigt / Logs prüfen |
| Homebridge UI nicht erreichbar | Port 8581 prüfen, Firewall, `config.json` → `ui.port` |

---

## 🔗 Weiterführende Links

- [Homebridge Wiki (Hauptseite)](https://github.com/homebridge/homebridge/wiki)
- [Homebridge UI (Config UI X)](https://github.com/homebridge/homebridge-config-ui-x)
- [Child Bridges Wiki](https://github.com/homebridge/homebridge/wiki/Child-Bridges)
- [Matter Plugins Wiki](https://github.com/homebridge/homebridge/wiki/Matter-Plugins)
- [Matter-Support in Homebridge](https://github.com/homebridge/homebridge#matter-support)

---

*Gespeichert am: 06.12.2026*