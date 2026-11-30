-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql109.infinityfree.com
-- Generation Time: Nov 10, 2026 at 02:06 AM
-- Server version: 11.4.13-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43397599_apkperpus`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id` int(11) NOT NULL,
  `no_anggota` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `status` enum('Siswa','Guru','Mahasiswa','Dosen','Umum','ABRI') NOT NULL DEFAULT 'Umum',
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `fakultas_jurusan` varchar(100) DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `sanksi_sampai` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id`, `no_anggota`, `nama`, `alamat`, `telepon`, `status`, `jenis_kelamin`, `fakultas_jurusan`, `aktif`, `sanksi_sampai`, `created_at`) VALUES
(1, '01', 'Budi Santoso', 'Palembang', '081234567890', 'Siswa', NULL, NULL, 1, '2026-10-27', '2026-10-19 13:48:03'),
(2, '06', 'Siti Aminah', 'Palembang', '082345678901', 'Guru', NULL, NULL, 1, '2026-11-16', '2026-10-19 13:48:03'),
(3, '07', 'Ulfa Hidayat', 'TANJUNG BULAN', '081233465532', 'Mahasiswa', NULL, NULL, 1, NULL, '2026-10-20 02:32:57'),
(4, '05', 'ROBIN SETIAWAN', 'SUKARAJA', '08123345543', 'Umum', NULL, NULL, 1, '2026-11-16', '2026-10-20 02:37:00'),
(5, '09', 'ZAINAL ARIFIN', 'GIRI MULYA', '081233465532', 'Dosen', NULL, NULL, 1, NULL, '2026-10-21 07:08:41'),
(6, '03', 'LATIFATUL HANIFAH', 'MARTAPURA', '083524361233', 'Siswa', NULL, NULL, 1, NULL, '2026-10-21 07:09:38'),
(7, '04', 'M DZAKI ARAFI', 'TANJUNG SARI', '08567732112', 'Siswa', NULL, NULL, 1, NULL, '2026-10-21 07:10:11'),
(8, '02', 'GANI IMRAN MUSA', 'SUKA AGUNG', '08776543542', 'Siswa', NULL, NULL, 1, '2026-11-16', '2026-10-21 07:11:03'),
(9, '08', 'YOGA ISNANDAR', 'TANJUNG BULAN', '085644532133', 'Siswa', NULL, NULL, 1, NULL, '2026-10-21 07:11:51');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `kode` varchar(20) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `judul` varchar(200) NOT NULL,
  `pengarang` varchar(100) DEFAULT NULL,
  `entri_pengarang` varchar(50) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun` year(4) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `no_klasifikasi` varchar(20) DEFAULT NULL,
  `jumlah` int(11) DEFAULT 1,
  `lokasi` varchar(30) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `kode`, `isbn`, `judul`, `pengarang`, `entri_pengarang`, `penerbit`, `tahun`, `kategori`, `no_klasifikasi`, `jumlah`, `lokasi`, `deskripsi`) VALUES
(1, '03', '9789793062792', 'Bumi kian memanas', 'PPLH', 'PPLH', 'CV.Cintraunggul laksana', 2022, 'Ilmu Sosial', '363', 1, 'A01', 'Kisah sepuluh anak Belitung yang berjuang menempuh pendidikan di sekolah sederhana.'),
(2, '02', '9789799731234', 'Pesantren pesantren berpengaruh di Indonesia ', 'Olman Dahuri', 'Olman Dahuri', 'Erlangga ', 2015, 'Ilmu Sosial', '310', 2, 'A02', 'Roman sejarah tentang Minke di masa kolonial Hindia Belanda.'),
(3, '01', '9786026231000', 'Panduan lengkap pengembangan soft skill', 'Feri sulianta', 'Feri sulianta', 'CV ANDI OFFSET', 2016, 'Filsafat & Psikologi', '153', 2, 'A01', 'Panduan lengkap pengembangan soft skill untuk kehidupan sehari hari'),
(4, '04', '9786024812188', 'Dinamika masyarakat Indonesia ', 'Dr.Awan mutakin', 'Dr.Awan mutakin', 'PT Genesindo', 2022, 'Ilmu Sosial', '302', 2, 'A02', 'Sejarah singkat umat manusia dari zaman purba hingga modern.'),
(6, '05', '978602623155', 'Kupas Tuntas', 'Diaz priantara', 'Diaz priantara', 'PT Indeks Jakarta', 2010, 'Ilmu Sosial', '343', 4, 'A03', ''),
(7, '06', '9786026231011', 'Perfect your english', 'W.H. Ballin', 'W.H. Ballin', 'PHIELT', 2008, 'Bahasa', '428', 1, 'B02', ''),
(8, '07', '97897930627', 'Menjadi penerjemah profesional', 'Douglas Robinson', 'Douglas Robinson', 'Pustaka pelajar', 2005, 'Bahasa', '401', 1, 'B02', ''),
(9, '08', '', 'Mikro Komputer', 'M.Arthur Gillis', 'M.Arthur Gillis', 'Rineka Cipta', 2010, 'Karya Umum & Ilmu Komputer', '004', 1, 'B03', ''),
(10, '09', '', 'Cerdas berbahasa Indonesia ', 'Engkos kokasih', 'Engkos Kosasih', 'Erlangga', 2013, 'Bahasa', '425', 2, 'B02', ''),
(11, '10', '', 'Presentasi efektif', 'Terra', 'Terra', 'Andi Yogyakarta ', 2002, 'Karya Umum & Ilmu Komputer', '005', 1, 'B03', ''),
(12, '11', '', '365 kesalahan dalam sholat', 'As syam nur syafi\'i', 'As syam nur syafi\'i', 'Alita media', 2009, 'Agama', '297', 1, 'B01', '');

-- --------------------------------------------------------

--
-- Table structure for table `kunjungan`
--

CREATE TABLE `kunjungan` (
  `id` int(11) NOT NULL,
  `anggota_id` int(11) DEFAULT NULL,
  `nama_pengunjung` varchar(100) NOT NULL,
  `jenis_pengunjung` varchar(20) NOT NULL DEFAULT 'Umum',
  `asal_instansi` varchar(100) DEFAULT NULL,
  `tujuan` varchar(50) NOT NULL DEFAULT 'Membaca',
  `waktu_masuk` datetime NOT NULL,
  `waktu_keluar` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kunjungan`
--

INSERT INTO `kunjungan` (`id`, `anggota_id`, `nama_pengunjung`, `jenis_pengunjung`, `asal_instansi`, `tujuan`, `waktu_masuk`, `waktu_keluar`) VALUES
(1, NULL, 'SDIT MARYAM', 'Umum', 'SDIT MARYAM', 'Membaca', '2026-11-10 13:54:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` int(11) NOT NULL,
  `buku_id` int(11) NOT NULL,
  `anggota_id` int(11) NOT NULL,
  `tgl_pinjam` date NOT NULL,
  `tgl_jatuh_tempo` date NOT NULL,
  `tgl_kembali` date DEFAULT NULL,
  `sanksi_hari` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `buku_id`, `anggota_id`, `tgl_pinjam`, `tgl_jatuh_tempo`, `tgl_kembali`, `sanksi_hari`) VALUES
(1, 1, 1, '2026-10-05', '2026-10-12', '2026-10-20', 7),
(2, 3, 2, '2026-10-19', '2026-10-26', '2026-11-09', 7),
(3, 1, 2, '2026-10-20', '2026-10-23', '2026-10-22', 0),
(4, 3, 4, '2026-10-20', '2026-10-25', '2026-10-22', 0),
(5, 2, 8, '2026-10-22', '2026-10-29', '2026-11-09', 7),
(6, 1, 4, '2026-10-22', '2026-10-27', '2026-11-09', 7);

-- --------------------------------------------------------

--
-- Table structure for table `pengguna_admin`
--

CREATE TABLE `pengguna_admin` (
  `id` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `nama_pengguna` varchar(50) NOT NULL,
  `kata_sandi` varchar(255) NOT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengguna_admin`
--

INSERT INTO `pengguna_admin` (`id`, `nama_lengkap`, `nama_pengguna`, `kata_sandi`, `dibuat_pada`) VALUES
(1, 'Administrator Perpustakaan', 'admin', '$2y$12$E2bTAl3G9Mk41HsD46az/.DzxnI3Z2u4OnQwJzaCiJMIbuGWzDZq6', '2026-10-29 10:06:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_anggota` (`no_anggota`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`);

--
-- Indexes for table `kunjungan`
--
ALTER TABLE `kunjungan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_waktu_masuk` (`waktu_masuk`),
  ADD KEY `idx_anggota` (`anggota_id`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `buku_id` (`buku_id`),
  ADD KEY `anggota_id` (`anggota_id`);

--
-- Indexes for table `pengguna_admin`
--
ALTER TABLE `pengguna_admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_pengguna` (`nama_pengguna`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `kunjungan`
--
ALTER TABLE `kunjungan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pengguna_admin`
--
ALTER TABLE `pengguna_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kunjungan`
--
ALTER TABLE `kunjungan`
  ADD CONSTRAINT `fk_kunjungan_anggota` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`),
  ADD CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`anggota_id`) REFERENCES `anggota` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
