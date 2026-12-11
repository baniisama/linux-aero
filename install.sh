#!/bin/bash
# Memasang berkas Linux Aero ke dalam sistem Cubic (jalankan di terminal Cubic sebagai root).
# Pemakaian: cd linux-aero && ./install.sh
set -e

if [ "$(id -u)" -ne 0 ]; then
  echo "Jalankan sebagai root (di terminal Cubic)." >&2
  exit 1
fi

REPO="$(cd "$(dirname "$0")" && pwd)"
echo "Folder repo: $REPO"

# 1. Skrip
mkdir -p /usr/local/bin
cp "$REPO"/scripts/* /usr/local/bin/
chmod +x /usr/local/bin/make-demo-users.sh /usr/local/bin/showusers /usr/local/bin/frutiger-wallpaper.sh

# 2. Layanan pembuat akun (jalan setiap boot) dan autostart wallpaper
cp "$REPO"/systemd/demo-users.service /etc/systemd/system/
systemctl enable demo-users.service
mkdir -p /etc/xdg/autostart
cp "$REPO"/systemd/frutiger-wallpaper.desktop /etc/xdg/autostart/

# 3. Pengaturan desktop untuk pengguna baru
mkdir -p /etc/skel/.config
cp -r "$REPO"/config/. /etc/skel/.config/

# 4. Widget tambahan (opsional)
if [ -d "$REPO/plasmoids" ]; then
  mkdir -p /etc/skel/.local/share/plasma/plasmoids
  cp -r "$REPO"/plasmoids/. /etc/skel/.local/share/plasma/plasmoids/
fi

# 5. Wallpaper (opsional, tidak ada di repo)
WP="$REPO/wallpaper/frutiger-aero.jpg"
if [ -f "$WP" ]; then
  D=/usr/share/wallpapers/FrutigerAero
  mkdir -p "$D/contents/images"
  cp "$WP" "$D/contents/images/1920x1080.jpg"
  echo '{"KPlugin":{"Id":"FrutigerAero","Name":"Frutiger Aero"}}' > "$D/metadata.json"
  chmod -R a+rX "$D"
  APPLETS=/etc/skel/.config/plasma-org.kde.plasma.desktop-appletsrc
  [ -f "$APPLETS" ] && sed -i 's|^Image=.*|Image=file:///usr/share/wallpapers/FrutigerAero|' "$APPLETS"
  echo "Wallpaper terpasang."
else
  echo "PERINGATAN: wallpaper/frutiger-aero.jpg tidak ditemukan. Wallpaper dilewati."
fi

echo
echo "Pemeriksaan:"
ls -l /usr/local/bin | grep -E "make-demo-users|showusers|frutiger-wallpaper" || true
echo -n "demo-users.service: "; systemctl is-enabled demo-users.service || true
grep "^Image=" /etc/skel/.config/plasma-org.kde.plasma.desktop-appletsrc 2>/dev/null || true
echo "Selesai. Lanjutkan ke halaman berikutnya di Cubic."
