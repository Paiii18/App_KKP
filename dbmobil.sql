-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Jul 2025 pada 20.47
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbmobil`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `idadm` varchar(6) NOT NULL,
  `nmadm` varchar(25) NOT NULL,
  `jenad` varchar(25) NOT NULL,
  `telad` varchar(12) NOT NULL,
  `alad` varchar(255) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`idadm`, `nmadm`, `jenad`, `telad`, `alad`, `password`) VALUES
('ADM001', 'Rizki Mega', 'Wanita', '089512351221', 'Cibubur, Jakarta Timur', 'admin123'),
('ADM002', 'Ridwan Kurnia', 'Pria', '089523124122', 'Cipayung, Jakarta Timur', 'admin123'),
('ADM003', 'Prasli Bagus', 'Pria', '087853312422', 'Kelapa Dua, Depok', 'admin123');

-- --------------------------------------------------------

--
-- Struktur dari tabel `datamobil`
--

CREATE TABLE `datamobil` (
  `id_mob` varchar(6) NOT NULL,
  `tipe` varchar(25) NOT NULL,
  `nama` varchar(25) NOT NULL,
  `warna` varchar(25) NOT NULL,
  `merek` varchar(30) NOT NULL,
  `tahun` varchar(6) NOT NULL,
  `harga` varchar(255) NOT NULL,
  `stok` varchar(20) NOT NULL,
  `status` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `datamobil`
--

INSERT INTO `datamobil` (`id_mob`, `tipe`, `nama`, `warna`, `merek`, `tahun`, `harga`, `stok`, `status`) VALUES
('NG001', 'Niaga', 'Avanza', 'Hitam', 'Toyota', '2013', '90000000', '2', 'Ready'),
('NG002', 'Niaga', 'Sigra', 'Hitam', 'Daihatsu', '2017', '120000000', '0', 'Sold'),
('SN001', 'Sedan', 'Civic Turbo', 'Hitam', 'Honda', '2020', '670000000', '2', 'Ready'),
('SN002', 'Sedan', 'Grand Livina', 'Silver', 'Nissan', '2015', '110000000', '0', 'Sold'),
('ST002', 'Sport', 'Pajero', 'Putih', 'Toyota', '2017', '450000000', '0', 'Sold'),
('ST001', 'Sport', 'Outlander', 'Putih', 'Mitsubishi', '2019', '420000000', '4', 'Ready'),
('ST003', 'Sport', 'Pajero', 'Innova', 'Toyota', '2017', '300000000', '2017', 'Ready'),
('ST003', 'Sport', 'Pajero', 'Innova', 'Toyota', '2017', '300000000', '2017', 'Ready');

-- --------------------------------------------------------

--
-- Struktur dari tabel `faktur`
--

CREATE TABLE `faktur` (
  `id_fak` varchar(6) NOT NULL,
  `nmplgn` varchar(25) NOT NULL,
  `telp` varchar(12) NOT NULL,
  `jenkel` varchar(25) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `warna` varchar(30) NOT NULL,
  `tahun` varchar(20) NOT NULL,
  `harga` int(255) NOT NULL,
  `plat` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `faktur`
--

INSERT INTO `faktur` (`id_fak`, `nmplgn`, `telp`, `jenkel`, `nama`, `warna`, `tahun`, `harga`, `plat`) VALUES
('FK001', 'Raffi Ahmad', '089505134742', 'Pria', 'Civic Turbo', 'Hitam', '2020', 670000000, 'B1235TJC'),
('FK002', 'Nagita', '087842312422', 'Wanita', 'Outlander', 'Putih', '2019', 420000000, 'B0241TYC'),
('FK003', 'Edward', '089512348122', 'Pria', 'Xpander', 'Hitam', '2019', 150000000, 'B4201TJV'),
('FK004', 'Putri', '087842432132', 'Wanita', 'Avanza', 'Hitam', '2013', 90000000, 'B8424UAS');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggan`
--

CREATE TABLE `pelanggan` (
  `idplgn` varchar(6) NOT NULL,
  `nmplgn` varchar(25) NOT NULL,
  `jenkel` varchar(25) NOT NULL,
  `telp` varchar(12) NOT NULL,
  `alamat` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pelanggan`
--

INSERT INTO `pelanggan` (`idplgn`, `nmplgn`, `jenkel`, `telp`, `alamat`) VALUES
('PL001', 'Raffi Ahmad', 'Pria', '089505134742', 'Andara, Jakarta Selatan'),
('PL002', 'Nagita', 'Wanita', '087842312422', 'Kebon Jeruk, Jakarta Barat'),
('PL003', 'Edward', 'Pria', '089512348122', 'Pasar Rebo, Jakarta Timur'),
('PL004', 'Putri', 'Wanita', '087842432132', 'Cengkareng, Jakarta Barat');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualan`
--

CREATE TABLE `penjualan` (
  `idpen` varchar(6) NOT NULL,
  `nmplgn` varchar(25) NOT NULL,
  `nama` varchar(25) NOT NULL,
  `warna` varchar(20) NOT NULL,
  `tahun` varchar(20) NOT NULL,
  `harga` varchar(20) NOT NULL,
  `metode` varchar(20) NOT NULL,
  `diskon` float NOT NULL,
  `totalbayar` int(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penjualan`
--

INSERT INTO `penjualan` (`idpen`, `nmplgn`, `nama`, `warna`, `tahun`, `harga`, `metode`, `diskon`, `totalbayar`) VALUES
('NT001', 'Raffi Ahmad', 'Civic Turbo', 'Hitam', '2020', '670000000', 'Cash', 10, 135000000),
('NT002', 'Nagita', 'Outlander', 'Putih', '2019', '420000000', 'Cash', 5, 399000000),
('NT003', 'Edward', 'Xpander', 'Hitam', '2019', '150000000', 'Cash', 15, 127500000),
('NT004', 'Putri', 'Avanza', 'Hitam', '2013', '90000000', 'Cash', 5, 85500000);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`idadm`);

--
-- Indeks untuk tabel `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`idplgn`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
