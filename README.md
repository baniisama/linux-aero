# Linux Aero

Distro Linux hasil remix **Kubuntu 26.04.1** dengan tampilan **Frutiger Aero**: langit biru, padang rumput hijau, panel hijau, dan widget semi transparan. Tujuannya *plug and play*: di-boot dari USB, lalu langsung bisa dipakai.

Linux Aero dibangun di atas Kubuntu. Kredit untuk sistem dasarnya milik **Canonical**, **Ubuntu**, dan **KDE**.

## Fitur

- Tema, widget, panel, dan pengaturan desktop diterapkan otomatis ke setiap pengguna baru lewat `/etc/skel`.
- Wallpaper Frutiger Aero dipasang sebagai paket wallpaper dan diterapkan otomatis pada sesi pertama.
- Akun bawaan dibuat otomatis setiap boot (sesi live maupun sistem terpasang):

| Akun | Peran | Group | Kata sandi demo |
|------|-------|-------|-----------------|
| `student1` | user biasa | `students` | `student123` |
| `master` | administrator | `sudo`, `students` | `master123` |

- Folder bersama `/srv/shared` (izin `2770`, group `students`).
- Perintah `showusers` menampilkan daftar user, group, admin, dan izin folder bersama.

> Kata sandi di atas hanya untuk demo. Pada penggunaan sungguhan, wajibkan penggantian kata sandi pada login pertama (`chage -d 0 NAMAUSER`).

## Struktur repositori

```
linux-aero/
├── scripts/      make-demo-users.sh, showusers, frutiger-wallpaper.sh
├── systemd/      demo-users.service, frutiger-wallpaper.desktop
├── config/       pengaturan Plasma (panel, widget, warna, shortcut)
├── plasmoids/    widget tambahan dari toko KDE (jika ada)
├── docs/         laporan dan dokumentasi
├── install.sh    memasang semua berkas di atas ke dalam terminal Cubic
└── README.md
```

ISO tidak disimpan di repositori ini karena ukurannya (5,11 GiB) melebihi batas GitHub. Gunakan tautan di bagian Unduhan.

## Unduhan

- ISO: `[TAUTAN ISO]`
- Nama berkas: `Frutiger_linuxv3.iso`
- Ukuran: 5,11 GiB (5.481.586.688 byte)
- Checksum MD5: `d4eb2ff6d697a89b05b4ea839b959e2c`

Periksa keutuhan setelah mengunduh:

```bash
md5sum Frutiger_linuxv3.iso        # Linux
Get-FileHash Frutiger_linuxv3.iso -Algorithm MD5   # Windows PowerShell
```

## Lisensi

Berkas skrip dan konfigurasi pada repositori ini dirilis di bawah lisensi MIT. Komponen Kubuntu, Ubuntu, dan KDE tetap mengikuti lisensi masing-masing.
