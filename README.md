# Muse Workspace iOS (Unsigned IPA)

Versi iOS dari konsep [ncholis/muse-workspace](https://github.com/ncholis/muse-workspace):
kelola beberapa akun Muse, tiap akun sesi login terpisah (iOS 17+).

## Fitur
- Daftar akun, tambah/hapus akun
- Tiap akun membuka muse.ai dengan cookie/sesi sendiri
- Dark mode mengikuti sistem

## Cara dapat file .ipa (unsigned)
File .ipa hanya bisa dibuild di macOS/Xcode. Repo ini sudah dilengkapi
GitHub Actions yang build otomatis:

1. Buat repo baru di GitHub, upload isi folder ini.
2. Buka tab **Actions** → **Build Unsigned IPA** → **Run workflow**.
3. Setelah selesai, download artifact **MuseWorkspace-unsigned-ipa**
   berisi `MuseWorkspace-unsigned.ipa`.

## Cara install ke iPhone
IPA unsigned harus ditandatangani pakai Apple ID sendiri:

- **Sideloadly** (Windows/Mac): colok iPhone, drag .ipa, login Apple ID, Start.
- **AltStore / SideStore**: install dari iPhone setelah setup awal.

Apple ID gratis: aplikasi berlaku 7 hari, lalu perlu refresh/reinstall.
