#!/bin/bash
# pv-alleswirdgut.sh – PortVoid-Fixes 23.08.: Autologin + Autoconnect + Hotspot-Fallback + Daten-Mount
set -e
M=/mnt/portvoid
mount | grep -q " $M " || sudo mount /dev/sdb2 "$M"

echo "== 1) Autologin root am tty1 =="
sudo sed -i 's|GETTY_ARGS="--noclear"|GETTY_ARGS="--noclear --autologin root"|' $M/etc/sv/agetty-tty1/conf
grep GETTY_ARGS $M/etc/sv/agetty-tty1/conf

echo "== 2) poco autoconnect erzwingen (ohne Secret auszugeben) =="
sudo grep -q "autoconnect=true" $M/etc/NetworkManager/system-connections/poco.nmconnection || \
  sudo sed -i 's/^autoconnect=.*/autoconnect=true/' $M/etc/NetworkManager/system-connections/poco.nmconnection
sudo chmod 600 $M/etc/NetworkManager/system-connections/poco.nmconnection

echo "== 3) Hotspot-Fallback pv-net (kein Netz nach 45s -> eigener AP) =="
sudo tee $M/usr/local/bin/pv-net.sh > /dev/null <<'EOF'
#!/bin/sh
# Alles-wird-gut: wartet auf Verbindung; sonst eigener Hotspot
i=0
while [ "$i" -lt 45 ]; do
  nmcli -t -f STATE general status 2>/dev/null | grep -q "^connected" && { sleep 120; exit 0; }
  i=$((i+1)); sleep 1
done
IF=$(nmcli -t -f DEVICE,TYPE device status 2>/dev/null | grep ":wifi$" | cut -d: -f1 | head -1)
if [ -n "$IF" ]; then
  nmcli device wifi hotspot ifname "$IF" ssid PortVoid-AllesWirdGut password portvoid123 2>/dev/null
fi
sleep 120
EOF
sudo chmod +x $M/usr/local/bin/pv-net.sh
sudo mkdir -p $M/etc/sv/pv-net
sudo tee $M/etc/sv/pv-net/run > /dev/null <<'EOF'
#!/bin/sh
/usr/local/bin/pv-net.sh
EOF
sudo chmod +x $M/etc/sv/pv-net/run
sudo ln -sf /etc/sv/pv-net $M/etc/runit/runsvdir/default/pv-net
ls -la $M/etc/runit/runsvdir/default/ | grep pv-net

echo "== 4) Daten-Partition sdb4 (exFAT) automounten =="
DUID=$(sudo blkid -o value -s UUID /dev/sdb4)
echo "Daten-UUID: $DUID"
sudo mkdir -p $M/media/daten
grep -q "$DUID" $M/etc/fstab || echo "UUID=$DUID /media/daten exfat defaults,uid=0,gid=0,umask=000,noatime 0 0" | sudo tee -a $M/etc/fstab > /dev/null
echo "--- fstab jetzt:"
sudo cat $M/etc/fstab

echo "== 5) Beweis: startx + xinitrc + bash_profile vorhanden =="
ls $M/usr/bin/startx && echo "startx OK"
sudo head -1 $M/root/.bash_profile
sync
sudo umount $M
echo "=== ALLES EINGETRAGEN ==="
