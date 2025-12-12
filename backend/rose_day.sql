-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2025 at 08:40 AM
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
-- Database: `rose_day`
--

-- --------------------------------------------------------

--
-- Table structure for table `rose`
--

CREATE TABLE `rose` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rose`
--

INSERT INTO `rose` (`id`, `title`, `description`, `image`, `created_at`) VALUES
(7, 'Cosmos', 'While many species of cosmos are native to Mexico, some varieties are native to the Western United States. All types of cosmos have delicate petals and lacy leaves. While their flowers look fragile, they make excellent cut flowers.', 'https://bouqs.com/blog/wp-content/uploads/2019/05/20_summer-cosmos-940x494.jpg', '2025-12-12'),
(9, 'Bluebonnet', 'The state flower of Texas, bluebonnets cover fields in swaths of blue each spring. They’re a species of lupine native to the southern U.S.', 'https://bouqs.com/blog/wp-content/uploads/2024/12/shutterstock_2142841613-1-825x550.jpg', '2025-12-12'),
(10, 'Cornflower', 'Cornflowers often go by the name bachelor’s buttons since men once wore these flowers in their buttonholes to show they were ready to date. While blue flowers are the most common color, you can also find white, pink, and purple flowers.', 'https://bouqs.com/blog/wp-content/uploads/2021/09/cornflowers-3432162_1280-825x550.jpg', '2025-12-12'),
(11, 'Dahlia', 'Dahlias grow from tubers that you plant outside or start indoors in spring. While dahlias are annuals, you can dig up the tubers in the fall and replant them the following spring. There are over 40 species of dahlias and hundreds of varieties to choose from.', 'https://bouqs.com/blog/wp-content/uploads/2019/05/summer-dahlia-940x494.jpg', '2025-12-12'),
(12, 'Zinnia', 'There are twenty species and hundreds of cultivars of zinnias which lead to flowers of all colors. They’re fast-growing and considered one of the easiest flowers to grow by many gardeners. Just sprinkle some seeds and you’ll have a colorful patch within a few months.', 'https://bouqs.com/blog/wp-content/uploads/2023/06/zinnia-gbcbfedd94_1280-825x550.jpg', '2025-12-12'),
(13, 'Ranunculus', ' Ranunculus flowers resemble roses or peonies with their many layers of petals. They’re popular in spring bouquets, especially for weddings.', 'https://bouqs.com/blog/wp-content/uploads/2024/08/shutterstock_1927008572-min-826x550.jpg', '2025-12-12'),
(14, 'Anemone', ' These flowers have a poppy-like look with vivid colors and dark centers. They’re popular in both fresh and dried arrangements.', 'https://bouqs.com/blog/wp-content/uploads/2021/07/anemone-5056690_1280-733x550.jpg', '2025-12-12'),
(15, 'Amaranth 1', 'Also known as Love-Lies-Bleeding, these unusual flowers have long, trailing blooms that add height and drama to arrangements. Also great for drying.', 'https://bouqs.com/blog/wp-content/uploads/2021/09/foxtail-g29f8ddccb_1280-825x550.jpg', '2025-12-12'),
(16, 'Chrysanthemum', 'Many species of chrysanthemums are native to China, where they were cultivated as early as the 15th century BC. Over time, people discovered that chrysanthemums contain compounds called pyrethrins which are used as natural insecticides.', 'https://bouqs.com/blog/wp-content/uploads/2021/09/chrysanthemum-5668882_1280-825x550.jpg', '2025-12-12'),
(17, 'Celosia', 'There are three main types of celosia with very different looking flowers. Plume has pointed, feathery blooms, cockscomb has flowers that resemble brain corral, and wheat has blooms that resemble the namesake grain.', 'https://bouqs.com/blog/wp-content/uploads/2021/09/celosia-7299458_1280-825x550.jpg', '2025-12-12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `rose`
--
ALTER TABLE `rose`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `rose`
--
ALTER TABLE `rose`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
