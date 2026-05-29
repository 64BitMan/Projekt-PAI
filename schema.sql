-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 30, 2026 at 01:37 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `movielibrary`
--

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `release_year` int(11) DEFAULT NULL,
  `poster_url` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `description`, `genre`, `release_year`, `poster_url`, `created_by`) VALUES
(2, 'Skazani na Shawshank', 'Adaptacja opowiadania Stephena Kinga. Niesłusznie skazany na dożywocie bankier, stara się przetrwać w brutalnym, więziennym świecie.', 'Dramat', 1994, 'https://fwcdn.pl/fpo/10/48/1048/6925401_1.10.webp', 2),
(3, ' Mroczny Rycerz', 'Batman, z pomocą porucznika Gordona oraz prokuratora Harveya Denta, występuje przeciwko przerażającemu i nieobliczalnemu Jokerowi, który chce pogrążyć Gotham City w chaosie.', 'Thrille', 2008, 'https://fwcdn.pl/fpo/63/51/236351/7198307_2.10.webp', 2),
(4, ' Zielona mila', 'Emerytowany strażnik więzienny opowiada przyjaciółce o niezwykłym mężczyźnie, którego skazano na śmierć za zabójstwo dwóch 9-letnich dziewczynek.', 'Dramat ', 1999, 'https://fwcdn.pl/fpo/08/62/862/7517878_1.10.webp', 2),
(23, 'Joker', 'Samotny komik stopniowo popada w szaleństwo i staje się symbolem chaosu.', 'Dramat', 2019, 'https://fwcdn.pl/fpo/01/67/810167/7905225_1.10.webp', 2),
(24, 'Avatar', 'Były żołnierz trafia na planetę Pandora i poznaje jej mieszkańców.', 'Sci-Fi', 2009, 'https://fwcdn.pl/fpo/91/13/299113/8028716_1.10.webp', 2),
(25, 'Titanic', 'Historia miłosna rozgrywająca się na pokładzie legendarnego statku.', 'Romans', 1997, 'https://fwcdn.pl/fpo/01/87/187/7885890_1.10.webp', 2),
(26, 'Whiplash', 'Młody perkusista walczy o perfekcję pod okiem wymagającego nauczyciela.', 'Dramat', 2014, 'https://fwcdn.pl/fpo/88/47/698847/7655940_1.10.webp', 2),
(27, 'Parasite', 'Uboga rodzina stopniowo infiltruje życie bogatych ludzi.', 'Thriller', 2019, 'https://fwcdn.pl/fpo/81/43/798143/7895390_2.10.webp', 2),
(28, 'Top Gun: Maverick', 'Legendarny pilot szkoli nowe pokolenie lotników.', 'Akcja', 2022, 'https://fwcdn.pl/fpo/21/01/602101/8014563_2.10.webp', 2),
(29, 'John Wick', 'Były płatny zabójca wraca do świata przestępczego.', 'Akcja', 2014, 'https://fwcdn.pl/fpo/81/44/698144/7653663_2.10.webp', 2),
(30, 'Deadpool', 'Najbardziej niepoprawny superbohater szuka zemsty na swoich prześladowcach.', 'Komedia', 2016, 'https://fwcdn.pl/fpo/46/75/514675/7716978_1.10.webp', 2),
(31, 'Blade Runner 2049', 'Łowca androidów odkrywa tajemnicę mogącą zmienić świat.', 'Sci-Fi', 2017, 'https://fwcdn.pl/fpo/07/98/630798/7801880_1.10.webp', 2),
(32, 'Nietykalni', 'Niepełnosprawny milioner zatrudnia nietypowego opiekuna.', 'Komedia', 2011, 'https://fwcdn.pl/fpo/33/90/583390/7441162_1.10.webp', 2),
(33, 'Prestiż', 'Dwóch utalentowanych iluzjonistów prowadzi bezwzględną rywalizację, która wymyka się spod kontroli.', 'Thriller', 2006, 'https://fwcdn.pl/fpo/99/45/259945/7536864_2.10.webp', 2),
(34, 'Wyspa Tajemnic', 'Dwóch agentów przybywa na odizolowaną wyspę, aby zbadać zaginięcie pacjentki szpitala psychiatrycznego.', 'Thriller', 2010, 'https://fwcdn.pl/fpo/42/56/464256/7317256_2.10.webp', 2),
(35, 'Wilk z Wall Street', 'Historia maklera giełdowego, który zdobywa fortunę dzięki nielegalnym praktykom finansowym.', 'Biograficzny', 2013, 'https://fwcdn.pl/fpo/65/97/426597/7586610_1.10.webp', 2),
(36, 'Gran Torino', 'Zgorzkniały weteran wojny nawiązuje niezwykłą relację z młodym sąsiadem.', 'Dramat', 2008, 'https://fwcdn.pl/fpo/65/80/476580/7239651_2.10.webp', 2),
(37, 'Logan: Wolverine', 'Starzejący się mutant Logan podejmuje się ochrony młodej dziewczynki o niezwykłych zdolnościach.', 'Akcja', 2017, 'https://fwcdn.pl/fpo/35/52/713552/7774933_2.10.webp', 2);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `movie_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 10),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
(2, 'Admin', 'admin@gmail.com', '$2b$10$qI/egw/s7cWptkBhAq5bLeziYb7v.07/EoltfnzVz0fpms2Umz7YO', 'admin', '2026-05-29 21:09:21'),
(3, 'Mateusz', 'mateusz@gmail.com', '$2b$10$lIqoNTPXpCmFtbAi8P0b6u9hEUAVui7T5GLCjIrjb4nAPCpPopL6q', 'user', '2026-05-29 22:29:28'),
(4, 'testuser', 'test@test.com', '$2b$10$PV3rs6YNfc3kHsr6QABKp.fKoVi7wczHLXyqmdvZCLrJ9LtVO0vLK', 'user', '2026-05-29 22:55:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_movie_title` (`title`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `movie_id` (`movie_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `movies`
--
ALTER TABLE `movies`
  ADD CONSTRAINT `movies_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
