-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 19, 2026 at 09:40 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sklep_muzyczny`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `gitary`
--

CREATE TABLE `gitary` (
  `id_gitary` int(11) NOT NULL,
  `producent` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `typ` enum('elektryczna','akustyczna','klasyczna','basowa') DEFAULT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  `stan_magazynowy` varchar(20) DEFAULT 'dostępna'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gitary`
--

INSERT INTO `gitary` (`id_gitary`, `producent`, `model`, `typ`, `cena`, `stan_magazynowy`) VALUES
(1, 'Fender', 'Player Stratocaster', 'elektryczna', 3299.00, 'dostępna'),
(2, 'Gibson', 'Les Paul Standard 60s', 'elektryczna', 11499.00, 'dostępna'),
(3, 'Yamaha', 'C30M', 'klasyczna', 649.00, 'dostępna'),
(4, 'Ibanez', 'SR300E', 'basowa', 1550.00, 'dostępna'),
(5, 'Martin', 'D-28', 'akustyczna', 14200.00, 'dostępna'),
(6, 'Taylor', '114ce', 'akustyczna', 4100.00, 'dostępna'),
(7, 'Epiphone', 'Casino', 'elektryczna', 2800.00, 'dostępna'),
(8, 'Cordoba', 'C5', 'klasyczna', 1650.00, 'dostępna'),
(9, 'Squier', 'Affinity Precision Bass', 'basowa', 1150.00, 'dostępna'),
(10, 'Takamine', 'GD11M-NS', 'akustyczna', 950.00, 'dostępna');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `mikrofony`
--

CREATE TABLE `mikrofony` (
  `id_mikrofonu` int(11) NOT NULL,
  `producent` varchar(50) DEFAULT NULL,
  `typ` enum('dynamiczny','pojemnosciowy','wstegowy') DEFAULT NULL,
  `zastosowanie` varchar(100) DEFAULT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  `stan_magazynowy` varchar(20) DEFAULT 'dostępny'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mikrofony`
--

INSERT INTO `mikrofony` (`id_mikrofonu`, `producent`, `typ`, `zastosowanie`, `cena`, `stan_magazynowy`) VALUES
(1, 'Shure', 'dynamiczny', 'Wokal estradowy, podcasty', 450.00, 'dostępny'),
(2, 'Audio-Technica', 'pojemnosciowy', 'Nagrywanie wokalu, studio', 420.00, 'dostępny'),
(3, 'Rode', 'pojemnosciowy', 'Podcasty, YouTube, lektor', 750.00, 'dostępny'),
(4, 'Sennheiser', 'dynamiczny', 'Instrumenty perkusyjne, wokal', 390.00, 'dostępny'),
(5, 'AKG', 'pojemnosciowy', 'Instrumenty akustyczne, studio', 680.00, 'dostępny'),
(6, 'Royer', 'wstegowy', 'Nagrywanie gitar elektrycznych', 12500.00, 'dostępny'),
(7, 'Neumann', 'pojemnosciowy', 'Profesjonalny wokal studyjny', 14000.00, 'dostępny'),
(8, 'Blue', 'pojemnosciowy', 'Streaming, gry, podcasty', 550.00, 'dostępny'),
(9, 'Beyerdynamic', 'dynamiczny', 'Reportaż, wywiady', 890.00, 'dostępny'),
(10, 'AEA', 'wstegowy', 'Orkiestra, klasyczne brzmienie', 4200.00, 'dostępny');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `perkusje`
--

CREATE TABLE `perkusje` (
  `id_perkusji` int(11) NOT NULL,
  `producent` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `rodzaj` enum('akustyczna','elektroniczna','talerze') DEFAULT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  `stan_magazynowy` varchar(20) DEFAULT 'dostępna'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perkusje`
--

INSERT INTO `perkusje` (`id_perkusji`, `producent`, `model`, `rodzaj`, `cena`, `stan_magazynowy`) VALUES
(1, 'Tama', 'Imperialstar', 'akustyczna', 3499.00, 'dostępna'),
(2, 'Roland', 'TD-17KVX', 'elektroniczna', 6200.00, 'dostępna'),
(3, 'Zildjian', 'K Custom Dark Set', 'talerze', 4800.00, 'dostępna'),
(4, 'Pearl', 'Export EXX', 'akustyczna', 3100.00, 'dostępna'),
(5, 'Yamaha', 'DTX6K3-X', 'elektroniczna', 7500.00, 'dostępna'),
(6, 'Sabian', 'AAX Promotional Set', 'talerze', 3200.00, 'dostępna'),
(7, 'Ludwig', 'Classic Maple', 'akustyczna', 12500.00, 'dostępna'),
(8, 'Alesis', 'Strike Pro SE', 'elektroniczna', 10900.00, 'dostępna'),
(9, 'Paiste', '2002 Classic Set', 'talerze', 3900.00, 'dostępna'),
(10, 'Gretsch', 'Catalina Maple', 'akustyczna', 4300.00, 'dostępna');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pianina`
--

CREATE TABLE `pianina` (
  `id_pianina` int(11) NOT NULL,
  `producent` varchar(50) DEFAULT NULL,
  `typ` enum('cyfrowe','akustyczne','fortepian') DEFAULT NULL,
  `liczba_klawiszy` int(11) DEFAULT 88,
  `cena` decimal(10,2) DEFAULT NULL,
  `stan_magazynowy` varchar(20) DEFAULT 'dostępne'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pianina`
--

INSERT INTO `pianina` (`id_pianina`, `producent`, `typ`, `liczba_klawiszy`, `cena`, `stan_magazynowy`) VALUES
(1, 'Yamaha', 'cyfrowe', 88, 2499.00, 'dostępne'),
(2, 'Steinway & Sons', 'fortepian', 88, 450000.00, 'dostępne'),
(3, 'Kawai', 'akustyczne', 88, 28000.00, 'dostępne'),
(4, 'Casio', 'cyfrowe', 88, 1850.00, 'dostępne'),
(5, 'Roland', 'cyfrowe', 88, 4200.00, 'dostępne'),
(6, 'Petrof', 'akustyczne', 88, 35000.00, 'dostępne'),
(7, 'Bösendorfer', 'fortepian', 92, 520000.00, 'dostępne'),
(8, 'Korg', 'cyfrowe', 73, 3100.00, 'dostępne'),
(9, 'Yamaha', 'fortepian', 88, 85000.00, 'dostępne'),
(10, 'Nord', 'cyfrowe', 88, 14500.00, 'dostępne');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `sprzet`
--

CREATE TABLE `sprzet` (
  `id_sprzetu` int(11) NOT NULL,
  `nazwa` varchar(100) DEFAULT NULL,
  `kategoria` enum('wzmacniacz','efekt','kabel','statyw','inne') DEFAULT NULL,
  `opis` text DEFAULT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  `stan_magazynowy` varchar(20) DEFAULT 'dostępny'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sprzet`
--

INSERT INTO `sprzet` (`id_sprzetu`, `nazwa`, `kategoria`, `opis`, `cena`, `stan_magazynowy`) VALUES
(1, 'Marshall DSL40CR', 'wzmacniacz', 'Lampowe combo gitarowe 40W', 3200.00, 'dostępny'),
(2, 'Boss DS-1', 'efekt', 'Klasyczny efekt typu Distortion', 350.00, 'dostępny'),
(3, 'Fender Deluxe Cable', 'kabel', 'Kabel instrumentalny 5.5m', 89.00, 'dostępny'),
(4, 'Hercules GS414B+', 'statyw', 'Statyw gitarowy Auto Grab', 185.00, 'dostępny'),
(5, 'Orange Crush 20', 'wzmacniacz', 'Wzmacniacz tranzystorowy 20W', 590.00, 'dostępny'),
(6, 'TC Electronic Hall of Fame 2', 'efekt', 'Efekt typu Reverb', 640.00, 'dostępny'),
(7, 'Planet Waves Classic', 'kabel', 'Kabel głośnikowy 1.5m', 45.00, 'dostępny'),
(8, 'Gravity MS 4322 B', 'statyw', 'Statyw mikrofonowy', 140.00, 'dostępny'),
(9, 'Vox AC15C1', 'wzmacniacz', 'Combo lampowe 15W', 3800.00, 'dostępny'),
(10, 'Ibanez TS9 Tube Screamer', 'efekt', 'Efekt typu Overdrive', 550.00, 'dostępny');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `gitary`
--
ALTER TABLE `gitary`
  ADD PRIMARY KEY (`id_gitary`);

--
-- Indeksy dla tabeli `mikrofony`
--
ALTER TABLE `mikrofony`
  ADD PRIMARY KEY (`id_mikrofonu`);

--
-- Indeksy dla tabeli `perkusje`
--
ALTER TABLE `perkusje`
  ADD PRIMARY KEY (`id_perkusji`);

--
-- Indeksy dla tabeli `pianina`
--
ALTER TABLE `pianina`
  ADD PRIMARY KEY (`id_pianina`);

--
-- Indeksy dla tabeli `sprzet`
--
ALTER TABLE `sprzet`
  ADD PRIMARY KEY (`id_sprzetu`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `gitary`
--
ALTER TABLE `gitary`
  MODIFY `id_gitary` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `mikrofony`
--
ALTER TABLE `mikrofony`
  MODIFY `id_mikrofonu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `perkusje`
--
ALTER TABLE `perkusje`
  MODIFY `id_perkusji` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pianina`
--
ALTER TABLE `pianina`
  MODIFY `id_pianina` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `sprzet`
--
ALTER TABLE `sprzet`
  MODIFY `id_sprzetu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
