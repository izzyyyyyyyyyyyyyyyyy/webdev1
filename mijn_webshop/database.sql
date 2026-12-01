-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql_db
-- Generation Time: Nov 27, 2026 at 12:31 PM
-- Server version: 26.10.0
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mijn_webshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `producten`
--

CREATE TABLE `producten` (
  `id` int NOT NULL,
  `naam` varchar(100) NOT NULL,
  `prijs` decimal(6,2) NOT NULL,
  `omschrijving` text,
  `afbeelding` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `producten`
--

INSERT INTO `producten` (`id`, `naam`, `prijs`, `omschrijving`, `afbeelding`) VALUES
(1, 'Fanta', 1.50, 'De klassieker sinds 1940. Fris en zoet, perfect voor een warme dag op je terras.', 'Fanta.png'),
(2, 'Monster Vanilla Light', 2.50, 'Een fijne, standaard, lichte vanielle smaak voor iedereen die monster meer drinkt voor het effect dan de smaak. Perfect voor als je een drukke werkdag hebt.', 'monster-vanilla.png'),
(3, 'Big Red', 0.50, 'Een intense punch aan zoetheid. De Big Red is perfect voor late nachten gamen en chillen voor de tv.', 'big-red1.png'),
(4, 'Sprite Cranberry', 3.00, 'Een koud drankje voor Kerst! Lekker voor de hele familie als je gewoon een rustige kerst wil vieren.', 'Sprite_Winter_Spiced_Cranberry.png'),
(5, 'Mountain Dew', 3.00, 'Een extreem zoete punch aan energie en enthousiasme. Populair onder de gamers.', 'mountain-dew.png'),
(6, 'Coke Vanilla', 3.00, 'Lange dag gehad? Behoefte aan iets zoets zoals een milkshake, maar ook zin in wat fris? De Coca Cola Vanilla is er voor je.', 'coke_vanilla.png'),
(7, 'DraCola', 0.01, 'Dit was een colaproduct dat door Transylvania Imports werd gemaakt voor \"Halloweenfans van alle leeftijden\". Ja, je kunt het nog steeds vinden, en nee, het smaakt niet naar bloed. DraCola is een gewone frisdrank met colasmaak.', 'DraCola.png'),
(8, 'Aphrodite', 0.10, 'Deze frisdrank is kersenrood van kleur en heeft de smaak van een \'fruit punch\'. Op elke fles staat een andere uitspraak van een beroemde filmdiva (zoals Mae West). Bovendien hanteert het merk de suggestieve slogan: \"Get Some Tonight.\" De frisdrank verscheen in 2002 op de markt en bleef slechts enkele jaren bestaan. Wij hebben hem nog voor jou om te kopen.', 'Aphrodite.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `producten`
--
ALTER TABLE `producten`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `producten`
--
ALTER TABLE `producten`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
