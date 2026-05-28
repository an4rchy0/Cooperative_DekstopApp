-- phpMyAdmin SQL Dump
-- version 4.9.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Jul 2021 pada 06.04
-- Versi server: 10.4.11-MariaDB
-- Versi PHP: 7.4.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `koperasi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `anggota`
--

CREATE TABLE `anggota` (
  `noanggota` varchar(20) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `tmplahir` varchar(30) DEFAULT NULL,
  `tgllahir` date DEFAULT NULL,
  `alamat` varchar(70) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `gender` enum('L','P') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `anggota`
--

INSERT INTO `anggota` (`noanggota`, `nama`, `tmplahir`, `tgllahir`, `alamat`, `telepon`, `gender`) VALUES
('A-00001', 'Aminah', 'Nganjuk', '2000-11-18', 'Jakarta Timur', '12356734', 'P'),
('A-00002', 'Burhan', 'Solo', '2007-11-25', 'Cipayung', '355464646', 'L'),
('A-00003', 'Sri Rejeki', 'Klaten', '2004-11-16', 'Ciracas', '42534346', 'P'),
('A-00004', 'Maimun', 'Sragen', '1915-11-10', 'Bambu Apus', '35624273434', 'L');

-- --------------------------------------------------------

--
-- Struktur dari tabel `angsuran`
--

CREATE TABLE `angsuran` (
  `nopinjaman` varchar(10) NOT NULL,
  `angsurke` int(2) NOT NULL,
  `tglangsur` date NOT NULL,
  `besarangsur` decimal(18,2) NOT NULL,
  `sisapinjaman` decimal(18,2) NOT NULL,
  `nokaryawan` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `karyawan`
--

CREATE TABLE `karyawan` (
  `nik` varchar(20) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `tmplahir` varchar(30) DEFAULT NULL,
  `tgllahir` date DEFAULT NULL,
  `alamat` varchar(70) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `gender` enum('L','P') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `karyawan`
--

INSERT INTO `karyawan` (`nik`, `nama`, `tmplahir`, `tgllahir`, `alamat`, `telepon`, `gender`) VALUES
('00001', 'Jajang', 'Bandung', '1997-01-03', 'Bale Endah', '123435356', 'L'),
('00002', 'Munarman S', 'Jakarta', '1977-10-29', 'Bale Kambang', '234543456', 'L'),
('00003', 'Aminah', 'Condet', '1978-01-12', 'Batu Hampar, Jakarta Timur', '2465462343', NULL),
('00004', 'Neneng Rosanti', '', NULL, '', '', 'P');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pinjaman`
--

CREATE TABLE `pinjaman` (
  `nopinjaman` varchar(10) NOT NULL,
  `noanggota` varchar(10) NOT NULL,
  `tglpinjaman` date NOT NULL DEFAULT current_timestamp(),
  `pokokpinjaman` decimal(18,2) NOT NULL,
  `bungapinjaman` decimal(16,0) NOT NULL,
  `lamapinjaman` int(2) NOT NULL,
  `angsurpokok` decimal(18,2) NOT NULL,
  `angsurbunga` decimal(16,2) NOT NULL,
  `accpetugas` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `userid` varchar(5) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nik` varchar(10) NOT NULL,
  `level` enum('Admin','Operator') NOT NULL DEFAULT 'Operator',
  `aktif` enum('Y','T') NOT NULL DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`noanggota`);

--
-- Indeks untuk tabel `angsuran`
--
ALTER TABLE `angsuran`
  ADD PRIMARY KEY (`angsurke`,`nopinjaman`);

--
-- Indeks untuk tabel `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`nik`);

--
-- Indeks untuk tabel `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD PRIMARY KEY (`nopinjaman`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`userid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
