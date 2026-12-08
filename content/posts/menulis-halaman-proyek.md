---
title: "Menulis Halaman Proyek untuk Portfolio"
date: 2026-12-03
draft: false
description: "Susun halaman proyek yang menjelaskan masalah, kontribusi, keputusan teknis, dan hasil pekerjaan Anda."
tags: [portfolio, projects, panduan]
---

Halaman proyek bukan sekadar daftar teknologi. Halaman yang berguna menjelaskan
masalah yang dikerjakan, peran Anda, keputusan yang diambil, dan hasilnya.
NancyTerm menyediakan section `projects` untuk mengumpulkan cerita tersebut.

## Buat halaman proyek

Jalankan dari direktori situs Hugo di komputer Anda:

```bash
hugo new content projects/website-pribadi.md
```

Lengkapi front matter dengan judul, tanggal, deskripsi, dan tag:

```yaml
---
title: "Website Pribadi dengan Hugo"
date: 2026-12-01
draft: true
description: "Website untuk mempublikasikan catatan teknis dan proyek pribadi."
tags: [hugo, css, javascript]
---
```

## Struktur cerita yang disarankan

### 1. Ringkasan

Jelaskan proyek dalam dua atau tiga kalimat: apa yang dibuat, untuk siapa, dan
masalah apa yang ingin diselesaikan.

### 2. Peran dan kontribusi

Tuliskan bagian yang benar-benar Anda kerjakan. Jika proyek dikerjakan bersama
tim, bedakan kontribusi pribadi dengan hasil tim.

### 3. Keputusan teknis

Jelaskan alasan pemilihan teknologi beserta komprominya. Contohnya, website
statis memudahkan hosting dan mengurangi kebutuhan backend, tetapi fitur seperti
komentar memerlukan layanan atau implementasi tambahan.

### 4. Hasil dan pembelajaran

Tampilkan hasil yang dapat diperiksa melalui demo, screenshot, atau repository.
Jika menyebut angka performa, jelaskan cara pengukurannya. Tidak perlu membuat
metrik hanya untuk membuat proyek terlihat lebih besar.

## Template isi proyek

```markdown
Website pribadi untuk mengumpulkan catatan teknis dan proyek dalam satu tempat.

## Masalah
Tulisan dan dokumentasi proyek sebelumnya tersebar di beberapa platform.

## Kontribusi
- Menata struktur konten dan navigasi.
- Menyesuaikan tampilan theme.
- Mengatur deployment website statis.

## Keputusan teknis
Menggunakan Hugo agar konten dapat ditulis sebagai Markdown dan dibangun
menjadi file statis.

## Hasil
Satu website dengan blog, daftar proyek, dan halaman profil.

## Pembelajaran
Tuliskan hal yang berhasil, kendala yang ditemui, dan perbaikan berikutnya.
```

Tambahkan tautan demo dan repository yang benar-benar tersedia. Bila proyek
bersifat privat, jelaskan konteks dan kontribusi yang memang boleh dibagikan.

## Preview dan jelajahi

Gunakan `hugo server -D` untuk melihat draft. Setelah halaman tersedia, pengunjung
dapat menemukannya melalui menu Projects atau terminal website:

```text
ls projects
cd ~/projects
```

Saat sudah siap, ubah `draft` menjadi `false` dan publikasikan perubahan situs.

Lihat [halaman proyek NancyTerm](/projects/nancyterm/) sebagai contoh nyata,
lalu sesuaikan kedalaman ceritanya dengan proyek Anda sendiri.
