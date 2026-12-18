-- Public copy: personal records, authentication tokens and learning history omitted.
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:8889
-- Thời gian đã tạo: Th10 27, 2026 lúc 04:17 AM
-- Phiên bản máy phục vụ: 8.0.44
-- Phiên bản PHP: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `english_learning_dev`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `daily_flashcard_sessions`
--

CREATE TABLE `daily_flashcard_sessions` (
  `id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` bigint NOT NULL,
  `topic_id` bigint NOT NULL,
  `vocabulary_ids` json NOT NULL,
  `completed_at` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `daily_flashcard_sessions`
--

-- User data omitted for public distribution: daily_flashcard_sessions.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `daily_plans`
--

CREATE TABLE `daily_plans` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `plan_date` date NOT NULL,
  `difficulty` enum('EASY','MEDIUM','HARD') NOT NULL,
  `streak_count` int NOT NULL DEFAULT '0',
  `completed_at` datetime(3) DEFAULT NULL,
  `active_millis` bigint NOT NULL DEFAULT '0',
  `rules` json DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `daily_plans`
--

-- User data omitted for public distribution: daily_plans.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `daily_study_sessions`
--

CREATE TABLE `daily_study_sessions` (
  `id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` bigint NOT NULL,
  `started_at` datetime(3) NOT NULL,
  `last_received_at` datetime(3) NOT NULL,
  `last_sequence` bigint NOT NULL DEFAULT '0',
  `active_owner` bigint DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `daily_study_sessions`
--

-- User data omitted for public distribution: daily_study_sessions.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `daily_tasks`
--

CREATE TABLE `daily_tasks` (
  `id` bigint NOT NULL,
  `plan_id` bigint NOT NULL,
  `slot_number` int NOT NULL,
  `task_type` enum('FLASHCARD','QUIZ','STORY') NOT NULL,
  `target_id` bigint NOT NULL,
  `story_mode` enum('EASY','HARD') DEFAULT NULL,
  `completed_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `daily_tasks`
--

-- User data omitted for public distribution: daily_tasks.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flyway_schema_history`
--

CREATE TABLE `flyway_schema_history` (
  `installed_rank` int NOT NULL,
  `version` varchar(50) DEFAULT NULL,
  `description` varchar(200) NOT NULL,
  `type` varchar(20) NOT NULL,
  `script` varchar(1000) NOT NULL,
  `checksum` int DEFAULT NULL,
  `installed_by` varchar(100) NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `flyway_schema_history`
--

INSERT INTO `flyway_schema_history` (`installed_rank`, `version`, `description`, `type`, `script`, `checksum`, `installed_by`, `installed_on`, `execution_time`, `success`) VALUES
(1, '1', 'foundation', 'SQL', 'V1__foundation.sql', 1904577159, 'english_dev', '2026-11-06 11:52:51', 25, 1),
(2, '2', 'demo content', 'SQL', 'V2__demo_content.sql', -1423975132, 'english_dev', '2026-11-06 11:52:51', 4, 1),
(3, '3', 'auth sessions', 'SQL', 'V3__auth_sessions.sql', -1171867111, 'english_dev', '2026-11-06 16:15:55', 274, 1),
(4, '4', 'quiz', 'SQL', 'V4__quiz.sql', 31750179, 'english_dev', '2026-11-07 08:58:05', 213, 1),
(5, '5', 'stories', 'SQL', 'V5__stories.sql', 478500386, 'english_dev', '2026-11-13 15:53:28', 345, 1),
(6, '6', 'demo stories', 'SQL', 'V6__demo_stories.sql', 676068105, 'english_dev', '2026-11-13 15:53:28', 6, 1),
(7, '7', 'daily plans', 'SQL', 'V7__daily_plans.sql', -2061991306, 'english_dev', '2026-11-14 15:20:59', 302, 1),
(8, '8', 'daily study time', 'SQL', 'V8__daily_study_time.sql', -705647257, 'english_dev', '2026-11-14 15:20:59', 124, 1),
(9, '9', 'ai notebook', 'SQL', 'V9__ai_notebook.sql', -1225503815, 'english_dev', '2026-11-16 15:32:00', 186, 1),
(10, '10', 'story publication', 'SQL', 'V10__story_publication.sql', 219360164, 'english_dev', '2026-11-17 12:59:29', 248, 1),
(11, '11', 'streak freeze', 'SQL', 'V11__streak_freeze.sql', -2134145717, 'english_dev', '2026-11-20 15:38:39', 580, 1),
(12, '12', 'user badges', 'SQL', 'V12__user_badges.sql', -504185155, 'english_dev', '2026-11-20 15:55:27', 163, 1),
(13, '13', 'password reset', 'SQL', 'V13__password_reset.sql', -2136149522, 'english_dev', '2026-11-20 16:18:01', 146, 1),
(14, '14', 'user avatars', 'SQL', 'V14__user_avatars.sql', -1131962761, 'english_dev', '2026-11-26 13:33:42', 110, 1),
(15, '15', 'learning settings', 'SQL', 'V15__learning_settings.sql', 1254792300, 'english_dev', '2026-11-26 17:25:59', 137, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `learning_settings`
--

CREATE TABLE `learning_settings` (
  `id` int NOT NULL,
  `revision` int NOT NULL DEFAULT '0',
  `settings` json DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `learning_settings`
--

INSERT INTO `learning_settings` (`id`, `revision`, `settings`) VALUES
(1, 0, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notebook_ai_words`
--

CREATE TABLE `notebook_ai_words` (
  `user_id` bigint NOT NULL,
  `normalized_word` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `word` varchar(50) NOT NULL,
  `meaning_vi` varchar(500) NOT NULL,
  `example_en` varchar(500) NOT NULL,
  `example_vi` varchar(500) NOT NULL,
  `saved_at` datetime(3) NOT NULL DEFAULT (utc_timestamp(3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notebook_entries`
--

CREATE TABLE `notebook_entries` (
  `user_id` bigint NOT NULL,
  `vocabulary_id` bigint NOT NULL,
  `saved_at` datetime(3) NOT NULL DEFAULT (utc_timestamp(3))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `notebook_entries`
--

-- User data omitted for public distribution: notebook_entries.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `user_id` bigint NOT NULL,
  `challenge_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `code_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `proof_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `version` bigint NOT NULL,
  `sent_at` datetime(3) NOT NULL,
  `expires_at` datetime(3) NOT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `used_at` datetime(3) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `point_transactions`
--

CREATE TABLE `point_transactions` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `plan_id` bigint DEFAULT NULL,
  `delta` int NOT NULL,
  `reason` varchar(30) NOT NULL,
  `source_type` varchar(30) NOT NULL,
  `source_id` varchar(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `event_type` enum('FLASHCARD','QUIZ','STORY') DEFAULT NULL,
  `event_id` char(36) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `created_at` datetime(3) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `point_transactions`
--

-- User data omitted for public distribution: point_transactions.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint NOT NULL,
  `topic_id` bigint NOT NULL,
  `replaces_quiz_id` bigint DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT',
  `published_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `quizzes`
--

INSERT INTO `quizzes` (`id`, `topic_id`, `replaces_quiz_id`, `title`, `status`, `published_at`) VALUES
(1, 1, NULL, 'Ôn từ vựng: Đời sống hằng ngày', 'PUBLISHED', '2026-11-07 09:53:37.979');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_answers`
--

CREATE TABLE `quiz_answers` (
  `attempt_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `question_id` bigint NOT NULL,
  `quiz_id` bigint NOT NULL,
  `selected_key` char(1) DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `quiz_answers`
--

-- User data omitted for public distribution: quiz_answers.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `attempt_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` bigint NOT NULL,
  `quiz_id` bigint NOT NULL,
  `request_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `correct_count` int NOT NULL,
  `total_count` int NOT NULL,
  `score` decimal(4,2) NOT NULL,
  `submitted_at` datetime(3) NOT NULL DEFAULT (utc_timestamp(3))
) ;

--
-- Đang đổ dữ liệu cho bảng `quiz_attempts`
--

-- User data omitted for public distribution: quiz_attempts.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` bigint NOT NULL,
  `quiz_id` bigint NOT NULL,
  `position` int NOT NULL,
  `prompt` text NOT NULL,
  `option_a` varchar(500) NOT NULL,
  `option_b` varchar(500) NOT NULL,
  `option_c` varchar(500) NOT NULL,
  `option_d` varchar(500) NOT NULL,
  `correct_key` char(1) NOT NULL,
  `explanation` text
) ;

--
-- Đang đổ dữ liệu cho bảng `quiz_questions`
--

INSERT INTO `quiz_questions` (`id`, `quiz_id`, `position`, `prompt`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_key`, `explanation`) VALUES
(1, 1, 1, 'Trong câu “I worked hard to achieve my goal”, “achieve” có nghĩa là gì?', 'luyện tập', 'đạt được', 'cải thiện', 'đặt ra', 'B', 'Achieve nghĩa là đạt được. Achieve my goal là đạt được mục tiêu của mình.'),
(2, 1, 2, 'Điền từ thích hợp: “She felt ___ before the interview because she was well prepared.”', 'tired', 'surprised', 'confident', 'confused', 'C', 'Confident nghĩa là tự tin. Cô ấy tự tin vì đã chuẩn bị kỹ.'),
(3, 1, 3, 'Từ nào có nghĩa là “thói quen”?', 'habit', 'goal', 'schedule', 'mistake', 'A', 'Habit là thói quen, tức một việc bạn thường làm.'),
(4, 1, 4, 'Điền từ thích hợp: “I ___ speaking English every day to prepare for my oral exam.”', 'forget', 'avoid', 'finish', 'practice', 'D', 'Practice speaking English nghĩa là luyện nói tiếng Anh.'),
(5, 1, 5, 'Trong câu “Reading every day can improve your vocabulary”, “improve” có nghĩa là gì?', 'ghi lại', 'cải thiện', 'kiểm tra', 'quên đi', 'B', 'Improve your vocabulary nghĩa là cải thiện vốn từ vựng của bạn.'),
(6, 1, 6, 'Điền từ thích hợp: “My ___ is to read one English book this month.”', 'goal', 'habit', 'break', 'excuse', 'A', 'Goal nghĩa là mục tiêu. Đọc một cuốn sách tiếng Anh trong tháng là mục tiêu của người nói.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `refresh_tokens`
--

CREATE TABLE `refresh_tokens` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `token_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `token_version` bigint NOT NULL,
  `expires_at` datetime(3) NOT NULL,
  `created_at` datetime(3) NOT NULL,
  `consumed_at` datetime(3) DEFAULT NULL,
  `revoked_at` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `refresh_tokens`
--

-- User data omitted for public distribution: refresh_tokens.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stories`
--

CREATE TABLE `stories` (
  `id` bigint NOT NULL,
  `topic_id` bigint NOT NULL,
  `replaces_story_id` bigint DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `body_template` text NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT',
  `sentence_count` int NOT NULL,
  `ever_published` tinyint(1) NOT NULL DEFAULT '0'
) ;

--
-- Đang đổ dữ liệu cho bảng `stories`
--

INSERT INTO `stories` (`id`, `topic_id`, `replaces_story_id`, `title`, `body_template`, `status`, `sentence_count`, `ever_published`) VALUES
(1, 1, NULL, 'Ten Minutes a Day', 'Mai wanted to speak English at her school club.\nHer first {{1}} was to introduce herself without reading from her notes.\nShe built a {{2}} of reading one short paragraph every morning.\nAfter breakfast, she {{3}} saying the new words aloud.\nHer brother listened while he washed the dishes.\nHe showed her how to {{4}} her pronunciation by listening to a recording.\nOn Friday, Mai felt {{5}} enough to put her notes away.\nShe took a deep breath before she spoke.\nA new member asked her a question about her favorite book.\nMai answered in English and smiled on her way back to her seat.', 'PUBLISHED', 10, 1),
(2, 3, NULL, 'A Weekend in George Town', 'Linh flew to Malaysia with her cousin on Friday morning.\nThey kept each {{1}} in a small bag that Linh carried.\nAt the airport, they waited for their {{2}} by the belt.\nTheir {{3}} was George Town, across the bridge from the mainland.\nThey bought two bus {{4}} and found seats by the window.\nThe {{5}} took about an hour.\nAfter checking in, they {{6}} the streets near their hotel.\nLinh stopped to take a picture of a blue house.\nHer cousin asked a shopkeeper where to find breakfast the next morning.\nThey marked the shop on their map before walking back to the hotel.', 'PUBLISHED', 10, 1),
(3, 3, 2, 'A Weekend in George Town', 'Linh flew to Malaysia with her cousin on Friday morning.\nThey kept each {{1}} in a small bag that Linh carried.\nAt the airport, they waited for their {{2}} by the belt.\nTheir {{3}} was George Town, across the bridge from the mainland.\nThey bought two bus {{4}} and found seats by the window.\nThe {{5}} took about an hour.\nAfter checking in, they {{6}} the streets near their hotel.\nLinh stopped to take a picture of a blue house.\nHer cousin asked a shopkeeper where to find breakfast the next morning.\nThey marked the shop on their map before walking back to the hotel.', 'DRAFT', 10, 0),
(4, 1, 1, 'Ten Minutes a Day', 'Mai wanted to speak English at her school club.\nHer first {{1}} was to introduce herself without reading from her notes.\nShe built a {{2}} of reading one short paragraph every morning.\nAfter breakfast, she {{3}} saying the new words aloud.\nHer brother listened while he washed the dishes.\nHe showed her how to {{4}} her pronunciation by listening to a recording.\nOn Friday, Mai felt {{5}} enough to put her notes away.\nShe took a deep breath before she spoke.\nA new member asked her a question about her favorite book.\nMai answered in English and smiled on her way back to her seat.', 'DRAFT', 10, 0),
(5, 2, NULL, 'Lan\'s First App', 'Lan wanted to build an app for her school.\nShe asked a {{1}} to help her get started.\nThey installed the {{2}} on her computer.\nBefore writing any code, they checked the {{3}}.\nEverything worked well, so they began their project.\nLan designed a simple screen for students.\nHer friend created a {{4}} to store their lessons.\nThey connected the computer to the school {{5}}.\nThen Lan tested the app on a small {{6}}.\nAt first, one button did not work.\nThey fixed the problem and tested the app again.\nThe next morning, Lan showed the finished app to her class.', 'PUBLISHED', 12, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `story_answers`
--

CREATE TABLE `story_answers` (
  `attempt_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `keyword_id` bigint NOT NULL,
  `story_id` bigint NOT NULL,
  `submitted_text` varchar(120) DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `story_answers`
--

-- User data omitted for public distribution: story_answers.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `story_attempts`
--

CREATE TABLE `story_attempts` (
  `attempt_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `user_id` bigint NOT NULL,
  `story_id` bigint NOT NULL,
  `mode` varchar(4) NOT NULL,
  `request_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `correct_count` int NOT NULL,
  `total_count` int NOT NULL,
  `score` decimal(4,2) NOT NULL,
  `submitted_at` datetime(3) NOT NULL DEFAULT (utc_timestamp(3))
) ;

--
-- Đang đổ dữ liệu cho bảng `story_attempts`
--

-- User data omitted for public distribution: story_attempts.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `story_keywords`
--

CREATE TABLE `story_keywords` (
  `id` bigint NOT NULL,
  `story_id` bigint NOT NULL,
  `topic_id` bigint NOT NULL,
  `vocabulary_id` bigint NOT NULL,
  `blank_number` int NOT NULL,
  `answer_form` varchar(120) NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `story_keywords`
--

INSERT INTO `story_keywords` (`id`, `story_id`, `topic_id`, `vocabulary_id`, `blank_number`, `answer_form`) VALUES
(1, 1, 1, 106, 1, 'goal'),
(2, 1, 1, 103, 2, 'habit'),
(3, 1, 1, 104, 3, 'practiced'),
(4, 1, 1, 105, 4, 'improve'),
(5, 1, 1, 102, 5, 'confident'),
(6, 2, 3, 304, 1, 'passport'),
(7, 2, 3, 303, 2, 'luggage'),
(8, 2, 3, 302, 3, 'destination'),
(9, 2, 3, 306, 4, 'tickets'),
(10, 2, 3, 301, 5, 'journey'),
(11, 2, 3, 305, 6, 'explored'),
(12, 3, 3, 304, 1, 'passport'),
(13, 3, 3, 303, 2, 'luggage'),
(14, 3, 3, 302, 3, 'destination'),
(15, 3, 3, 306, 4, 'tickets'),
(16, 3, 3, 301, 5, 'journey'),
(17, 3, 3, 305, 6, 'explored'),
(18, 4, 1, 106, 1, 'goal'),
(19, 4, 1, 103, 2, 'habit'),
(20, 4, 1, 104, 3, 'practiced'),
(21, 4, 1, 105, 4, 'improve'),
(22, 4, 1, 102, 5, 'confident'),
(23, 5, 2, 205, 1, 'developer'),
(24, 5, 2, 201, 2, 'software'),
(25, 5, 2, 202, 3, 'hardware'),
(26, 5, 2, 203, 4, 'database'),
(27, 5, 2, 204, 5, 'network'),
(28, 5, 2, 206, 6, 'device');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `streak_freeze_uses`
--

CREATE TABLE `streak_freeze_uses` (
  `user_id` bigint NOT NULL,
  `protected_date` date NOT NULL,
  `purchase_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `topics`
--

CREATE TABLE `topics` (
  `id` bigint NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text,
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT'
) ;

--
-- Đang đổ dữ liệu cho bảng `topics`
--

INSERT INTO `topics` (`id`, `name`, `description`, `status`) VALUES
(1, 'Đời sống hằng ngày', 'Những từ nhỏ, dùng trong mọi cuộc trò chuyện.', 'PUBLISHED'),
(2, 'Công nghệ thông tin', 'Từ vựng quen thuộc trong thế giới công nghệ.', 'PUBLISHED'),
(3, 'Du lịch và khám phá', 'Tự tin hơn trên mỗi hành trình.', 'PUBLISHED'),
(90, 'Chủ đề nháp', NULL, 'DRAFT'),
(91, 'Chủ đề đã ẩn', NULL, 'HIDDEN');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `role` varchar(10) NOT NULL DEFAULT 'USER',
  `created_at` datetime(3) NOT NULL DEFAULT (utc_timestamp(3)),
  `token_version` bigint NOT NULL DEFAULT '0'
) ;

--
-- Đang đổ dữ liệu cho bảng `users`
--

-- User data omitted for public distribution: users.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_avatars`
--

CREATE TABLE `user_avatars` (
  `user_id` bigint NOT NULL,
  `jpeg` blob NOT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `user_avatars`
--

-- User data omitted for public distribution: user_avatars.
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_badges`
--

CREATE TABLE `user_badges` (
  `user_id` bigint NOT NULL,
  `badge_code` varchar(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `earned_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vocabulary`
--

CREATE TABLE `vocabulary` (
  `id` bigint NOT NULL,
  `topic_id` bigint NOT NULL,
  `word` varchar(120) NOT NULL,
  `phonetic` varchar(120) NOT NULL,
  `meaning_vi` varchar(500) NOT NULL,
  `example_en` text NOT NULL,
  `example_vi` text,
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT'
) ;

--
-- Đang đổ dữ liệu cho bảng `vocabulary`
--

INSERT INTO `vocabulary` (`id`, `topic_id`, `word`, `phonetic`, `meaning_vi`, `example_en`, `example_vi`, `status`) VALUES
(101, 1, 'achieve', '/əˈtʃiːv/', 'đạt được', 'She worked hard to achieve her goal.', 'Cô ấy chăm chỉ để đạt mục tiêu.', 'PUBLISHED'),
(102, 1, 'confident', '/ˈkɒnfɪdənt/', 'tự tin', 'I feel confident today.', 'Hôm nay tôi thấy tự tin.', 'PUBLISHED'),
(103, 1, 'habit', '/ˈhæbɪt/', 'thói quen', 'Reading is a good habit.', 'Đọc sách là một thói quen tốt.', 'PUBLISHED'),
(104, 1, 'practice', '/ˈpræktɪs/', 'luyện tập', 'We practice English every day.', 'Chúng tôi luyện tiếng Anh mỗi ngày.', 'PUBLISHED'),
(105, 1, 'improve', '/ɪmˈpruːv/', 'cải thiện', 'I want to improve my English.', 'Tôi muốn cải thiện tiếng Anh.', 'PUBLISHED'),
(106, 1, 'goal', '/ɡəʊl/', 'mục tiêu', 'My goal is to read a book in English.', 'Mục tiêu của tôi là đọc một cuốn sách tiếng Anh.', 'PUBLISHED'),
(201, 2, 'software', '/ˈsɒftweə/', 'phần mềm', 'This software is easy to use.', 'Phần mềm này dễ sử dụng.', 'PUBLISHED'),
(202, 2, 'hardware', '/ˈhɑːdweə/', 'phần cứng', 'We need new hardware.', 'Chúng tôi cần phần cứng mới.', 'PUBLISHED'),
(203, 2, 'database', '/ˈdeɪtəbeɪs/', 'cơ sở dữ liệu', 'The database stores vocabulary.', 'Cơ sở dữ liệu lưu từ vựng.', 'PUBLISHED'),
(204, 2, 'network', '/ˈnetwɜːk/', 'mạng', 'The network is slow today.', 'Hôm nay mạng chậm.', 'PUBLISHED'),
(205, 2, 'developer', '/dɪˈveləpə/', 'lập trình viên', 'She is a software developer.', 'Cô ấy là lập trình viên phần mềm.', 'PUBLISHED'),
(206, 2, 'device', '/dɪˈvaɪs/', 'thiết bị', 'Connect your device to the computer.', 'Kết nối thiết bị với máy tính.', 'PUBLISHED'),
(301, 3, 'journey', '/ˈdʒɜːni/', 'hành trình', 'Our journey starts tomorrow.', 'Hành trình của chúng tôi bắt đầu ngày mai.', 'PUBLISHED'),
(302, 3, 'destination', '/ˌdestɪˈneɪʃən/', 'điểm đến', 'Da Nang is our destination.', 'Đà Nẵng là điểm đến của chúng tôi.', 'PUBLISHED'),
(303, 3, 'luggage', '/ˈlʌɡɪdʒ/', 'hành lý', 'Please check your luggage.', 'Vui lòng kiểm tra hành lý.', 'PUBLISHED'),
(304, 3, 'passport', '/ˈpɑːspɔːt/', 'hộ chiếu', 'Keep your passport safe.', 'Hãy giữ hộ chiếu cẩn thận.', 'PUBLISHED'),
(305, 3, 'explore', '/ɪkˈsplɔː/', 'khám phá', 'We explore the old town.', 'Chúng tôi khám phá phố cổ.', 'PUBLISHED'),
(306, 3, 'ticket', '/ˈtɪkɪt/', 'vé', 'I bought a train ticket.', NULL, 'PUBLISHED'),
(901, 1, 'draft', '/drɑːft/', 'bản nháp', 'This is a draft.', NULL, 'DRAFT'),
(902, 1, 'hidden', '/ˈhɪdn/', 'đã ẩn', 'The word is hidden.', NULL, 'HIDDEN');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `daily_flashcard_sessions`
--
ALTER TABLE `daily_flashcard_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `topic_id` (`topic_id`);

--
-- Chỉ mục cho bảng `daily_plans`
--
ALTER TABLE `daily_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_daily_plan_date` (`user_id`,`plan_date`),
  ADD UNIQUE KEY `uq_daily_plan_owner` (`user_id`,`id`);

--
-- Chỉ mục cho bảng `daily_study_sessions`
--
ALTER TABLE `daily_study_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_daily_study_active_owner` (`active_owner`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `daily_tasks`
--
ALTER TABLE `daily_tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_daily_task_slot` (`plan_id`,`slot_number`);

--
-- Chỉ mục cho bảng `flyway_schema_history`
--
ALTER TABLE `flyway_schema_history`
  ADD PRIMARY KEY (`installed_rank`),
  ADD KEY `flyway_schema_history_s_idx` (`success`);

--
-- Chỉ mục cho bảng `learning_settings`
--
ALTER TABLE `learning_settings`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `notebook_ai_words`
--
ALTER TABLE `notebook_ai_words`
  ADD PRIMARY KEY (`user_id`,`normalized_word`);

--
-- Chỉ mục cho bảng `notebook_entries`
--
ALTER TABLE `notebook_entries`
  ADD PRIMARY KEY (`user_id`,`vocabulary_id`),
  ADD KEY `ix_notebook_vocabulary` (`vocabulary_id`);

--
-- Chỉ mục cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`user_id`);

--
-- Chỉ mục cho bảng `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_point_source` (`user_id`,`reason`,`source_type`,`source_id`),
  ADD UNIQUE KEY `uq_point_owner_id` (`user_id`,`id`),
  ADD UNIQUE KEY `uq_point_event` (`user_id`,`event_type`,`event_id`),
  ADD KEY `user_id` (`user_id`,`plan_id`);

--
-- Chỉ mục cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_quizzes_replaces` (`replaces_quiz_id`),
  ADD KEY `ix_quizzes_topic_status` (`topic_id`,`status`);

--
-- Chỉ mục cho bảng `quiz_answers`
--
ALTER TABLE `quiz_answers`
  ADD PRIMARY KEY (`attempt_id`,`question_id`),
  ADD KEY `fk_quiz_answers_attempt` (`quiz_id`,`attempt_id`),
  ADD KEY `fk_quiz_answers_question` (`quiz_id`,`question_id`);

--
-- Chỉ mục cho bảng `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD UNIQUE KEY `uq_quiz_attempts_quiz_attempt` (`quiz_id`,`attempt_id`),
  ADD KEY `ix_quiz_attempts_user_time` (`user_id`,`submitted_at`,`attempt_id`);

--
-- Chỉ mục cho bảng `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_quiz_questions_position` (`quiz_id`,`position`),
  ADD UNIQUE KEY `uq_quiz_questions_quiz_id` (`quiz_id`,`id`);

--
-- Chỉ mục cho bảng `refresh_tokens`
--
ALTER TABLE `refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_refresh_token_hash` (`token_hash`),
  ADD KEY `ix_refresh_user` (`user_id`),
  ADD KEY `ix_refresh_expiry` (`expires_at`);

--
-- Chỉ mục cho bảng `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_stories_topic_id` (`topic_id`,`id`),
  ADD UNIQUE KEY `uq_stories_replaces` (`replaces_story_id`),
  ADD KEY `ix_stories_topic_status` (`topic_id`,`status`),
  ADD KEY `fk_stories_previous` (`topic_id`,`replaces_story_id`);

--
-- Chỉ mục cho bảng `story_answers`
--
ALTER TABLE `story_answers`
  ADD PRIMARY KEY (`attempt_id`,`keyword_id`),
  ADD KEY `fk_story_answers_attempt` (`story_id`,`attempt_id`),
  ADD KEY `fk_story_answers_keyword` (`story_id`,`keyword_id`);

--
-- Chỉ mục cho bảng `story_attempts`
--
ALTER TABLE `story_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD UNIQUE KEY `uq_story_attempts_story_attempt` (`story_id`,`attempt_id`),
  ADD KEY `ix_story_attempts_user_time` (`user_id`,`submitted_at`,`attempt_id`);

--
-- Chỉ mục cho bảng `story_keywords`
--
ALTER TABLE `story_keywords`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_story_keywords_position` (`story_id`,`blank_number`),
  ADD UNIQUE KEY `uq_story_keywords_story_id` (`story_id`,`id`),
  ADD KEY `fk_story_keywords_story` (`topic_id`,`story_id`),
  ADD KEY `fk_story_keywords_vocabulary` (`topic_id`,`vocabulary_id`);

--
-- Chỉ mục cho bảng `streak_freeze_uses`
--
ALTER TABLE `streak_freeze_uses`
  ADD PRIMARY KEY (`user_id`,`protected_date`),
  ADD UNIQUE KEY `uq_freeze_purchase` (`purchase_id`),
  ADD KEY `fk_freeze_purchase` (`user_id`,`purchase_id`);

--
-- Chỉ mục cho bảng `topics`
--
ALTER TABLE `topics`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`);

--
-- Chỉ mục cho bảng `user_avatars`
--
ALTER TABLE `user_avatars`
  ADD PRIMARY KEY (`user_id`);

--
-- Chỉ mục cho bảng `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`user_id`,`badge_code`);

--
-- Chỉ mục cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vocabulary_topic_id` (`topic_id`,`id`),
  ADD KEY `ix_vocabulary_topic_status` (`topic_id`,`status`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `daily_plans`
--
ALTER TABLE `daily_plans`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `daily_tasks`
--
ALTER TABLE `daily_tasks`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `point_transactions`
--
ALTER TABLE `point_transactions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `refresh_tokens`
--
ALTER TABLE `refresh_tokens`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT cho bảng `stories`
--
ALTER TABLE `stories`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `story_keywords`
--
ALTER TABLE `story_keywords`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `topics`
--
ALTER TABLE `topics`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- Ràng buộc đối với các bảng kết xuất
--

--
-- Ràng buộc cho bảng `daily_flashcard_sessions`
--
ALTER TABLE `daily_flashcard_sessions`
  ADD CONSTRAINT `daily_flashcard_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `daily_flashcard_sessions_ibfk_2` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`);

--
-- Ràng buộc cho bảng `daily_plans`
--
ALTER TABLE `daily_plans`
  ADD CONSTRAINT `daily_plans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ràng buộc cho bảng `daily_study_sessions`
--
ALTER TABLE `daily_study_sessions`
  ADD CONSTRAINT `daily_study_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ràng buộc cho bảng `daily_tasks`
--
ALTER TABLE `daily_tasks`
  ADD CONSTRAINT `daily_tasks_ibfk_1` FOREIGN KEY (`plan_id`) REFERENCES `daily_plans` (`id`);

--
-- Ràng buộc cho bảng `notebook_ai_words`
--
ALTER TABLE `notebook_ai_words`
  ADD CONSTRAINT `fk_notebook_ai_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `notebook_entries`
--
ALTER TABLE `notebook_entries`
  ADD CONSTRAINT `fk_notebook_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_notebook_vocabulary` FOREIGN KEY (`vocabulary_id`) REFERENCES `vocabulary` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `fk_reset_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD CONSTRAINT `fk_point_owner` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `point_transactions_ibfk_1` FOREIGN KEY (`user_id`,`plan_id`) REFERENCES `daily_plans` (`user_id`, `id`);

--
-- Ràng buộc cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `fk_quizzes_previous` FOREIGN KEY (`replaces_quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_quizzes_topic` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `quiz_answers`
--
ALTER TABLE `quiz_answers`
  ADD CONSTRAINT `fk_quiz_answers_attempt` FOREIGN KEY (`quiz_id`,`attempt_id`) REFERENCES `quiz_attempts` (`quiz_id`, `attempt_id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_quiz_answers_question` FOREIGN KEY (`quiz_id`,`question_id`) REFERENCES `quiz_questions` (`quiz_id`, `id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `fk_quiz_attempts_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_quiz_attempts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `fk_quiz_questions_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `refresh_tokens`
--
ALTER TABLE `refresh_tokens`
  ADD CONSTRAINT `fk_refresh_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `stories`
--
ALTER TABLE `stories`
  ADD CONSTRAINT `fk_stories_previous` FOREIGN KEY (`topic_id`,`replaces_story_id`) REFERENCES `stories` (`topic_id`, `id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_stories_topic` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `story_answers`
--
ALTER TABLE `story_answers`
  ADD CONSTRAINT `fk_story_answers_attempt` FOREIGN KEY (`story_id`,`attempt_id`) REFERENCES `story_attempts` (`story_id`, `attempt_id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_story_answers_keyword` FOREIGN KEY (`story_id`,`keyword_id`) REFERENCES `story_keywords` (`story_id`, `id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `story_attempts`
--
ALTER TABLE `story_attempts`
  ADD CONSTRAINT `fk_story_attempts_story` FOREIGN KEY (`story_id`) REFERENCES `stories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_story_attempts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `story_keywords`
--
ALTER TABLE `story_keywords`
  ADD CONSTRAINT `fk_story_keywords_story` FOREIGN KEY (`topic_id`,`story_id`) REFERENCES `stories` (`topic_id`, `id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_story_keywords_vocabulary` FOREIGN KEY (`topic_id`,`vocabulary_id`) REFERENCES `vocabulary` (`topic_id`, `id`) ON DELETE RESTRICT;

--
-- Ràng buộc cho bảng `streak_freeze_uses`
--
ALTER TABLE `streak_freeze_uses`
  ADD CONSTRAINT `fk_freeze_purchase` FOREIGN KEY (`user_id`,`purchase_id`) REFERENCES `point_transactions` (`user_id`, `id`);

--
-- Ràng buộc cho bảng `user_avatars`
--
ALTER TABLE `user_avatars`
  ADD CONSTRAINT `fk_user_avatars_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ràng buộc cho bảng `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `fk_badge_owner` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ràng buộc cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  ADD CONSTRAINT `fk_vocabulary_topic` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
