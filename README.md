# Vibecoding x Basis Data — Sistem Perpustakaan 

Repositori ini berisi artefak perancangan, pembangunan, audit mandiri, dan optimasi skema database relasional **Sistem Perpustakaan** menggunakan pendekatan *Vibecoding* (orkestrasi agen AI langsung ke server MySQL/MariaDB melalui Model Context Protocol).

Proyek ini disusun untuk memenuhi tugas dan uji profisiensi **Sistem Basis Data** — Program Studi Teknologi Informasi, Universitas Bina Sarana Informatika (UBSI).

---

## Anggota Kelompok

| Nama Lengkap | NIM |
| :--- | :---: |
| **Firman Surya Saputra** | `17250370` | 
| **Andre Maulana** | `17250477` | 
| **Pahri Pratama Putra** | `17250139` | 
| **Feren Olivia** | `17250188` |

---

## Teknologi & Arsitektur

* **DBMS:** MySQL / MariaDB (`InnoDB`, charset `utf8mb4`)
* **AI Coding Agent:** OpenCode CLI (`v1.19.6`)
* **LLM:** DeepSeek V4.1 Flash
* **Database Bridge:** Model Context Protocol (`@benborla29/mcp-server-mysql`)

---

## Studi Kasus & Struktur Database

Sistem dirancang untuk menangani transaksi sirkulasi buku perpustakaan dengan tiga kebutuhan utama:
1. **Peminjaman Multi-Buku:** Satu transaksi peminjaman dapat memuat lebih dari satu judul buku sekaligus.
2. **Pengembalian Bertahap:** Anggota dapat mengembalikan sebagian buku lebih awal pada tanggal yang berbeda sebelum seluruh transaksi selesai.
3. **Denda Keterlambatan:** Pencatatan selisih hari terlambat dan nominal denda per item pengembalian (`DECIMAL(12,2)`).

### Daftar Tabel

Seluruh tabel dibangun secara berurutan dari tabel induk ke tabel anak dengan 7 *Foreign Key* eksplisit:

| No | Nama Tabel | Jenis | Keterangan | Jumlah Data |
| :---: | :--- | :--- | :--- | :---: |
| 1 | `kategori` | Master (Induk) | Klasifikasi/genre buku | 10 baris |
| 2 | `petugas` | Master (Induk) | Data staf pengelola perpustakaan | 10 baris |
| 3 | `anggota` | Master (Induk) | Data anggota terdaftar | 10 baris |
| 4 | `buku` | Master (Anak) | Katalog buku, harga, dan stok (`FK: id_kategori`) | 12 baris |
| 5 | `peminjaman` | Transaksi | Header peminjaman (`FK: id_anggota, id_petugas`) | 10 baris |
| 6 | `detail_peminjaman` | Penghubung (M:N) | Detail item pinjaman antara `peminjaman` dan `buku` | 18 baris |
| 7 | `pengembalian` | Transaksi | Catatan retur bertahap & denda (`FK: id_detail, id_petugas`) | 14 baris |

---

## Ringkasan Alur Pengerjaan (3 Tahap Prompt)

1. **Pembangunan Skema (`prompt/01-skema.txt`):**
   Membangun 7 tabel `InnoDB` beserta relasi *many-to-many* melalui `detail_peminjaman` dan mengisi minimal 10 baris data contoh yang saling terhubung pada setiap tabel.
2. **Audit Mandiri Skema (`prompt/02-periksa.txt`):**
   Memetakan perilaku penghapusan (`ON DELETE RESTRICT` pada tabel master dan `ON DELETE CASCADE` pada rantai transaksi) serta mengidentifikasi tiga kelemahan desain AI:
   * Kolom kuantitas (`jumlah`, `stok`) bertipe `INT` tanpa batasan `CHECK`.
   * Kolom `stok` pada tabel `buku` belum berkurang untuk salinan yang masih dipinjam.
   * Tarif denda (`Rp1.000/hari`) belum memiliki kolom acuan baku maupun status pelunasan.
3. **Query Analitik & Perbaikan (`prompt/03-lanjutan.txt`):**
   * **Query Analitik:** Menggabungkan 4 tabel (`anggota`, `peminjaman`, `detail_peminjaman`, `pengembalian`) menggunakan `JOIN`, `GROUP BY`, dan `HAVING SUM(dp.jumlah) > 1` untuk mengidentifikasi anggota paling aktif meminjam (hasil tertinggi: **Andi Saputra** dengan 5 buku dari 2 transaksi).
   * **Perubahan Struktur (DDL):** Menambahkan `CONSTRAINT chk_detail_jumlah_positif CHECK (jumlah > 0)` pada tabel `detail_peminjaman`.
   * **Perbaikan Data (DML):** Menjalankan `UPDATE buku SET stok = 7 WHERE id_buku = 8 AND stok = 10` agar stok *One Piece Vol. 1* sesuai dengan sisa salinan setelah dikurangi 3 buku yang masih dipinjam.

---

## Struktur Direktori

```text
├── catatan.md                      # Ringkasan 5 poin temuan audit dan perbaikan
├── opencode.json                   # Konfigurasi koneksi MCP ke server MySQL lokal
├── sql/
│   └── dump.sql                    # Hasil ekspor lengkap struktur dan data project_17250370
├── prompt/
│   ├── 01-skema.txt                # Prompt pembuatan skema & data awal
│   ├── 02-periksa.txt              # Prompt audit struktur & integritas relasi
│   └── 03-lanjutan.txt             # Prompt query analitik, ALTER TABLE, dan UPDATE
└── bukti/
    ├── designer-phpmyadmin.png     # Tangkapan layar relasi tabel di phpMyAdmin Designer
    └── hasil-prompt-3-analitik.png # Gambar tabel hasil query JOIN + GROUP BY + HAVING
    └── hasil-prompt3-perbaikan.png # Gambar hasil ALTER TABLE CHECK & UPDATE stok
