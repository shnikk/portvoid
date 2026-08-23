# PLAN-WENN-NETZ-WEG.md — PortVoid ohne Internet

Stand: 23.08.2026 Abend. Falls das Internet pausiert — hier steht, was geht.

## Was SOFORT offline funktioniert
- **PortVoid booten** (SSD an Laptop): Desktop, Autologin, Willkommensfenster,
  deutsche Tastatur, große Schrift — alles lokal.
- **Agent per SSH im PortVoid** — solange Handy-Hotspot an ist
  (Hotspot braucht KEIN mobiles Internet! Nur WLAN-Verbindung Handy↔Laptop).
  → Ich kann offline weiterarbeiten: Konfigs, Skripte, Tests im lokalen Netz.
- **Daten-Partition** (/media/daten): Dateien hin und her, Backups.

## Was PAUSIERT (braucht Internet)
- xbps-Pakete nachinstallieren (Klinik-Tools etc.)
- GitHub-Push des Repos `~/pv-repo` (lokal fertig, Commit a5c0495)
- Web-Recherche

## Wenn Internet zurück ist — Reihenfolge
1. **Neuer GitHub-Token** erstellen (github.com → Settings → Developer settings →
   Personal access tokens, Haken: repo). Token dem Agenten geben (oder in
   GITHUB_TOKEN eintragen) → `bash ~/pv-repo/push-to-github.sh` — fertig.
   Alternativ: Bundle hochladen: `git clone ~/portvoid.bundle` woanders.
2. Klinik-Tools installieren: testdisk, gparted, smartmontools, ddrescue,
   android-tools, libimobiledevice
3. System-Update PortVoid: `xbps-install -Su`
4. Stick-Klon-Profil 32G bauen + Selbsttest

## Sicherheitsregeln (gilt immer, auch offline)
- Agent liest standardmäßig NUR und sagt es vorher an.
- Änderungen: erst Kopie/Snapshot/externes Laufwerk, nie zuerst Original.
- Testläufe in QEMU mit snapshot=on (echte SSD unberührt).

## Spenden-Gedanke
Im README ist eine Spenden-Sektion vorbereitet (Platzhalter).
Wenn es passt: PayPal.me- oder Ko-fi-Link eintragen — mehr nicht.
