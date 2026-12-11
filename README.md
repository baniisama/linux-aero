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

## Memakai ISO

1. Tulis ISO ke USB (minimal 8 GB, **isi USB akan terhapus**) dengan [Rufus](https://rufus.ie). Saat ditanya, pilih **DD Image mode**.
2. Boot dari USB (tombol menu boot biasanya F12, F10, F2, Esc, atau Del). Jika USB tidak muncul, nonaktifkan Secure Boot.
3. Pilih **Try** untuk mencoba tanpa memasang, atau **Install** untuk memasang ke disk.

Setelah menulis ke USB, Windows dapat meminta disk diformat. Abaikan dan jangan diformat.

## Membangun ulang ISO

Kebutuhan: Kubuntu (bisa di mesin virtual), [Cubic](https://github.com/PJ-Singh-001/Cubic), ISO Kubuntu 26.04.1, dan ruang disk kosong sekitar 30 GB.

1. Pasang Cubic:
   ```bash
   sudo apt-add-repository universe
   sudo apt-add-repository ppa:cubic-wizard/release
   sudo apt update && sudo apt install cubic
   ```
2. Siapkan wallpaper sendiri (tidak disertakan di repo). Simpan sebagai `wallpaper/frutiger-aero.jpg` di dalam folder repo ini.
3. Buka Cubic, pilih folder proyek, dan pilih ISO Kubuntu 26.04.1.
4. Pada halaman terminal Cubic, salin folder repo ini ke dalamnya (seret dan lepas), lalu jalankan:
   ```bash
   cd linux-aero
   chmod +x install.sh
   ./install.sh
   ```
5. Lanjutkan melalui halaman Cubic (biarkan kernel teratas terpilih), pilih kompresi (`zstd` lebih cepat, `xz` lebih kecil), lalu klik **Generate**.
6. Tunggu sampai Cubic menampilkan lokasi ISO. Jangan memakai ISO yang belum selesai dibuat.
7. Uji di mesin virtual sebelum menulis ke USB.

Catatan:
- Pastikan ruang disk cukup. Build yang kehabisan ruang menghasilkan ISO rusak (gejalanya: `invalid magic number` saat boot).
- Berkas di `config/` sudah diproses, jadi alamat folder home lama tidak perlu diganti.
- Tema layar login memakai tema bawaan Kubuntu. Berkas konfigurasi SDDM sengaja tidak diubah agar login otomatis sesi live tetap bekerja.

## Pengujian singkat

Setelah boot ke sesi live, buka Konsole:

```bash
showusers                        # daftar user, group, admin, folder bersama
su - student1                    # kata sandi: student123
sudo apt update                  # ditolak (bukan anggota sudo)
echo "halo" > /srv/shared/halo.txt
exit
su - master                      # kata sandi: master123
sudo apt update                  # berhasil
cat /srv/shared/halo.txt         # terbaca (sama-sama anggota students)
cat /home/student1/catatan.txt   # permission denied (folder pribadi terpisah)
exit
```

Akun sesi live bernama `frutiger` dan memiliki sudo tanpa kata sandi. Pakai `student1` dan `master` untuk menguji pembatasan hak.

## Rencana ke depan

- Tema layar login kustom
- Animasi boot (Plymouth) yang tampil pada sistem terpasang
- Aplikasi bawaan: peramban, aplikasi perkantoran, pemutar media

## Kredit

- Sistem dasar: [Kubuntu](https://kubuntu.org), [Ubuntu](https://ubuntu.com) (Canonical), [KDE](https://kde.org)
- Alat: [Cubic](https://github.com/PJ-Singh-001/Cubic)
- Wallpaper: `[SUMBER WALLPAPER]`
- Widget tambahan: `[NAMA DAN TAUTAN WIDGET, JIKA ADA]`

## Lisensi

Berkas skrip dan konfigurasi pada repositori ini dirilis di bawah lisensi `[PILIH LISENSI, MISALNYA MIT]`. Komponen Kubuntu, Ubuntu, dan KDE tetap mengikuti lisensi masing-masing.
