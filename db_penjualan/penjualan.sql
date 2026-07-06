-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Jul 2026 pada 18.12
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `penjualan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `kdbrng` varchar(50) NOT NULL,
  `nmbrng` varchar(50) NOT NULL,
  `jenisbrng` varchar(50) NOT NULL,
  `hrgabeli` varchar(50) NOT NULL,
  `hrgajual` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`kdbrng`, `nmbrng`, `jenisbrng`, `hrgabeli`, `hrgajual`) VALUES
('b213', 'makaroni', 'Makanan', '2000', 5000),
('r234', 'le minerale', 'Minuman', '1000', 3000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `isi`
--

CREATE TABLE `isi` (
  `id_nota` varchar(6) NOT NULL,
  `kdbrg` varchar(6) NOT NULL,
  `harga_b` int(11) NOT NULL,
  `harga_j` int(20) NOT NULL,
  `qty` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `isi`
--

INSERT INTO `isi` (`id_nota`, `kdbrg`, `harga_b`, `harga_j`, `qty`) VALUES
('IN0001', 'r234', 1000, 3000, 2),
('IN0002', 'r234', 1000, 3000, 4),
('IN0002', 'b213', 2000, 5000, 1),
('IN0003', 'b213', 2000, 5000, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kasir`
--

CREATE TABLE `kasir` (
  `id_kasir` varchar(50) NOT NULL,
  `nm_kasir` varchar(50) NOT NULL,
  `jk` varchar(50) NOT NULL,
  `no_telepon` varchar(50) NOT NULL,
  `agama` varchar(50) NOT NULL,
  `alamat` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kasir`
--

INSERT INTO `kasir` (`id_kasir`, `nm_kasir`, `jk`, `no_telepon`, `agama`, `alamat`, `password`) VALUES
('CH003', 'Budi', 'laki-laki', '09263727', 'Islam', 'Jl setiabudi', 'ajasjas');

-- --------------------------------------------------------

--
-- Struktur dari tabel `nota`
--

CREATE TABLE `nota` (
  `id_nota` varchar(10) NOT NULL,
  `tgl_nota` date NOT NULL,
  `id_pelanggan` varchar(10) NOT NULL,
  `id_kasir` varchar(10) NOT NULL,
  `nm_pelanggan` varchar(10) NOT NULL,
  `total_bayar` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `nota`
--

INSERT INTO `nota` (`id_nota`, `tgl_nota`, `id_pelanggan`, `id_kasir`, `nm_pelanggan`, `total_bayar`) VALUES
('IN0001', '2026-06-22', '237283', 'jLabel16', '', 0),
('IN0002', '2026-06-22', '237283', 'jLabel16', '', 0),
('IN0003', '2026-07-06', '237283', 'jLabel16', '', 0),
('IN004', '2026-07-09', 'b9282', 'CH003', 'Karin', 50000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id` varchar(6) NOT NULL,
  `nmplg` varchar(25) NOT NULL,
  `jenis` varchar(20) NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `alamat` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pelanggan`
--

INSERT INTO `pelanggan` (`id`, `nmplg`, `jenis`, `telepon`, `alamat`) VALUES
('237283', 'zahra ', 'Laki-Laki', '085810954609', 'jl yayasan');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`kdbrng`);

--
-- Indeks untuk tabel `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
