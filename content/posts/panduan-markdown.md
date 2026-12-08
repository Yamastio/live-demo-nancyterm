---
title: "Panduan Markdown untuk Artikel Teknis"
date: 2026-12-02
draft: false
description: "Contoh heading, daftar, kutipan, tabel, gambar, dan syntax highlighting untuk artikel teknis di NancyTerm."
tags: [markdown, panduan, code]
---

Artikel teknis yang baik membantu pembaca menemukan ide utama, memahami contoh,
dan mencoba langkahnya sendiri. Markdown menyediakan format dasar yang cukup
untuk melakukan semuanya tanpa menghabiskan waktu mengatur tampilan.

Halaman ini juga menjadi contoh rendering Markdown di NancyTerm. Coba beralih
ke **Read mode** untuk melihat perbedaan pengalaman membacanya.

## Heading dan penekanan

Gunakan `##` untuk bagian utama dan `###` untuk subbagian. Hindari melompati
tingkat heading hanya demi mendapatkan ukuran teks tertentu.

```markdown
## Menyiapkan lingkungan
### Memasang Hugo

Gunakan **teks tebal** untuk informasi penting, *italic* untuk penekanan,
dan `inline code` untuk nama file atau command.
```

Hasil penekanan: **informasi penting**, *istilah yang ditekankan*, dan `hugo.toml`.

## Daftar langkah dan checklist

Daftar bernomor cocok untuk instruksi yang harus dilakukan secara berurutan:

1. Pasang Hugo.
2. Tambahkan NancyTerm ke situs.
3. Buat artikel pertama.
4. Preview dan publikasikan.

Checklist dapat dipakai untuk mencatat progres dalam artikel:

- [x] Menentukan topik tulisan.
- [x] Menambahkan contoh kode.
- [ ] Memeriksa kembali semua tautan.

```markdown
- [x] Menentukan topik tulisan.
- [ ] Memeriksa kembali semua tautan.
```

Checklist ini merupakan bagian konten statis, bukan daftar tugas yang menyimpan
perubahan dari pengunjung.

## Kutipan dan catatan

> Berikan konteks sebelum contoh kode. Pembaca sebaiknya tahu apa yang akan
> dijalankan dan hasil apa yang diharapkan.

Kutipan di atas ditulis dengan awalan `>`:

```markdown
> Berikan konteks sebelum contoh kode.
```

## Tabel ringkas

| Format | Cocok untuk | Contoh |
| --- | --- | --- |
| Inline code | Nama file dan command pendek | `hugo.toml` |
| Code block | Potongan kode beberapa baris | Fungsi JavaScript |
| Daftar | Langkah atau kumpulan poin | Prosedur instalasi |
| Tabel | Perbandingan singkat | Pilihan konfigurasi |

Jaga isi tabel tetap pendek agar nyaman dibaca pada layar kecil. Penjelasan
panjang lebih cocok menjadi paragraf atau daftar.

## Code block dengan syntax highlighting

Tuliskan nama bahasa setelah tiga backtick pembuka. Contohnya, sebuah blok
berlabel `javascript` akan dirender seperti ini:

```javascript
function greet(name) {
    return `Halo, ${name}! Selamat datang di NancyTerm.`;
}

console.log(greet("pembaca"));
```

Contoh Python:

```python
def reading_minutes(word_count, words_per_minute=200):
    return max(1, (word_count + words_per_minute - 1) // words_per_minute)

print(reading_minutes(850))  # 5
```

Contoh konfigurasi TOML:

```toml
[markup.highlight]
  noClasses = false

[params]
  terminalTitle = "terminal@website"
  prompt = "visitor@website:~$"
```

NancyTerm menyediakan label bahasa dan tombol **Copy** pada code block yang
didukung. Penyalinan menggunakan clipboard browser dan biasanya membutuhkan
HTTPS atau localhost.

## Menambahkan tautan

```markdown
[Panduan instalasi](/install/)
[Dokumentasi Hugo](https://gohugo.io/documentation/)
```

Hasilnya: [Panduan instalasi](/install/) dan
[Dokumentasi Hugo](https://gohugo.io/documentation/).

Gunakan teks tautan yang menjelaskan tujuannya. Untuk situs yang dipasang di
subdirectory, sesuaikan path internal atau gunakan shortcode `relref` Hugo
untuk merujuk konten agar tautan mengikuti URL yang dihasilkan situs.

## Menambahkan gambar

Simpan gambar, misalnya di `static/images/diagram.png`, lalu tulis:

```markdown
![Diagram alur build dari Markdown menjadi HTML](/images/diagram.png)
```

Path tersebut adalah contoh; tambahkan file gambar Anda sendiri sebelum memakainya.
Isi teks alternatif dengan deskripsi gambar, bukan hanya kata “gambar”.

Untuk artikel dengan banyak ilustrasi, gunakan *page bundle* agar Markdown dan
gambar berada dalam satu direktori:

```text
content/posts/panduan-build/
├── index.md
└── diagram.png
```

Di dalam `index.md`, referensikan gambar dengan `![Diagram alur build](diagram.png)`.

## Sebelum diterbitkan

- Pastikan contoh kode dapat dipahami tanpa konteks tersembunyi.
- Jelaskan di mana command harus dijalankan.
- Periksa tautan internal dan eksternal.
- Preview artikel pada layar kecil serta reading mode.

Untuk alur membuat dan memublikasikan file artikelnya, lihat
[Menulis Artikel Pertama dengan NancyTerm](/posts/first-post/).
