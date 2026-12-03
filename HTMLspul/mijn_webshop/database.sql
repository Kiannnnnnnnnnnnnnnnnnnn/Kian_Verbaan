-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql_db
-- Generation Time: Dec 03, 2026 at 12:31 PM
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
(1, 'Hatsune Miku 16th Birthday Figure', 169.99, 'From \"Character Vocal Series 01: Hatsune Miku\" comes a scale figure of Hatsune Miku based \r\n            on her 16th birthday illustration created by Rella! The \"Wing of Form\" and \"Wing of Sound\" \r\n            created with the theme of \"Wings of Creation\" have been have been faithfully captured in \r\n            figure form with additional arrangement for a 3D medium. Her hopeful expression looking \r\n            up at the sky is also full of charm, so be sure to take a close look from every angle!', 'images/Miku_16th_birthday.png'),
(2, 'Hatsune Miku 15th Anniversary Figure', 249.99, 'Hatsune Miku appears in a brand new strawberry motif outfit for her 15th anniversary on \r\n            the 31st of August, 2022! The 15th Anniversary Figure Project illustration by En Morikura \r\n            has been transformed into a scale figure. Her gorgeous outfit adorned with strawberry \r\n            decorations and ruffles, realistic tableware, and spiraling twintails have all been \r\n            faithfully captured in figure form. Be sure to add this 15th anniversary commemorative \r\n            figure of Hatsune Miku to your collection!', 'images/Miku_15th_anniversary.png'),
(3, 'Sakura Miku Figure', 139.99, 'From the fourth round of the Hatsune Miku x GSC Illustration Contest comes a 1/7 scale \r\n            figure of Sakura Miku in her official outfit, based on the illustration by fusuma. \r\n            The charming illustration, which captures Miku in an ephemeral moment, has been \r\n            carefully brought to life with careful attention paid to preserving the atmosphere of \r\n            the original artwork. Translucent parts have been used to sculpt the balloons and hair, \r\n            giving the figure a rich and visually interesting appearance. Be sure to add the \r\n            adorable yet ephemeral Sakura Miku to your collection!', 'images/Sakura Miku.png'),
(4, 'Hatsune Miku Shimian Maifu Figure', 209.99, 'From \"Character Vocal Series 01: Hatsune Miku\" comes a scale figure of Hatsune Miku \r\n            with a traditional Chinese instrument, the pipa. The figure faithfully reproduces the \r\n            elegant and dignified illustration by illustrator Rei inspired by the historical music \r\n            piece \"Shimian Maifu\", aimed to resemble a traditional ink painting. Hatsune Miku is \r\n            posed identically to the dynamic illustration, and her flowing hair and vivid colors \r\n            are sure to impress you. Be sure to add this figure of Hatsune Miku in traditional \r\n            Chinese style to your collection.', 'images/Miku_Shimian_Maifu.png'),
(5, 'Hatsune Miku Symphony 5th Anniversary Figure', 199.99, 'From \"Character Vocal Series 01: Hatsune Miku\" comes a scale figure of Hatsune Miku from \r\n            the main visual illustration of the full orchestra concert \"Hatsune Miku Symphony 2020 \r\n            ~5th Anniversary~\". Illustrator Rella\'s fantastic, beautiful main visual illustration has \r\n            been carefully brought into figure form. Miku\'s gramophone-inspired dress features translucent \r\n            parts and delicate pearl and gold paintwork. In addition to her face with closed eyes, an \r\n            interchangeable smiling face part is included. From her flowing hair to the tips of her \r\n            fingers and toes, the figure is packed with charm. The base of the figure also features a \r\n            small drawer for storage, allowing you to store the music box included with the figure inside. \r\n            Be sure to preorder her for your collection!', 'images/Miku_symphony_5th_anniversary.png'),
(6, 'Hatsune Miku Symphony 10th Anniversary Figure', 309.99, 'From \"Character Vocal Series 01: Hatsune Miku\" comes a 1/7 scale figure based on the \r\n            Hatsune Miku Symphony 2025 Yokohama & Kobe Concert key visual illustration. The majestic \r\n            artwork by illustrator Rella has been faithfully recreated in figure form with meticulous \r\n            attention to detail. Miku\'s hair boasts an unprecedented level of volume, with refined \r\n            strands flowing outward to create a sense of fullness while still achieving an airy lightness. \r\n            The gold accents have been brought to life through a skillful combination of metallic and \r\n            pearlescent finishes, faithfully capturing both the elegance and sense of grandeur of the \r\n            original illustration. Be sure to add this special rendition of Hatsune Miku with a radiant \r\n            smile to your collection.', 'images/Miku_symphony_10th_anniversary.png');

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
