---
title: "Mengenal Terminal Interaktif NancyTerm"
date: 2026-12-04
draft: false
tags: [terminal, panduan, demo]
description: "Jelajahi demo NancyTerm menggunakan command, autocomplete, pencarian, dan reading mode."
---

Selamat datang di NancyTerm. Website ini adalah demo theme Hugo dengan antarmuka
terminal: Anda bisa mengetik command, memilih hasil autocomplete, atau memakai
menu dan tombol seperti website biasa.

Tidak perlu memahami Linux untuk mencobanya. Mulai dengan `help`, lalu klik
salah satu contoh untuk mengisi prompt. Tekan Enter saat siap menjalankannya.

## Menjelajahi konten

Command berikut dijalankan pada prompt website, satu per satu:

```text
ls /
cd ~/posts
ls ./
cd ../
cat "Install NancyTerm"
find markdown
```

`ls` menampilkan isi direktori, `cd` membuka section atau halaman, dan `cat`
membuka konten berdasarkan path atau judul. Gunakan kutip jika judul mengandung
spasi. Jika sebuah nama cocok dengan beberapa halaman, pilih dari hasil yang
ditampilkan.

### Memahami path

| Path | Arti |
| --- | --- |
| `/` atau `~/` | Root website |
| `./` | Lokasi saat ini |
| `../` | Direktori induk |
| `~/posts` | Section artikel dari root |

Prompt mengikuti lokasi halaman. Jika sedang membaca artikel, gunakan `ls ../`
untuk melihat isi section induknya.

## Autocomplete dan riwayat

Ketik awal command atau argumen, lalu tekan **Tab**. Jika ada beberapa kandidat,
dropdown akan menampilkan pilihan yang bisa diklik atau dipilih lewat keyboard.

| Shortcut | Fungsi |
| --- | --- |
| Tab / Shift+Tab | Melengkapi input atau berpindah kandidat |
| ↑ / ↓ | Menelusuri riwayat atau pilihan autocomplete yang terbuka |
| Enter | Menerima kandidat aktif; tekan lagi untuk menjalankan |
| Ctrl/Cmd + K | Memfokuskan dan memilih isi input |
| Escape | Menutup pilihan dan membersihkan input |

Riwayat menyimpan hingga 100 command dalam sesi browser. Perpindahan halaman
memuat HTML baru, sehingga output terminal sebelumnya tidak ikut dibawa.

## Mencari artikel

```text
find hugo
grep portfolio
```

`find` dan `grep` bekerja dengan cara yang sama: mencari kecocokan pada judul,
tag, URL, dan isi konten yang dipublikasikan. Klik judul hasil untuk membukanya.

## Fokus membaca

Pada halaman artikel, klik **Read mode** di title bar. Kontrol terminal disembunyikan
dan tipografi isi berubah menjadi tampilan baca yang lebih nyaman. Klik
**Back to console** untuk kembali menjelajah.

Coba fitur tersebut pada [panduan Markdown](/posts/panduan-markdown/) yang memuat
tabel, kutipan, dan code block.

## Command kecil lainnya

- `home`: kembali ke homepage.
- `back`: kembali melalui riwayat browser.
- `clear`: membersihkan output terminal.
- `history`: melihat riwayat command sesi ini.
- `echo "Halo!"`: menampilkan teks secara lokal.

> NancyTerm adalah antarmuka website, bukan shell sistem. Command tidak
> menjalankan program di komputer atau server, dan `echo` tidak mengirim pesan.

## Jadikan website Anda sendiri

Mulai dari [panduan instalasi](/install/), lanjutkan dengan
[menulis artikel pertama](/posts/first-post/), atau jelajahi
[source code NancyTerm](https://github.com/Yamastio/hugo-theme-nancyterm).
