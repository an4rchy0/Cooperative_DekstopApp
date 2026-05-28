-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Agu 2021 pada 09.28
-- Versi server: 10.4.14-MariaDB
-- Versi PHP: 7.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `basisdata`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `buku`
--

CREATE TABLE `buku` (
  `kode_buku` char(7) NOT NULL,
  `judul` varchar(50) NOT NULL,
  `pengarang` varchar(50) NOT NULL,
  `penerbit` varchar(20) NOT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `stok_awal` int(2) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `buku`
--

INSERT INTO `buku` (`kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `stok_awal`) VALUES
('NOR0001', 'English For Businness', 'Mc. Steward', 'Graha Pustaka', 2009, 20),
('NOR0002', 'Pendidikan Kewarganegaraan', 'Ahmad Harits', 'Aksara Pelita', 2010, 40),
('NOR0003', 'Matematika untuk SMK', 'Ridwan Anam', 'Aksara Pelita', 2010, 50),
('PSR0001', 'Manajemen Penjualan', 'Siti Nasuha', 'Bumi Merdeka', 2011, 10),
('PSR0002', 'Strategi Menarik', 'Siti Nasuha', 'Bumi Merdeka', 2011, 10),
('TIK0001', 'Belajar MySQL', 'Abdul Kadir', 'Andi Publisher', 2008, 10),
('TIK0002', 'Handal Pemrograman PHP', 'Lukmanul Hakim', 'Lokomedia', 2009, 20),
('TIK0003', 'Pemrograman JavaScript', 'Abdul Kadir', 'Andi Publisher', 2009, 10),
('TIK0004', 'Pemrograman Berbasis Objek', 'Abdul Kadir', 'Andi Publisher', 2010, 8);

-- --------------------------------------------------------

--
-- Struktur dari tabel `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_pinjam` int(11) NOT NULL,
  `nis` char(5) NOT NULL,
  `kode_buku` char(7) NOT NULL,
  `tgl_pinjam` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `peminjaman`
--

INSERT INTO `peminjaman` (`id_pinjam`, `nis`, `kode_buku`, `tgl_pinjam`) VALUES
(1, '11003', 'TIK0004', '2021-08-01'),
(2, '11002', 'TIK0001', '2021-08-01'),
(3, '11004', 'PSR0001', '2021-08-02'),
(4, '11004', 'PSR0002', '2021-08-02'),
(5, '11005', 'PSR0001', '2021-08-02'),
(6, '11005', 'PSR0002', '2021-08-02'),
(7, '12004', 'NOR0001', '2021-08-04'),
(8, '10004', 'NOR0003', '2021-08-05'),
(9, '12003', 'TIK0001', '2021-08-05'),
(10, '12001', 'TIK0001', '2021-08-05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id_pinjam` int(11) NOT NULL,
  `tgl_kembali` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `pengembalian`
--

INSERT INTO `pengembalian` (`id_pinjam`, `tgl_kembali`) VALUES
(2, '2021-08-03'),
(6, '2021-08-04'),
(3, '2021-08-05'),
(4, '2021-08-05'),
(10, '2021-08-10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswa`
--

CREATE TABLE `siswa` (
  `nis` char(5) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `alamat` varchar(30) NOT NULL,
  `gender` enum('L','P') NOT NULL,
  `jurusan` varchar(3) NOT NULL,
  `kelas` enum('X','XI','XII') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `siswa`
--

INSERT INTO `siswa` (`nis`, `nama`, `alamat`, `gender`, `jurusan`, `kelas`) VALUES
('10001', 'Alif Hanan', 'Muncar', 'L', 'RPL', 'XII'),
('10002', 'Minawati Sulistia', 'Purwoharjo', 'P', 'RPL', 'XII'),
('10003', 'Citra Hadi Rozikin', 'Banyuwangi', 'P', 'RPL', 'XII'),
('10004', 'Wanda Putri', 'Srono', 'P', 'APK', 'XII'),
('10005', 'Yunita Nurjanah', 'Purwoharjo', 'P', 'APK', 'XII'),
('10006', 'Yuyun suci anggarista', 'Genteng', 'P', 'APK', 'XII'),
('11001', 'Rusdiana', 'Banyuwangi', 'P', 'RPL', 'XI'),
('11002', 'Maulidina Wati', 'Banyuwangi', 'P', 'RPL', 'XI'),
('11003', 'Ahmad Ruslan', 'Wongsorejo', 'L', 'RPL', 'XI'),
('11004', 'Lutfi Hasan', 'Banyuwangi', 'L', 'PM', 'XI'),
('11005', 'Malik Ibrahim', 'Banyuwangi', 'L', 'PM', 'XI'),
('11006', 'Maulana indra', 'Muncar', 'L', 'PM', 'XI'),
('12001', 'Ni Nyoman Sukma Yanuarti', 'Gilimanuk', 'P', 'RPL', 'X'),
('12002', 'Axcel Bramono', 'Banyuwangi', 'L', 'RPL', 'X'),
('12003', 'Jhonatan Putra', 'Genteng', 'L', 'RPL', 'X'),
('12004', 'Nanda Nirmala', 'Banyuwangi', 'P', 'APH', 'X'),
('12005', 'Muslimah', 'Banyuwangi', 'P', 'APH', 'X'),
('12006', 'Ina Pratiwi', 'Genteng', 'P', 'APH', 'X');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`kode_buku`);

--
-- Indeks untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_pinjam`);

--
-- Indeks untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`nis`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_pinjam` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
