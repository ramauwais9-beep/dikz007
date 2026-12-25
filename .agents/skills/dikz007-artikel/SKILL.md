---
name: dikz007-artikel
description: Menambah atau memperbarui artikel berita dikz007 mengikuti pola situs, termasuk kartu beranda, SEO, share-preview, sitemap, dan RSS.
triggers:
  - artikel
  - dikz007
  - berita
---

# Artikel dikz007

1. Buat halaman artikel sendiri dari pola artikel yang sudah ada (judul, foto dengan keterangan dan kredit, isi, sumber, kotak bagikan, tautan Baca juga, kembali ke beranda). Pakai visual khas yang relevan; sebelum terbit cek thumbnail artikel terbaru di beranda agar tidak mengulang gambar generik antarartikel terkait. Utamakan wajah/potret tokoh utama bila relevan dan lisensinya aman, atau lokasi spesifik/dokumen/benda/adegan peristiwa/peta/visual data yang terkait cerita. Verifikasi hak pakai dan tulis kredit akurat. Aturan candrika (2026-12-25): suasana gambar mengikuti berita — berita sedih gambarnya sedih, berita panas/konflik gambarnya sangar/ekspresif, berita bahagia gambarnya bahagia; subjek bebas orang/benda/hewan/apa pun asal cocok dan lisensi aman.
2. Tambahkan kartu di paling atas beranda: thumbnail, judul, ringkasan, kategori Inggris, "Diperbarui: <tanggal, waktu WIB>".
3. SEO per artikel: meta description unik, canonical extensionless, NewsArticle JSON-LD, og:image tepat 1200x630 di bawah ~300 KB, og:url extensionless.
4. Perbarui sitemap.xml (URL extensionless + lastmod), feed.xml (artikel terbaru dulu), dan daftar artikel di rss.html (artikel terbaru dulu, link extensionless).
5. Verifikasi: semua link internal extensionless, XML valid, tidak ada isi artikel lama yang berubah.
6. Laporkan file yang dibuat/diubah dan cara verifikasinya, sertakan isi lengkap file yang dibuat/diubah di laporan akhir. Jangan merge tanpa persetujuan pemilik.
