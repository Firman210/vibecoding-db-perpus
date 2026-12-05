-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 04, 2026 at 03:04 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project_17250370`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` int NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `alamat` varchar(150) NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `tanggal_daftar` date NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `nama_anggota`, `alamat`, `no_telp`, `tanggal_daftar`, `status`) VALUES
(1, 'Andi Saputra', 'Jl. Merdeka No. 1', '082100000001', '2023-01-10', 'aktif'),
(2, 'Bella Putri', 'Jl. Sudirman No. 2', '082100000002', '2023-02-14', 'aktif'),
(3, 'Candra Nugroho', 'Jl. Diponegoro No. 3', '082100000003', '2023-03-21', 'aktif'),
(4, 'Dina Maharani', 'Jl. Gajah Mada No. 4', '082100000004', '2023-04-05', 'aktif'),
(5, 'Eko Prasetyo', 'Jl. Hayam Wuruk No. 5', '082100000005', '2023-05-17', 'aktif'),
(6, 'Fitri Handayani', 'Jl. Pahlawan No. 6', '082100000006', '2023-06-23', 'aktif'),
(7, 'Galih Ramadhan', 'Jl. Kartini No. 7', '082100000007', '2023-07-30', 'aktif'),
(8, 'Hana Salsabila', 'Jl. Ahmad Yani No. 8', '082100000008', '2023-08-12', 'aktif'),
(9, 'Irfan Maulana', 'Jl. Imam Bonjol No. 9', '082100000009', '2023-09-09', 'aktif'),
(10, 'Julia Rahman', 'Jl. Cut Nyak Dien No. 10', '082100000010', '2023-10-25', 'nonaktif');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int NOT NULL,
  `id_kategori` int NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL,
  `tahun_terbit` year NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `id_kategori`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `harga`, `stok`) VALUES
(1, 1, 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', '2005', 85000.00, 5),
(2, 1, 'Bumi Manusia', 'Pramoedya Ananta Toer', 'Hasta Mitra', '1980', 95000.00, 4),
(3, 2, 'Sapiens', 'Yuval Noah Harari', 'Kepustakaan Populer Gramedia', '2017', 150000.00, 3),
(4, 3, 'Fisika untuk Sains dan Teknik', 'Raymond A. Serway', 'Erlangga', '2010', 210000.00, 2),
(5, 4, 'Pemrograman Python Modern', 'Andi Rahman', 'Informatika', '2021', 125000.00, 6),
(6, 5, 'Sejarah Indonesia Modern', 'Merle Ricklefs', 'Serambi', '2008', 140000.00, 3),
(7, 6, 'Si Kancil dan Kawan-Kawan', 'Tim Cerita Anak', 'Erlangga', '2015', 45000.00, 8),
(8, 7, 'One Piece Vol. 1', 'Eiichiro Oda', 'Elex Media Komputindo', '2002', 35000.00, 7),
(9, 8, 'Fikih Praktis', 'Ibnu Mas\'ud', 'Pustaka Ahlus Sunnah', '2012', 75000.00, 4),
(10, 9, 'Seni Lukis Nusantara', 'Soedarso Sp', 'ISI Press', '2019', 180000.00, 2),
(11, 10, 'Metodologi Penelitian Pendidikan', 'Sugiyono', 'Alfabeta', '2019', 98000.00, 5),
(12, 2, 'Atomic Habits', 'James Clear', 'Gramedia', '2019', 115000.00, 7);

-- --------------------------------------------------------

--
-- Table structure for table `detail_peminjaman`
--

CREATE TABLE `detail_peminjaman` (
  `id_detail` int NOT NULL,
  `id_peminjaman` int NOT NULL,
  `id_buku` int NOT NULL,
  `jumlah` int NOT NULL,
  `status_kembali` enum('belum','sebagian','selesai') NOT NULL DEFAULT 'belum'
) ;

--
-- Dumping data for table `detail_peminjaman`
--

INSERT INTO `detail_peminjaman` (`id_detail`, `id_peminjaman`, `id_buku`, `jumlah`, `status_kembali`) VALUES
(1, 1, 1, 1, 'selesai'),
(2, 1, 2, 1, 'selesai'),
(3, 2, 3, 1, 'selesai'),
(4, 3, 4, 1, 'selesai'),
(5, 3, 11, 1, 'selesai'),
(6, 4, 5, 2, 'selesai'),
(7, 4, 12, 1, 'selesai'),
(8, 5, 6, 1, 'belum'),
(9, 5, 8, 3, 'belum'),
(10, 6, 7, 2, 'selesai'),
(11, 7, 9, 2, 'sebagian'),
(12, 7, 10, 1, 'belum'),
(13, 8, 1, 1, 'selesai'),
(14, 9, 5, 1, 'belum'),
(15, 9, 12, 1, 'belum'),
(16, 10, 2, 1, 'selesai'),
(17, 10, 3, 1, 'selesai'),
(18, 10, 11, 1, 'selesai');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `status`) VALUES
(1, 'Fiksi', 'aktif'),
(2, 'Non-Fiksi', 'aktif'),
(3, 'Sains', 'aktif'),
(4, 'Teknologi', 'aktif'),
(5, 'Sejarah', 'aktif'),
(6, 'Anak', 'aktif'),
(7, 'Komik', 'aktif'),
(8, 'Agama', 'aktif'),
(9, 'Seni', 'aktif'),
(10, 'Pendidikan', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_peminjaman` int NOT NULL,
  `id_anggota` int NOT NULL,
  `id_petugas` int NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_jatuh_tempo` date NOT NULL,
  `status` enum('dipinjam','sebagian_kembali','selesai') NOT NULL DEFAULT 'dipinjam'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id_peminjaman`, `id_anggota`, `id_petugas`, `tanggal_pinjam`, `tanggal_jatuh_tempo`, `status`) VALUES
(1, 1, 2, '2024-01-05', '2024-01-12', 'selesai'),
(2, 2, 3, '2024-01-10', '2024-01-17', 'selesai'),
(3, 3, 2, '2024-02-01', '2024-02-08', 'selesai'),
(4, 4, 5, '2024-02-15', '2024-02-22', 'selesai'),
(5, 5, 3, '2024-03-01', '2024-03-08', 'dipinjam'),
(6, 6, 7, '2024-03-05', '2024-03-12', 'selesai'),
(7, 7, 2, '2024-03-10', '2024-03-17', 'sebagian_kembali'),
(8, 8, 5, '2024-04-01', '2024-04-08', 'selesai'),
(9, 9, 3, '2024-04-10', '2024-04-17', 'dipinjam'),
(10, 1, 7, '2024-05-01', '2024-05-08', 'selesai');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id_pengembalian` int NOT NULL,
  `id_detail` int NOT NULL,
  `id_petugas` int NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `jumlah_kembali` int NOT NULL,
  `hari_terlambat` int NOT NULL DEFAULT '0',
  `denda` decimal(12,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id_pengembalian`, `id_detail`, `id_petugas`, `tanggal_kembali`, `jumlah_kembali`, `hari_terlambat`, `denda`) VALUES
(1, 1, 2, '2024-01-10', 1, 0, 0.00),
(2, 2, 2, '2024-01-15', 1, 3, 3000.00),
(3, 3, 3, '2024-01-16', 1, 0, 0.00),
(4, 4, 2, '2024-02-10', 1, 2, 2000.00),
(5, 5, 2, '2024-02-10', 1, 2, 2000.00),
(6, 6, 5, '2024-02-20', 1, 0, 0.00),
(7, 6, 5, '2024-02-25', 1, 3, 3000.00),
(8, 7, 5, '2024-02-21', 1, 0, 0.00),
(9, 10, 7, '2024-03-11', 2, 0, 0.00),
(10, 11, 2, '2024-03-20', 1, 3, 3000.00),
(11, 13, 5, '2024-04-07', 1, 0, 0.00),
(12, 16, 7, '2024-05-06', 1, 0, 0.00),
(13, 17, 7, '2024-05-06', 1, 0, 0.00),
(14, 18, 7, '2024-05-10', 1, 2, 2000.00);

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `id_petugas` int NOT NULL,
  `nama_petugas` varchar(100) NOT NULL,
  `jabatan` varchar(50) NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `petugas`
--

INSERT INTO `petugas` (`id_petugas`, `nama_petugas`, `jabatan`, `no_telp`, `status`) VALUES
(1, 'Budi Santoso', 'Kepala Perpustakaan', '081234560001', 'aktif'),
(2, 'Siti Aminah', 'Pustakawan', '081234560002', 'aktif'),
(3, 'Ahmad Fauzi', 'Pustakawan', '081234560003', 'aktif'),
(4, 'Dewi Lestari', 'Administrasi', '081234560004', 'aktif'),
(5, 'Rudi Hartono', 'Pustakawan', '081234560005', 'aktif'),
(6, 'Rina Marlina', 'Administrasi', '081234560006', 'aktif'),
(7, 'Joko Prasetyo', 'Pustakawan', '081234560007', 'aktif'),
(8, 'Maya Sari', 'Administrasi', '081234560008', 'aktif'),
(9, 'Bambang Wijaya', 'Pustakawan', '081234560009', 'aktif'),
(10, 'Lina Kusuma', 'Administrasi', '081234560010', 'nonaktif');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`),
  ADD KEY `fk_buku_kategori` (`id_kategori`);

--
-- Indexes for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_peminjaman` (`id_peminjaman`),
  ADD KEY `fk_detail_buku` (`id_buku`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`),
  ADD KEY `fk_peminjaman_anggota` (`id_anggota`),
  ADD KEY `fk_peminjaman_petugas` (`id_petugas`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id_pengembalian`),
  ADD KEY `fk_pengembalian_detail` (`id_detail`),
  ADD KEY `fk_pengembalian_petugas` (`id_petugas`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`id_petugas`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id_anggota` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_peminjaman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id_pengembalian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `petugas`
--
ALTER TABLE `petugas`
  MODIFY `id_petugas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `fk_buku_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD CONSTRAINT `fk_detail_buku` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_peminjaman` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `fk_peminjaman_anggota` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_peminjaman_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `petugas` (`id_petugas`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `fk_pengembalian_detail` FOREIGN KEY (`id_detail`) REFERENCES `detail_peminjaman` (`id_detail`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pengembalian_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `petugas` (`id_petugas`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
