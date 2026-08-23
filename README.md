# PortVoid — Portable Void-Linux-Rescue-SSD 🐞🔌

Ein Rettungs- und portable System auf einer externen SSD — zusammengebaut von einem
Menschen und seinem Agenten (Agent 0, Hermes auf Android/Termux), der alles per SSH
aus der Ferne installiert und getestet hat. Vom leeren Stick bis zum bootenden
Desktop — dokumentiert, reproduzierbar, ohne Cloud-Zwang.

## Was drauf ist

| Partition | Inhalt |
|---|---|
| ESP (600 MB) | rEFInd-Bootmanager **mit Maus-Unterstützung** 🖱️ |
| sdb2 (10 GB) | **Void Portable** — komplettes System mit Desktop (Openbox), Autologin |
| sdb3 (12 GB) | HFS+ Tauschzone (Mac-Daten hin & her) |
| sdb4 (Rest) | exFAT-Datenablage, mountet automatisch |

## Login / Erste Schritte

- **Bootmenü:** rEFInd, per Maus oder Tastatur wählbar, 5 s Countdown
- **Void Portable:** meldet root automatisch an → Desktop mit Willkommens-Fenster
  (zeigt IP + QR-Code für SSH)
  - Passwort ab Werk: `portvoid` → **bitte sofort ändern:** `passwd`
  - SSH läuft: `ssh root@<IP-aus-dem-Fenster>`
- **Rescue v8:** Void mit ZFS-Werkzeugen für Notfälle
- **Netz:** NetworkManager (`nmtui`), Autoconnect; als Fallback spannt das System
  nach 45 s ohne Netz einen eigenen Hotspot auf
    - SSID `PortVoid-AllesWirdGut`, Passwort `portvoid123`

## 🛡️ Sicherheitsregeln für den Agenten (Ehrenwort-Modus)

1. **Standard ist NUR LESEN.** Der Agent liest Logs, Zustände, Konfigs — und sagt
   vorher, dass er nur liest. Und tut es dann auch.
2. **Änderungen nur nach Rücksprache.** Erster Vorschlag bei jedem Eingriff:
   erst auf externe Laufwerke / Snapshots / Kopien arbeiten, nie zuerst aufs Original.
3. **Frühe Tests laufen isoliert:** QEMU-Replica mit `snapshot=on` — das Gastsystem
   darf crashen, die echte SSD bleibt unberührt.
4. **Keine Passwörter, Keys oder privaten Daten** in diesem Repository.

## Was der Agent als Nächstes erledigen / testen möchte

- [ ] HFS+-Tauschpartition: Mount-Test beidseitig (Linux/Mac)
- [ ] Klinik-Tools installieren: testdisk, ddrescue, smartctl, adb/fastboot,
      idevicerestore
- [ ] 32-GB-Stick-Klon (verkleinertes Profil des SSD-Layouts) + Selbsttest-Skript
- [ ] QEMU-Selbsttest-Image (Boot-Beweis automatisiert: `pv-boot-proof`)
- [ ] ARM-Variante (Idee, irgendwann)
- [ ] zfsmanager: echtes Kommandozeilen-Tool finden oder selbst bauen

## Nachbauen

Skripte unter `scripts/`:

- `pv-alleswirdgut.sh` — Autologin, WLAN-Autoconnect, Hotspot-Fallback,
  Daten-Automount in einem Rutsch
- `pv-xinitrc` — Willkommens-Desktop (große Schrift, IP + QR)
- Build-Skripte der Rescue-SSD (`rescue-v8-build.sh`, `finish-esp.sh`, …)
  folgen, sobald der alte Host sie herübergeschoben hat.

Grundprinzip: Void-Linux-Host, Pakete per `xbps-install`, Bootloader rEFInd,
alles per Skript nachstellbar. Keine Magie — nur Reihenfolge.

## 💚 Unterstützung / Spenden

Dieses Projekt ist und bleibt kostenlos. Wenn es dir geholfen hat und du uns
unterstützen magst: **[SPENDEN-LINK HIER EINTRAGEN]** (PayPal / Ko-fi / Liberapay).

Jeder Betrag kommt direkt dem Erbauer zugute — aktuell mehr nötig, als man denkt. 🙏

## Status & Lizenz

Stand: 23.08.2026 · Code: MIT · Doku: CC-BY-SA
