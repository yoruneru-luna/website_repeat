-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Сен 25 2025 г., 19:09
-- Версия сервера: 8.0.30
-- Версия PHP: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `repeat`
--

-- --------------------------------------------------------

--
-- Структура таблицы `answear`
--

CREATE TABLE `answear` (
  `id` int NOT NULL,
  `answear` text NOT NULL,
  `question_id` int NOT NULL,
  `state` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `answear`
--

INSERT INTO `answear` (`id`, `answear`, `question_id`, `state`, `created_at`) VALUES
(14, 'хорошо', 14, 2, '2025-06-27 23:09:21'),
(15, 'хорошо', 15, 2, '2025-06-28 10:52:13');

-- --------------------------------------------------------

--
-- Структура таблицы `cards`
--

CREATE TABLE `cards` (
  `id` int NOT NULL,
  `term` varchar(255) NOT NULL,
  `definition` text NOT NULL,
  `tag` varchar(255) DEFAULT NULL,
  `transcription` varchar(100) DEFAULT NULL,
  `example` text,
  `explanation` text,
  `set_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `dublicate_id` int DEFAULT NULL,
  `repeatDone` tinyint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `cards`
--

INSERT INTO `cards` (`id`, `term`, `definition`, `tag`, `transcription`, `example`, `explanation`, `set_id`, `created_at`, `updated_at`, `dublicate_id`, `repeatDone`) VALUES
(290, 'Apple', 'Яблоко', 'Noun', '/ˈæp.əl/', 'I like to eat a fresh apple every morning.', 'A round fruit with red, green, or yellow skin and a crisp white flesh.', 113, '2025-06-18 14:24:51', '2025-06-18 14:25:33', NULL, 0),
(291, 'Banana', 'Банан', 'Noun', '/bəˈnɑː.nə/', 'Monkeys love eating bananas.', 'A long, curved fruit with yellow skin and soft sweet flesh inside.', 113, '2025-06-18 14:24:51', '2025-06-18 14:27:59', NULL, 0),
(292, 'Orange', 'Апельсин', 'Noun', '/ˈɒr.ɪndʒ/', 'I drank a glass of fresh orange juice.', ' A citrus fruit with a tough bright orange skin and juicy pulp inside.', 113, '2025-06-18 14:24:51', '2025-06-18 14:28:33', NULL, 0),
(293, 'Strawberry', 'Клубника', 'Noun', '/ˈstrɔː.bər.i/', 'She added strawberries to her cereal.', 'A small red fruit with tiny seeds on the surface and sweet flavor.', 113, '2025-06-18 14:24:51', '2025-06-18 14:29:07', NULL, 0),
(294, 'Grapes', 'Виноград', 'Noun', '/ɡreɪps/', 'We picked grapes from the vineyard.', 'Small round or oval berries that grow in clusters on vines; used to make wine or eaten as fruit.', 113, '2025-06-18 14:29:26', '2025-06-18 14:30:12', NULL, 0),
(295, 'Pineapple', 'Ананас', 'Noun', '/ˈpaɪ.næp.əl/', 'I love eating pineapple slices on pizza.', 'A tropical fruit with rough spiky skin and sweet, juicy yellow flesh inside.', 113, '2025-06-18 14:30:44', '2025-06-18 14:30:44', NULL, 0),
(296, 'Watermelon', 'Арбуз', 'Noun', '/ˈwɔː.tərˌmɛl.ən/', 'We had slices of watermelon at the picnic.', 'A large green-skinned fruit with sweet red flesh inside containing black seeds.', 113, '2025-06-18 14:31:14', '2025-06-18 14:31:14', NULL, 0),
(297, 'Lemon', 'Лимон', 'Noun', '/ˈlɛm.ən/', 'Add some lemon juice to the tea for flavor.', 'A yellow citrus fruit with sour taste used in cooking and drinks.', 113, '2025-06-18 14:31:44', '2025-06-18 14:31:44', NULL, 0),
(298, 'Peach', 'Персик', 'Noun', '/piːtʃ/', 'I bought ripe peaches from the market.', 'A soft, round stone fruit with fuzzy skin and sweet flesh inside.', 113, '2025-06-18 14:32:12', '2025-06-18 14:32:12', NULL, 0),
(299, 'Mango', 'Манго', 'Noun', '/ˈmæŋ.goʊ/', 'Mangoes are my favorite summer fruit.', 'A tropical stone fruit with orange-yellow flesh that is very sweet and fragrant.', 113, '2025-06-18 14:32:39', '2025-06-18 14:32:39', NULL, 0),
(300, 'Carrot', 'Морковь', 'Noun', '/ˈkær.ət/', 'Carrots are rich in vitamin A and often eaten raw or cooked.', 'An orange root vegetable that is crunchy and sweet.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(301, 'Broccoli', 'Брокколи', 'Noun', '/ˈbrɒk.ə.li/', 'Steamed broccoli is healthy and tasty.', 'A green vegetable with a large flowering head, similar to cauliflower.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(302, 'Potato', 'Картошка', 'Noun', '/pəˈteɪ.təʊ/', 'We baked potatoes for dinner.', 'A starchy tuber used in many dishes worldwide.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(303, 'Tomato', 'Томат', 'Noun', '/təˈmɑː.təʊ/', 'I made a tomato sauce for pasta.', 'A red or yellow fruit often used as a vegetable in salads and sauces.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(304, 'Cucumber', 'Огурец', 'Noun', '/ˈkjuː.kʌm.bər/', 'Add slices of cucumber to your sandwich.', 'A long, green, crunchy vegetable often eaten raw in salads.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(305, 'Lettuce', 'Латук', 'Noun', '/ˈlet.ɪs/', 'She added lettuce to her burger.', 'A leafy green vegetable often used in salads or sandwiches.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(306, 'Onion', 'Лук', 'Noun', '/ˈʌn.jən/', ' Chop the onion before adding it to the stew.', 'A bulbous vegetable with a strong smell and flavor used in cooking.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(307, 'Pepper', 'Перец', 'Noun', ' /ˈpepər/', 'I like to add black pepper to my eggs.', 'A spicy vegetable that comes in various colors like green, red, or yellow.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(308, 'Eggplant ', 'Баклажан', 'Noun', '/ˈeɡ.plænt/', 'A purple vegetable used in many cuisines around the world.', 'We grilled eggplant slices for dinner.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(309, 'Cauliflower', 'Цветная капуста', 'Noun', '/ˈkɒl.i.flaʊər/', 'Cauliflower soup is very tasty.', 'A white, dense vegetable similar to broccoli, often used in cooking or as a rice substitute.', 114, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, 0),
(322, 'Teacher', 'Учитель', 'Noun', '/ˈtiː.tʃər/', 'The teacher explains the lesson clearly.', 'A person who helps students learn in school or other educational settings.', 118, '2025-06-18 15:22:48', '2025-06-18 15:22:48', NULL, 0),
(323, 'Doctor', 'Доктор', 'Noun', '/ˈdɒk.tər/', 'The doctor checked my health and gave me medicine.', 'A medical professional who treats sick or injured people.', 118, '2025-06-18 15:22:48', '2025-06-18 15:22:48', NULL, 0),
(324, 'Engineer', 'Инженер', 'Noun', '/ˌen.dʒɪˈnɪər/', 'The engineer designed the new bridge.', 'A person who designs, builds, or maintains engines, machines, or structures.', 118, '2025-06-18 15:22:48', '2025-06-18 15:22:48', NULL, 0),
(325, 'Chef', 'Шеф', 'Noun', '/ʃef/', 'The chef cooked a delicious dinner.', 'A professional cook who prepares food in restaurants or hotels.', 118, '2025-06-18 15:22:48', '2025-06-18 15:22:48', NULL, 0),
(326, 'Police Officer', 'Полицейский офицер', 'Noun', '/pəˈliːs ˈɒf.ɪ.sər/', 'The police officer helped find the missing child.', 'A person who enforces laws and maintains public order.', 118, '2025-06-18 15:23:35', '2025-06-18 15:23:35', NULL, 0),
(327, 'Firefighter', 'Пожарный', 'Noun', '/ˈfaɪər.faɪ.tər/', 'The firefighter saved the family from the burning house.', 'A person trained to extinguish fires and rescue people from dangerous situations.', 118, '2025-06-18 15:24:05', '2025-06-18 15:24:05', NULL, 0),
(328, 'Nurse', 'Медсестра', 'Noun', '/nɜːs/', 'The nurse took my temperature and checked my pulse.', 'A healthcare professional who cares for patients under a doctor\'s supervision.', 118, '2025-06-18 15:24:39', '2025-06-18 15:24:39', NULL, 0),
(329, 'Pilot', 'Пилот', 'Noun', ' /ˈpaɪ.lət/', 'The pilot announced that we would land soon.', 'A person who flies airplanes or helicopters.', 118, '2025-06-18 15:25:07', '2025-06-18 15:25:07', NULL, 0),
(330, 'Artist', 'Артист', 'Noun', '/ˈɑː.tɪst/', 'She is a talented artist who paints beautiful pictures.', 'Someone who creates art such as paintings, sculptures, or drawings.', 118, '2025-06-18 15:25:33', '2025-06-18 15:25:33', NULL, 0),
(331, 'Farmer', 'Фермер', 'Noun', '/ˈfɑː.mər/', 'The farmer harvests vegetables every summer.', 'A person who works on a farm growing crops or raising animals.', 118, '2025-06-18 15:26:01', '2025-06-18 15:26:01', NULL, 0),
(332, 'Wake up', 'Проснуться', 'Verb phrase', ' /weɪk ʌp/', 'I wake up at 7 a.m. every day.', 'To get out of bed in the morning.', 119, '2025-06-18 15:30:21', '2025-06-18 15:30:21', NULL, 0),
(333, ' Brush teeth', 'Чистить зубы', 'Verb phrase', '/brʌʃ tiːθ/', 'She brushes her teeth twice a day.', 'To clean your teeth with a toothbrush.', 119, '2025-06-18 15:30:21', '2025-06-18 15:30:21', NULL, 0),
(334, 'Take a shower', 'Принять душ', 'Verb phrase', '/teɪk ə ˈʃaʊər/', 'I take a shower after jogging.', 'To wash your body with water and soap.', 119, '2025-06-18 15:30:21', '2025-06-18 15:30:21', NULL, 0),
(336, 'Go to work', 'Идти на работу', 'Verb phrase', '/ɡoʊ tuː wɜrk/', 'He goes to work by bus.', 'To leave home to perform your job.', 120, '2025-06-18 15:35:42', '2025-06-18 15:35:42', NULL, 0),
(337, 'Study', 'Учить', 'Verb', ' /ˈstʌd.i/', 'I study English every evening.', 'To learn or complete assignments for school or college.', 120, '2025-06-18 15:35:42', '2025-06-18 15:35:42', NULL, 0),
(338, ' Have lunch', 'Обедать', 'Verb phrase', '/hæv lʌntʃ/', 'We have dinner at 7 p.m. every night.', 'To eat the midday or evening meal.', 120, '2025-06-18 15:35:42', '2025-06-18 15:35:42', NULL, 0),
(339, 'Watch TV', 'Смотреть телевизор', 'Verb phrase', '/wɑtʃ tiː.viː/', 'She watches TV after dinner.', 'To look at television or use a mobile device for entertainment or communication.', 120, '2025-06-18 15:35:42', '2025-06-18 15:35:42', NULL, 0),
(367, 'Have a breakfast', 'Завтракать', NULL, NULL, NULL, NULL, 119, '2025-06-24 10:19:11', '2025-06-24 10:19:54', NULL, 0),
(463, 'Пример1', 'Пример', NULL, NULL, NULL, NULL, 141, '2025-06-28 07:48:34', '2025-06-28 07:48:34', NULL, 0),
(464, 'Пример2', 'Пример', NULL, NULL, NULL, NULL, 141, '2025-06-28 07:48:34', '2025-06-28 07:48:34', NULL, 0),
(465, 'ring', 'кольцо', 'свадьба', NULL, NULL, NULL, 141, '2025-06-28 07:48:34', '2025-06-28 07:48:34', NULL, 0),
(466, 'ring', 'звонок', 'звук', NULL, NULL, NULL, 141, '2025-06-28 07:48:34', '2025-06-28 07:48:34', NULL, 0),
(467, 'Пример1', 'Пример', NULL, NULL, NULL, NULL, 142, '2025-06-28 07:49:32', '2025-06-28 07:49:32', 463, 0),
(468, 'Пример2', 'Пример', NULL, NULL, NULL, NULL, 142, '2025-06-28 07:49:32', '2025-06-28 07:49:32', 464, 0),
(469, 'ring', 'кольцо', 'свадьба', NULL, NULL, NULL, 142, '2025-06-28 07:49:32', '2025-06-28 07:49:32', 465, 0),
(470, 'ring', 'звонок', 'звук', NULL, NULL, NULL, 142, '2025-06-28 07:49:32', '2025-06-28 07:49:32', 466, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `cats`
--

CREATE TABLE `cats` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT '0',
  `color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '#464949',
  `block` tinyint(1) NOT NULL DEFAULT '0',
  `dublicate_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `cats`
--

INSERT INTO `cats` (`id`, `name`, `description`, `created_at`, `updated_at`, `user_id`, `is_public`, `color`, `block`, `dublicate_id`) VALUES
(88, 'English', 'Explore our collection of themed English word sets designed to expand your vocabulary and improve your language skills. Each set includes relevant words, definitions, pronunciation, example sentences, and explanations. Perfect for learners of all levels to study topics like daily life, travel, business, and more. Enhance your learning with organized and targeted vocabulary practice!', '2025-06-18 14:50:51', '2025-06-18 15:37:43', 30, 0, '#fe86e8', 0, NULL),
(89, 'Everyday Actions', 'This set includes common daily activities with their names, pronunciations, and example sentences. It helps learners build vocabulary related to daily routines and habits.', '2025-06-18 15:32:36', '2025-06-28 07:52:41', 29, 1, '#192576', 1, NULL),
(102, 'Пример', NULL, '2025-06-28 07:47:13', '2025-06-28 07:49:10', 35, 1, '#45122d', 0, NULL),
(103, 'Пример', NULL, '2025-06-28 07:49:32', '2025-06-28 07:49:32', 29, 0, '#00ffea', 0, 102);

--
-- Триггеры `cats`
--
DELIMITER $$
CREATE TRIGGER `update_timestamp_before_update_cat` BEFORE UPDATE ON `cats` FOR EACH ROW BEGIN
    SET NEW.updated_at= CURRENT_TIMESTAMP;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `feedback`
--

CREATE TABLE `feedback` (
  `id` int NOT NULL,
  `question` text NOT NULL,
  `user_id` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `state` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `feedback`
--

INSERT INTO `feedback` (`id`, `question`, `user_id`, `created_at`, `state`) VALUES
(14, 'как дела', 29, '2025-06-27 23:08:57', 2),
(15, 'Как дела?\n', 29, '2025-06-28 10:51:46', 2);

-- --------------------------------------------------------

--
-- Структура таблицы `intervals`
--

CREATE TABLE `intervals` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `user_id` int DEFAULT NULL,
  `intervals` json NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `count` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `intervals`
--

INSERT INTO `intervals` (`id`, `name`, `user_id`, `intervals`, `created_at`, `count`) VALUES
(1, 'По умолчанию', 30, '[0, 30, 1440, 4320, 10080, 43200, 129600, 259200, 525600]', '2025-05-04 16:19:35', 9),
(38, 'Мой №1', 29, '[1440, 2880]', '2025-06-19 11:55:35', 2),
(54, 'Пример', 29, '[1440, 2880, 30240]', '2025-06-28 10:51:24', 3);

-- --------------------------------------------------------

--
-- Структура таблицы `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `text` text NOT NULL,
  `state` int NOT NULL DEFAULT '0',
  `set_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `roles`
--

CREATE TABLE `roles` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'admin'),
(2, 'user');

-- --------------------------------------------------------

--
-- Структура таблицы `sets`
--

CREATE TABLE `sets` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `cat_id` int DEFAULT NULL,
  `isPublic` tinyint(1) NOT NULL DEFAULT '0',
  `user_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `system_id` int DEFAULT NULL,
  `start` timestamp NULL DEFAULT NULL,
  `interval_last` int DEFAULT NULL,
  `interval_done` int DEFAULT NULL,
  `interval_next` int DEFAULT NULL,
  `block` tinyint NOT NULL DEFAULT '0',
  `dublicate_id` int DEFAULT NULL,
  `scipped` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `sets`
--

INSERT INTO `sets` (`id`, `name`, `description`, `cat_id`, `isPublic`, `user_id`, `created_at`, `updated_at`, `system_id`, `start`, `interval_last`, `interval_done`, `interval_next`, `block`, `dublicate_id`, `scipped`) VALUES
(113, 'Fruits', 'This set contains essential English vocabulary related to fruits. It includes common fruit names along with their definitions, parts of speech, pronunciation transcriptions, example sentences, and explanations to help learners expand their vocabulary and improve their understanding of fruit-related terminology.    ', 88, 1, 30, '2025-06-18 14:24:51', '2025-06-18 14:51:02', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(114, 'Vegetables', 'This set includes common vegetable names with their definitions, parts of speech, pronunciation, example sentences, and explanations. Perfect for expanding your vocabulary related to healthy eating and cooking.', 88, 1, 30, '2025-06-18 15:01:17', '2025-06-18 15:01:17', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(118, 'Professions', 'This set introduces common professions with their names, pronunciations, and example sentences. It helps expand vocabulary and improve understanding of different jobs in society. Perfect for learners of all levels.', 88, 1, 30, '2025-06-18 15:22:48', '2025-06-18 15:22:48', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(119, 'Set 1', '', 89, 1, 29, '2025-06-18 15:30:21', '2025-06-28 07:52:41', NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(120, 'Set 2', '', 89, 1, 29, '2025-06-18 15:35:42', '2025-06-28 07:52:41', NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(141, 'Пример', 'вмвам ам ', 102, 1, 35, '2025-06-28 07:48:34', '2025-06-28 07:49:10', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(142, 'Пример', 'вмвам ам ', 103, 0, 29, '2025-06-28 07:49:32', '2025-06-28 07:49:32', NULL, NULL, NULL, NULL, NULL, 0, 141, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `role` int NOT NULL DEFAULT '2'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `email`, `name`, `created_at`, `updated_at`, `role`) VALUES
(29, 'lero4ka', '$2y$10$Cl2zmPH25FmpVkopYxf7fuGDWY8OttAtXnRt4j7HaOhTRIIqxxZ/y', 'lera@l.com', 'Лера', '2025-06-18 07:35:43', '2025-06-18 07:35:43', 2),
(30, 'admin', '$2y$10$AFoNfnq/YKmG2b6F1m399et2OzCa67osMe5q6eJ4ptKCiOS7tn6Ei', 'admin@admin.com', 'Администратор', '2025-06-18 14:03:22', '2025-06-18 14:03:22', 1),
(35, 'alina', '$2y$10$b13kPzep05FG5SmXtNo2P.E9EminT6TncE1b6tF282esTKJ5CkdkC', 'wind.lina2006@gmail.com', 'Алина', '2025-06-28 07:46:23', '2025-06-28 07:46:23', 2);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `answear`
--
ALTER TABLE `answear`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Индексы таблицы `cards`
--
ALTER TABLE `cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `set_id` (`set_id`);

--
-- Индексы таблицы `cats`
--
ALTER TABLE `cats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `intervals`
--
ALTER TABLE `intervals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `set_id` (`set_id`);

--
-- Индексы таблицы `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `sets`
--
ALTER TABLE `sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cat_id` (`cat_id`),
  ADD KEY `system_id` (`system_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role` (`role`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `answear`
--
ALTER TABLE `answear`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `cards`
--
ALTER TABLE `cards`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=471;

--
-- AUTO_INCREMENT для таблицы `cats`
--
ALTER TABLE `cats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT для таблицы `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `intervals`
--
ALTER TABLE `intervals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT для таблицы `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT для таблицы `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `sets`
--
ALTER TABLE `sets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `answear`
--
ALTER TABLE `answear`
  ADD CONSTRAINT `answear_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `feedback` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `cards`
--
ALTER TABLE `cards`
  ADD CONSTRAINT `cards_ibfk_1` FOREIGN KEY (`set_id`) REFERENCES `sets` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `cats`
--
ALTER TABLE `cats`
  ADD CONSTRAINT `cats_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `intervals`
--
ALTER TABLE `intervals`
  ADD CONSTRAINT `intervals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`set_id`) REFERENCES `sets` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `sets`
--
ALTER TABLE `sets`
  ADD CONSTRAINT `sets_ibfk_1` FOREIGN KEY (`cat_id`) REFERENCES `cats` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `sets_ibfk_2` FOREIGN KEY (`system_id`) REFERENCES `intervals` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `sets_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role`) REFERENCES `roles` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
