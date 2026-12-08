---
title: "Menulis Artikel Pertama dengan NancyTerm"
date: 2026-12-01
draft: false
description: "Panduan membuat artikel Hugo: struktur konten, front matter, preview draft, dan publikasi dengan NancyTerm."
tags: [hugo, panduan, menulis]
---

NancyTerm memberi website Anda antarmuka terminal, tetapi cara menulisnya tetap
sederhana: buat file Markdown, isi metadata, lalu tulis artikel. Tidak perlu
menulis HTML atau JavaScript untuk menerbitkan sebuah post.

Panduan ini menggunakan struktur situs yang sudah memasang NancyTerm. Jika belum,
ikuti [panduan instalasi](/install/) terlebih dahulu.

## 1. Buat artikel baru

Jalankan perintah berikut di direktori situs Hugo Anda, melalui terminal komputer:

```bash
hugo new content posts/catatan-pertama.md
```

Hugo akan membuat file di `content/posts/` menggunakan archetype yang tersedia.
Buka file tersebut dengan editor pilihan Anda.

> Terminal di website digunakan untuk menjelajahi konten. Perintah `hugo` dan
> `git` dalam panduan ini dijalankan di komputer Anda, bukan pada prompt demo.

## 2. Kenali front matter

Bagian paling atas file berisi metadata yang disebut *front matter*. Hugo
mendukung YAML, TOML, dan JSON. Contoh berikut menggunakan YAML:

```yaml
---
title: "Catatan Pertama Saya"
date: 2026-12-01T09:00:00+07:00
draft: true
description: "Catatan singkat tentang membangun website pribadi dengan Hugo."
tags: [hugo, personal, catatan]
---
```

| Field | Kegunaan |
| --- | --- |
| `title` | Judul yang tampil di halaman dan hasil pencarian |
| `date` | Tanggal artikel, juga digunakan dalam daftar konten |
| `draft` | Menandai artikel yang masih dalam pengerjaan |
| `description` | Deskripsi singkat untuk metadata halaman |
| `tags` | Topik artikel yang ikut dicari oleh command `find` |

Gunakan tanggal publikasi yang sesuai. Artikel bertanggal masa depan biasanya
tidak disertakan pada build produksi sampai waktunya tiba.

## 3. Tulis isi dengan Markdown

Mulai isi artikel setelah penutup front matter:

```markdown
Hari ini saya mulai membangun website pribadi menggunakan **Hugo**.

## Apa yang saya pelajari?

- Konten ditulis sebagai file Markdown.
- Theme mengatur tampilan halaman.
- Hasil build berupa file statis yang mudah dihosting.

## Langkah berikutnya

Saya ingin menambahkan halaman proyek dan memperbarui profil.
```

NancyTerm sudah menampilkan `title` sebagai judul utama halaman. Mulai bagian
artikel dengan heading `##` agar judul utama tidak muncul dua kali.

Untuk contoh tabel, kutipan, gambar, dan kode, buka
[Panduan Markdown untuk Artikel Teknis](/posts/panduan-markdown/).

## 4. Preview sebelum publikasi

```bash
hugo server -D
```

Buka alamat lokal yang ditampilkan Hugo, biasanya `http://localhost:1313/`.
Flag `-D` menyertakan draft sehingga tulisan yang belum selesai dapat diperiksa.
Jika Anda ingin melihat artikel bertanggal masa depan, gunakan `hugo server -D -F`.

Periksa judul, tautan, code block, dan tampilan pada layar kecil. Gunakan tombol
**Read mode** untuk mengevaluasi kenyamanan membaca artikel panjang.

## 5. Publikasikan

Saat artikel siap, ubah front matter:

```yaml
draft: false
```

Lalu jalankan build produksi:

```bash
hugo --minify
```

Hasilnya berada di direktori `public/`. Jika situs terhubung ke Cloudflare Pages
melalui Git, commit perubahan konten dan push ke branch produksi untuk memicu
deployment sesuai konfigurasi project Anda.

## Menata konten sejak awal

Struktur sederhana sudah cukup untuk blog dan portfolio:

```text
content/
├── about.md
├── contact.md
├── posts/
│   ├── catatan-pertama.md
│   └── panduan-markdown.md
└── projects/
    └── proyek-pertama.md
```

Gunakan nama file yang deskriptif dan stabil karena nama tersebut biasanya
menjadi bagian URL. Untuk tulisan baru, pilih judul yang jelas, deskripsi singkat,
dan beberapa tag yang benar-benar mewakili isinya.

Selanjutnya, pelajari [cara menulis halaman proyek](/posts/menulis-halaman-proyek/)
untuk melengkapi portfolio Anda.
