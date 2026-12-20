-- Public copy: personal records, authentication tokens and learning history omitted.
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:8889
-- Thời gian đã tạo: Th12 20, 2026 lúc 09:19 AM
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
(15, '15', 'learning settings', 'SQL', 'V15__learning_settings.sql', 1254792300, 'english_dev', '2026-11-26 17:25:59', 137, 1),
(16, '16', 'vocabulary import', 'SQL', 'V16__vocabulary_import.sql', 776364807, 'english_dev', '2026-12-06 14:45:00', 64, 1),
(17, '17', 'story translation', 'SQL', 'V17__story_translation.sql', -183507961, 'english_dev', '2026-12-07 07:00:06', 170, 1),
(18, '18', 'demo story translations', 'SQL', 'V18__demo_story_translations.sql', 1168111987, 'english_dev', '2026-12-07 07:00:07', 5, 1),
(19, '19', 'content deletion', 'SQL', 'V19__content_deletion.sql', 1672786647, 'english_dev', '2026-12-07 07:34:00', 295, 1),
(20, '20', 'quiz review order', 'SQL', 'V20__quiz_review_order.sql', 1196211861, 'english_dev', '2026-12-09 12:52:42', 136, 1);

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
  `published_at` datetime(3) DEFAULT NULL,
  `deleted_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `quizzes`
--

INSERT INTO `quizzes` (`id`, `topic_id`, `replaces_quiz_id`, `title`, `status`, `published_at`, `deleted_at`) VALUES
(1, 1, NULL, 'Ôn từ vựng: Đời sống hằng ngày', 'PUBLISHED', '2026-11-07 09:53:37.979', NULL),
(12, 1, NULL, 'Học tiếng Anh', 'HIDDEN', '2026-12-07 06:09:15.530', '2026-12-07 15:56:44.198'),
(13, 1, NULL, 'Mục tiêu và phát triển bản thân', 'HIDDEN', '2026-12-07 06:09:14.020', '2026-12-07 15:56:42.626'),
(15, 3, NULL, 'Du Lịch', 'HIDDEN', '2026-12-07 07:11:33.603', '2026-12-07 10:38:23.945'),
(16, 3, NULL, 'Từ vựng du lịch', 'HIDDEN', '2026-12-07 07:13:29.429', '2026-12-07 07:37:12.226'),
(17, 3, 16, 'Từ vựng du lịch', 'HIDDEN', '2026-12-07 07:25:28.789', '2026-12-07 10:38:16.389'),
(18, 3, NULL, 'Hành lý và Giấy tờ Du lịch', 'HIDDEN', '2026-12-07 10:39:32.857', '2026-12-07 15:56:41.478'),
(22, 3, NULL, 'Từ vựng Du lịch', 'HIDDEN', '2026-12-07 11:23:02.132', '2026-12-07 15:56:39.513'),
(23, 3, NULL, 'Từ vựng du lịch', 'HIDDEN', '2026-12-07 15:57:23.960', '2026-12-07 16:10:13.393'),
(24, 3, NULL, 'Du lịch và Chuyến đi', 'PUBLISHED', '2026-12-07 16:10:04.878', NULL),
(25, 3, NULL, 'Du lịch và địa điểm', 'PUBLISHED', '2026-12-07 16:10:32.192', NULL),
(26, 3, NULL, 'Travel', 'PUBLISHED', '2026-12-07 16:12:11.337', NULL),
(27, 3, NULL, 'Hành lý và Nước Pháp', 'PUBLISHED', '2026-12-09 12:31:17.424', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_answers`
--

CREATE TABLE `quiz_answers` (
  `attempt_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `question_id` bigint NOT NULL,
  `quiz_id` bigint NOT NULL,
  `selected_key` char(1) DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `display_position` int DEFAULT NULL,
  `option_order` char(4) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL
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
(6, 1, 6, 'Điền từ thích hợp: “My ___ is to read one English book this month.”', 'goal', 'habit', 'break', 'excuse', 'A', 'Goal nghĩa là mục tiêu. Đọc một cuốn sách tiếng Anh trong tháng là mục tiêu của người nói.'),
(37, 12, 1, '“confident” có nghĩa là gì?', 'đạt được', 'luyện tập', 'tự tin', 'mục tiêu', 'C', 'confident có nghĩa là “tự tin”.'),
(38, 12, 2, 'We need to ___ speaking English with friends to become fluent.', 'practice', 'confident', 'goal', 'improve', 'A', 'Dùng \'practice\' để chỉ hành động luyện tập tiếng Anh thường xuyên nhằm giỏi hơn.'),
(39, 12, 3, '“achieve” có nghĩa là gì?', 'luyện tập', 'cải thiện', 'tự tin', 'đạt được', 'D', 'achieve có nghĩa là “đạt được”.'),
(40, 12, 4, 'I want to ___ my English skills by studying hard every day.', 'practice', 'confident', 'achieve', 'improve', 'D', 'Dùng \'improve\' để diễn tả mong muốn nâng cao, cải thiện kỹ năng tiếng Anh của bản thân.'),
(41, 12, 5, 'My main ___ for this year is to read ten books in English.', 'improve', 'goal', 'achieve', 'practice', 'B', 'Dùng \'goal\' để chỉ mục tiêu đọc sách tiếng Anh mà bản thân muốn hoàn thành.'),
(42, 12, 6, '“habit” có nghĩa là gì?', 'cải thiện', 'đạt được', 'thói quen', 'mục tiêu', 'C', 'habit có nghĩa là “thói quen”.'),
(49, 13, 1, 'Reading books every night is a healthy ___.', 'practice', 'habit', 'confident', 'achieve', 'B', 'Dùng \'habit\' để chỉ một thói quen tốt cần duy trì.'),
(50, 13, 2, '“practice” có nghĩa là gì?', 'luyện tập', 'đạt được', 'tự tin', 'cải thiện', 'A', 'practice có nghĩa là “luyện tập”.'),
(51, 13, 3, 'I practice every day to ___ my English skills.', 'improve', 'habit', 'confident', 'achieve', 'A', 'Dùng \'improve\' để chỉ hành động làm cho kỹ năng tiếng Anh tốt hơn.'),
(52, 13, 4, '“goal” có nghĩa là gì?', 'mục tiêu', 'luyện tập', 'cải thiện', 'thói quen', 'A', 'goal có nghĩa là “mục tiêu”.'),
(53, 13, 5, 'She worked hard to ___ her personal goal.', 'achieve', 'confident', 'goal', 'practice', 'A', 'Dùng \'achieve\' để chỉ việc hoàn thành được mục tiêu đặt ra.'),
(54, 13, 6, '“confident” có nghĩa là gì?', 'cải thiện', 'luyện tập', 'mục tiêu', 'tự tin', 'D', 'confident có nghĩa là “tự tin”.'),
(73, 15, 1, 'We want to ___ the city on foot tomorrow.', 'luggage', 'ticket', 'explore', 'passport', 'C', 'Explore nghĩa là khám phá một địa điểm mới.'),
(74, 15, 2, 'I need to buy a train ___ to travel to Hanoi.', 'luggage', 'destination', 'explore', 'ticket', 'D', 'Ticket dùng để chỉ vé máy bay hoặc tàu xe.'),
(75, 15, 3, 'Please weigh your ___ before boarding the flight.', 'journey', 'ticket', 'explore', 'luggage', 'D', 'Luggage chỉ hành lý mang theo khi đi du lịch.'),
(76, 15, 4, '“destination” có nghĩa là gì?', 'điểm đến', 'hộ chiếu', 'hành trình', 'hành lý', 'A', 'destination có nghĩa là “điểm đến”.'),
(77, 15, 5, '“passport” có nghĩa là gì?', 'hộ chiếu', 'khám phá', 'hành lý', 'vé', 'A', 'passport có nghĩa là “hộ chiếu”.'),
(78, 15, 6, '“journey” có nghĩa là gì?', 'hộ chiếu', 'khám phá', 'vé', 'hành trình', 'D', 'journey có nghĩa là “hành trình”.'),
(85, 16, 1, '“explore” có nghĩa là gì?', 'vé', 'hộ chiếu', 'khám phá', 'hành trình', 'C', 'explore có nghĩa là “khám phá”.'),
(86, 16, 2, 'Phu Quoc is a popular tourist ___ for summer holidays.', 'destination', 'luggage', 'journey', 'explore', 'A', 'destination nghĩa là điểm đến, nơi mà chuyến đi hướng tới.'),
(87, 16, 3, '“ticket” có nghĩa là gì?', 'điểm đến', 'vé', 'hành lý', 'hộ chiếu', 'B', 'ticket có nghĩa là “vé”.'),
(88, 16, 4, '“passport” có nghĩa là gì?', 'hành lý', 'hộ chiếu', 'hành trình', 'điểm đến', 'B', 'passport có nghĩa là “hộ chiếu”.'),
(89, 16, 5, 'The long train ___ across the country took two days.', 'ticket', 'explore', 'journey', 'destination', 'C', 'journey nghĩa là hành trình, chuyến đi dài ngày.'),
(90, 16, 6, 'Passengers must weigh their ___ before boarding the plane.', 'luggage', 'journey', 'explore', 'passport', 'A', 'luggage nghĩa là hành lý mang theo khi đi du lịch.'),
(91, 17, 1, '“explore” có nghĩa là gì?', 'vé', 'hộ chiếu', 'khám phá', 'hành trình', 'C', 'explore có nghĩa là “khám phá”.'),
(92, 17, 2, 'Phu Quoc is a popular tourist ___ for summer holidays.', 'destination', 'luggage', 'journey', 'explore', 'A', 'destination nghĩa là điểm đến, nơi mà chuyến đi hướng tới.'),
(93, 17, 3, '“ticket” có nghĩa là gì?', 'điểm đến', 'vé', 'hành lý', 'hộ chiếu', 'B', 'ticket có nghĩa là “vé”.'),
(94, 17, 4, '“passport” có nghĩa là gì?', 'hành lý', 'hộ chiếu', 'hành trình', 'điểm đến', 'B', 'passport có nghĩa là “hộ chiếu”.'),
(95, 17, 5, 'The long train ___ across the country took two days.', 'ticket', 'explore', 'journey', 'destination', 'C', 'journey nghĩa là hành trình, chuyến đi dài ngày.'),
(96, 17, 6, 'Passengers must weigh their ___ before boarding the plane.', 'luggage', 'journey', 'explore', 'passport', 'A', 'luggage nghĩa là hành lý mang theo khi đi du lịch.'),
(103, 18, 1, 'Please show your ___ to the officer at the immigration desk.', 'destination', 'ticket', 'passport', 'journey', 'C', 'Dùng từ passport (hộ chiếu) vì cần xuất trình cho nhân viên tại bàn làm thủ tục xuất nhập cảnh.'),
(104, 18, 2, '“explore” có nghĩa là gì?', 'hành trình', 'điểm đến', 'hộ chiếu', 'khám phá', 'D', 'explore có nghĩa là “khám phá”.'),
(105, 18, 3, '“journey” có nghĩa là gì?', 'điểm đến', 'hành lý', 'hành trình', 'khám phá', 'C', 'journey có nghĩa là “hành trình”.'),
(106, 18, 4, 'I need to buy a train ___ to travel to Hanoi tomorrow.', 'luggage', 'passport', 'explore', 'ticket', 'D', 'Dùng từ ticket (vé) vì đây là vật dụng cần thiết để đi tàu hỏa.'),
(107, 18, 5, '“destination” có nghĩa là gì?', 'khám phá', 'điểm đến', 'hành lý', 'hộ chiếu', 'B', 'destination có nghĩa là “điểm đến”.'),
(108, 18, 6, 'Before boarding the plane, you must check your ___ at the counter.', 'destination', 'explore', 'luggage', 'ticket', 'C', 'Dùng từ luggage (hành lý) vì ngữ cảnh nhắc đến việc kiểm tra tại quầy trước khi lên máy bay.'),
(139, 22, 1, 'After a long flight across the ocean, Phu Quoc Island is our final ___.', 'ticket', 'explore', 'passport', 'destination', 'D', 'Dùng từ destination (điểm đến) vì ngữ cảnh chỉ nơi đến cuối cùng sau chuyến bay dài.'),
(140, 22, 2, '“journey” có nghĩa là gì?', 'khám phá', 'hành trình', 'hộ chiếu', 'vé', 'B', 'journey có nghĩa là “hành trình”.'),
(141, 22, 3, '“passport” có nghĩa là gì?', 'hành lý', 'hộ chiếu', 'điểm đến', 'khám phá', 'B', 'passport có nghĩa là “hộ chiếu”.'),
(142, 22, 4, 'When arriving in a new city, tourists love to walk around and ___ local streets.', 'explore', 'passport', 'journey', 'destination', 'A', 'Dùng từ explore (khám phá) vì ngữ cảnh chỉ hành động đi dạo để tìm hiểu các con phố ở thành phố mới.'),
(143, 22, 5, 'Before boarding the plane at the airport, please weigh your heavy ___.', 'explore', 'luggage', 'ticket', 'journey', 'B', 'Dùng từ luggage (hành lý) vì ngữ cảnh nhắc đến việc cân đồ đạc trước khi lên máy bay tại sân bay.'),
(144, 22, 6, '“ticket” có nghĩa là gì?', 'hành lý', 'khám phá', 'vé', 'điểm đến', 'C', 'ticket có nghĩa là “vé”.'),
(151, 23, 1, '“Africa” có nghĩa là gì?', 'khám phá', 'nước Pháp', 'khách sạn', 'châu Phi', 'D', 'Africa có nghĩa là “châu Phi”.'),
(152, 23, 2, '“east” có nghĩa là gì?', 'châu Phi', 'hộ chiếu', 'phía đông, hướng đông / ở phía đông hoặc hướng về phía đông / về phía đông', 'nước Pháp', 'C', 'east có nghĩa là “phía đông, hướng đông / ở phía đông hoặc hướng về phía đông / về phía đông”.'),
(153, 23, 3, 'We booked a comfortable room at a five-star ___ for our vacation.', 'explore', 'passport', 'hotel', 'Africa', 'C', 'Hotel có nghĩa là khách sạn, nơi lưu trú khi đi du lịch.'),
(154, 23, 4, 'Please show your ___ at the airport check-in counter before boarding the flight.', 'passport', 'east', 'hotel', 'France', 'A', 'Passport có nghĩa là hộ chiếu, là giấy tờ tùy thân cần thiết khi đi máy bay.'),
(155, 23, 5, 'Tourists love to ___ the historic streets of the old city on foot.', 'east', 'France', 'explore', 'Africa', 'C', 'Explore có nghĩa là khám phá, chỉ hành động tìm hiểu các địa điểm mới.'),
(156, 23, 6, '“France” có nghĩa là gì?', 'châu Phi', 'phía đông, hướng đông / ở phía đông hoặc hướng về phía đông / về phía đông', 'nước Pháp', 'khách sạn', 'C', 'France có nghĩa là “nước Pháp”.'),
(167, 24, 1, '“aeroplane” có nghĩa là gì?', 'hành lý', 'khám phá', 'hộ chiếu', 'máy bay', 'D', 'aeroplane có nghĩa là “máy bay”.'),
(168, 24, 2, 'We booked a luxury ___ near the city center for our weekend getaway.', 'Africa', 'hotel', 'holiday', 'luggage', 'B', 'Dùng từ \'hotel\' chỉ nơi lưu trú khi đi du lịch.'),
(169, 24, 3, 'Please place your heavy ___ on the scale at the check-in counter.', 'luggage', 'aeroplane', 'destination', 'explore', 'A', 'Dùng từ \'luggage\' chỉ các túi xách, vali mang theo khi đi lại.'),
(170, 24, 4, '“destination” có nghĩa là gì?', 'vé', 'khám phá', 'điểm đến', 'hộ chiếu', 'C', 'destination có nghĩa là “điểm đến”.'),
(171, 24, 5, '“arrive” có nghĩa là gì?', 'đến nơi, tới nơi / đến lúc, diễn ra', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'điểm đến', 'châu Phi', 'A', 'arrive có nghĩa là “đến nơi, tới nơi / đến lúc, diễn ra”.'),
(172, 24, 6, 'You must show your valid ___ at the immigration desk.', 'hotel', 'holiday', 'passport', 'destination', 'C', 'Dùng từ \'passport\' chỉ giấy tờ tùy thân quan trọng khi ra nước ngoài.'),
(173, 24, 7, '“explore” có nghĩa là gì?', 'khám phá', 'hộ chiếu', 'điểm đến', 'châu Phi', 'A', 'explore có nghĩa là “khám phá”.'),
(174, 24, 8, '“holiday” có nghĩa là gì?', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'châu Phi', 'điểm đến', 'máy bay', 'A', 'holiday có nghĩa là “kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát”.'),
(175, 24, 9, 'She forgot to buy a train ___ before boarding the express train to Hanoi.', 'holiday', 'luggage', 'ticket', 'Africa', 'C', 'Dùng từ \'ticket\' để chỉ giấy tờ cần thiết khi đi phương tiện công cộng.'),
(176, 24, 10, 'They are planning a wildlife safari trip to ___ next summer.', 'hotel', 'explore', 'Africa', 'luggage', 'C', 'Dùng từ \'Africa\' chỉ tên một châu lục lớn.'),
(182, 25, 1, '“passport” có nghĩa là gì?', 'điểm đến', 'nước Pháp', 'thuộc về nước Úc hoặc người Úc / người Úc', 'hộ chiếu', 'D', 'passport có nghĩa là “hộ chiếu”.'),
(183, 25, 2, '“Australian” có nghĩa là gì?', 'hộ chiếu', 'thuộc về nước Úc hoặc người Úc / người Úc', 'điểm đến', 'nước Pháp', 'B', 'Australian có nghĩa là “thuộc về nước Úc hoặc người Úc / người Úc”.'),
(184, 25, 3, '“Rome” có nghĩa là gì?', 'hộ chiếu', 'nước Pháp', 'điểm đến', 'Roma, thủ đô của Ý', 'D', 'Rome có nghĩa là “Roma, thủ đô của Ý”.'),
(185, 25, 4, 'After a long flight, we finally reached our holiday ___.', 'France', 'Rome', 'destination', 'passport', 'C', 'destination chỉ địa điểm cuối cùng mà chuyến đi hướng tới.'),
(186, 25, 5, 'Last year, we spent two wonderful weeks visiting historic cities in ___.', 'destination', 'passport', 'France', 'Australian', 'C', 'France là tên quốc gia châu Âu nổi tiếng với thủ đô Paris.'),
(201, 26, 1, 'We are planning a relaxing summer ___ by the beach.', 'arrive', 'luggage', 'holiday', 'destination', 'C', 'Dùng \'holiday\' để chỉ kỳ nghỉ thường niên của gia đình.'),
(202, 26, 2, '“arrive” có nghĩa là gì?', 'hộ chiếu', 'vé', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'đến nơi, tới nơi / đến lúc, diễn ra', 'D', 'arrive có nghĩa là “đến nơi, tới nơi / đến lúc, diễn ra”.'),
(203, 26, 3, 'Please show your train ___ to the conductor.', 'ticket', 'holiday', 'journey', 'passport', 'A', 'Dùng \'ticket\' vì đây là mảnh giấy cần thiết để lên tàu.'),
(204, 26, 4, 'Our long train ___ across the country took three days.', 'destination', 'journey', 'ticket', 'passport', 'B', 'Dùng \'journey\' để chỉ hành trình di chuyển dài ngày.'),
(205, 26, 5, '“luggage” có nghĩa là gì?', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'hộ chiếu', 'hành trình', 'hành lý', 'D', 'luggage có nghĩa là “hành lý”.'),
(206, 26, 6, '“destination” có nghĩa là gì?', 'hành trình', 'điểm đến', 'vé', 'hộ chiếu', 'B', 'destination có nghĩa là “điểm đến”.'),
(207, 26, 7, '“passport” có nghĩa là gì?', 'vé', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'hành trình', 'hộ chiếu', 'D', 'passport có nghĩa là “hộ chiếu”.'),
(212, 27, 1, 'Please check your ___ before boarding the flight.', 'destination', 'France', 'Australian', 'luggage', 'D', 'Dùng từ luggage để chỉ hành lý cần kiểm tra khi đi du lịch.'),
(213, 27, 2, '“destination” có nghĩa là gì?', 'điểm đến', 'nước Pháp', 'thuộc về nước Úc hoặc người Úc / người Úc', 'hành lý', 'A', 'destination có nghĩa là “điểm đến”.'),
(214, 27, 3, '“Australian” có nghĩa là gì?', 'hành lý', 'thuộc về nước Úc hoặc người Úc / người Úc', 'nước Pháp', 'điểm đến', 'B', 'Australian có nghĩa là “thuộc về nước Úc hoặc người Úc / người Úc”.'),
(215, 27, 4, 'They spent their summer vacation exploring historic cities in ___.', 'luggage', 'destination', 'Australian', 'France', 'D', 'Dùng tên quốc gia France để chỉ điểm đến là nước Pháp.');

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
  `ever_published` tinyint(1) NOT NULL DEFAULT '0',
  `translation_vi` text,
  `deleted_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `stories`
--

INSERT INTO `stories` (`id`, `topic_id`, `replaces_story_id`, `title`, `body_template`, `status`, `sentence_count`, `ever_published`, `translation_vi`, `deleted_at`) VALUES
(1, 1, NULL, 'Ten Minutes a Day', 'Mai wanted to speak English at her school club.\nHer first {{1}} was to introduce herself without reading from her notes.\nShe built a {{2}} of reading one short paragraph every morning.\nAfter breakfast, she {{3}} saying the new words aloud.\nHer brother listened while he washed the dishes.\nHe showed her how to {{4}} her pronunciation by listening to a recording.\nOn Friday, Mai felt {{5}} enough to put her notes away.\nShe took a deep breath before she spoke.\nA new member asked her a question about her favorite book.\nMai answered in English and smiled on her way back to her seat.', 'PUBLISHED', 10, 1, 'Mai muốn nói tiếng Anh ở câu lạc bộ của trường.\nMục tiêu đầu tiên của cô là tự giới thiệu mà không nhìn vào ghi chú.\nCô tập thói quen đọc một đoạn văn ngắn mỗi sáng.\nSau bữa sáng, cô luyện đọc to các từ mới.\nAnh trai cô vừa rửa bát vừa nghe.\nAnh chỉ cho cô cách cải thiện phát âm bằng cách nghe một đoạn ghi âm.\nĐến thứ Sáu, Mai cảm thấy đủ tự tin để cất ghi chú đi.\nCô hít một hơi thật sâu trước khi nói.\nMột thành viên mới hỏi cô về cuốn sách cô yêu thích.\nMai trả lời bằng tiếng Anh và mỉm cười trên đường trở về chỗ ngồi.', NULL),
(2, 3, NULL, 'A Weekend in George Town', 'Linh flew to Malaysia with her cousin on Friday morning.\nThey kept each {{1}} in a small bag that Linh carried.\nAt the airport, they waited for their {{2}} by the belt.\nTheir {{3}} was George Town, across the bridge from the mainland.\nThey bought two bus {{4}} and found seats by the window.\nThe {{5}} took about an hour.\nAfter checking in, they {{6}} the streets near their hotel.\nLinh stopped to take a picture of a blue house.\nHer cousin asked a shopkeeper where to find breakfast the next morning.\nThey marked the shop on their map before walking back to the hotel.', 'PUBLISHED', 10, 1, 'Linh bay đến Malaysia cùng người em họ vào sáng thứ Sáu.\nHọ để hộ chiếu của cả hai trong một chiếc túi nhỏ do Linh mang.\nTại sân bay, họ đứng cạnh băng chuyền chờ hành lý.\nĐiểm đến của họ là George Town, ở bên kia cây cầu nối với đất liền.\nHọ mua hai vé xe buýt và tìm được chỗ ngồi cạnh cửa sổ.\nChuyến đi mất khoảng một giờ.\nSau khi nhận phòng, họ đi khám phá những con phố gần khách sạn.\nLinh dừng lại chụp ảnh một ngôi nhà màu xanh.\nEm họ cô hỏi một người bán hàng xem sáng hôm sau có thể ăn sáng ở đâu.\nHọ đánh dấu cửa hàng trên bản đồ trước khi đi bộ về khách sạn.', NULL),
(5, 2, NULL, 'Lan\'s First App', 'Lan wanted to build an app for her school.\nShe asked a {{1}} to help her get started.\nThey installed the {{2}} on her computer.\nBefore writing any code, they checked the {{3}}.\nEverything worked well, so they began their project.\nLan designed a simple screen for students.\nHer friend created a {{4}} to store their lessons.\nThey connected the computer to the school {{5}}.\nThen Lan tested the app on a small {{6}}.\nAt first, one button did not work.\nThey fixed the problem and tested the app again.\nThe next morning, Lan showed the finished app to her class.', 'PUBLISHED', 12, 1, NULL, NULL),
(7, 1, NULL, 'My Daily Routine', 'John wanted to {{1}} success in his life.\nHe knew that hard work was important.\nEvery morning he woke up early.\nHe made a clear {{2}} for his future.\nHe wanted to {{3}} his daily skills.\nReading books became a useful {{4}}.\nHe would {{5}} playing the piano every afternoon.\nSometimes he felt very tired.\nBut he never gave up his dream.\nHe focused on his work every day.\nSlowly his life started to get better.\nHe was very proud of his progress.', 'HIDDEN', 12, 1, 'John muốn đạt được thành công trong cuộc sống của mình.\nAnh ấy biết rằng sự chăm chỉ rất quan trọng.\nMỗi buổi sáng anh ấy thức dậy sớm.\nAnh ấy đặt ra một mục tiêu rõ ràng cho tương lai của mình.\nAnh ấy muốn cải thiện các kỹ năng hàng ngày của mình.\nĐọc sách đã trở thành một thói quen hữu ích.\nAnh ấy sẽ luyện tập chơi đàn piano vào mỗi buổi chiều.\nĐôi khi anh ấy cảm thấy rất mệt mỏi.\nNhưng anh ấy không bao giờ từ bỏ ước mơ của mình.\nAnh ấy tập trung vào công việc của mình mỗi ngày.\nDần dần cuộc sống của anh ấy bắt đầu trở nên tốt hơn.\nAnh ấy rất tự hào về sự tiến bộ của mình.', '2026-12-07 10:39:42.040'),
(8, 1, NULL, 'The New Goal', 'Tom wanted to {{1}} a big goal in his life.\nHe felt very {{2}} about his new plan.\nHe knew that building a good {{3}} takes time.\nEvery morning, he would {{4}} playing the piano.\nSoon, he began to {{5}} his musical skills.\nHe played notes slowly.\nHis fingers moved across the keys.\nThe sound filled the quiet room.\nHe did not give up easily.\nDay by day, he became much better.\nHis friends came to listen to him.\nThey smiled and clapped for him.', 'HIDDEN', 12, 1, 'Tom muốn đạt được một mục tiêu lớn trong cuộc đời mình.\nAnh ấy cảm thấy rất tự tin về kế hoạch mới của mình.\nAnh ấy biết rằng việc xây dựng một thói quen tốt cần có thời gian.\nMỗi buổi sáng, anh ấy đều luyện tập chơi đàn piano.\nChẳng mấy chốc, anh ấy bắt đầu cải thiện các kỹ năng âm nhạc của mình.\nAnh ấy chơi các nốt nhạc một cách chậm rãi.\nNhững ngón tay của anh ấy lướt trên các phím đàn.\nÂm thanh tràn ngập căn phòng yên tĩnh.\nAnh ấy không bỏ cuộc dễ dàng.\nNgày qua ngày, anh ấy trở nên giỏi hơn rất nhiều.\nNhững người bạn của anh ấy đã đến để lắng nghe anh ấy.\nHọ mỉm cười và vỗ tay tán thưởng anh ấy.', '2026-12-07 10:39:40.660'),
(9, 3, NULL, 'A Great Trip', 'Anna is ready for her new {{1}}.\nShe wants to reach her final {{2}} soon.\nHer heavy {{3}} is packed by the door.\nShe checks her bag for her important {{4}}.\nShe loves to {{5}} new places in the world.\nA taxi arrives outside her house.\nShe carries all her bags outside.\nThe driver helps her put the bags in the trunk.\nShe gets into the back seat of the car.\nThe car starts moving down the quiet street.\nShe smiles because she is very happy.\nThe wonderful adventure finally begins today.', 'HIDDEN', 12, 1, 'Anna đã sẵn sàng cho hành trình mới của mình.\nCô ấy muốn sớm đến điểm đến cuối cùng của mình.\nHành lý nặng của cô ấy đã được xếp cạnh cửa.\nCô ấy kiểm tra túi để tìm hộ chiếu quan trọng của mình.\nCô ấy thích khám phá những địa điểm mới trên thế giới.\nMột chiếc taxi đến bên ngoài ngôi nhà của cô ấy.\nCô ấy mang tất cả túi của mình ra ngoài.\nNgười lái xe giúp cô ấy đặt các túi vào cốp xe.\nCô ấy bước vào ghế sau của chiếc xe.\nChiếc xe bắt đầu di chuyển dọc theo con phố yên tĩnh.\nCô ấy mỉm cười vì cô ấy rất hạnh phúc.\nCuộc phiêu lưu tuyệt vời cuối cùng cũng bắt đầu vào hôm nay.', '2026-12-07 10:39:39.345'),
(10, 1, NULL, 'A New Journey', 'Tom wanted to start a good habit {{1}} today.\nHe set a big goal {{2}} for his future.\nHe knew he needed to {{3}} his daily skills.\nEvery morning he would practice {{4}} playing the piano.\nAt first, the notes were very hard to play.\nHis fingers felt clumsy on the wooden keys.\nHowever, he did not give up on his dream.\nHe sat at the bench for one hour.\nSlowly his hands moved much faster than before.\nHe felt more confident {{5}} with each passing day.\nMusic began to fill the quiet empty room.\nHard work always brings wonderful results in the end.', 'HIDDEN', 12, 1, 'Tom muốn bắt đầu một thói quen tốt hôm nay.\nAnh ấy đặt ra một mục tiêu lớn cho tương lai của mình.\nAnh ấy biết mình cần phải cải thiện các kỹ năng hàng ngày.\nMỗi buổi sáng anh ấy đều luyện tập chơi đàn piano.\nLúc đầu, các nốt nhạc rất khó chơi.\nCác ngón tay của anh ấy cảm thấy vụng về trên những phím đàn bằng gỗ.\nTuy nhiên, anh ấy không từ bỏ ước mơ của mình.\nAnh ấy ngồi ở ghế dài trong một giờ.\nDần dần đôi tay của anh ấy di chuyển nhanh hơn trước rất nhiều.\nAnh ấy cảm thấy tự tin hơn qua mỗi ngày trôi qua.\nÂm nhạc bắt đầu lấp đầy căn phòng trống vắng yên tĩnh.\nLàm việc chăm chỉ luôn mang lại những kết quả tuyệt vời vào cuối cùng.', '2026-12-07 10:39:38.052'),
(16, 3, NULL, 'The Trip', 'Tom started a long {{1}} on a sunny morning.\nHe packed his heavy {{2}} carefully into the car.\nHe checked his {{3}} to make sure it was ready.\nHis final {{4}} was a quiet town near the mountains.\nHe wanted to {{5}} the beautiful nature all around.\nHe drove his car down the winding road.\nThe trees were green and the sky was clear.\nHe listened to his favorite music along the way.\nHe stopped by a small lake for a quick break.\nHe ate an apple and drank some fresh water.\nThe sun began to set behind the high hills.\nHe finally arrived and smiled happily.', 'HIDDEN', 12, 1, 'Tom bắt đầu một hành trình dài vào một buổi sáng đầy nắng.\nAnh ấy cất hành lý nặng của mình một cách cẩn thận vào trong xe.\nAnh ấy kiểm tra hộ chiếu của mình để đảm bảo nó đã sẵn sàng.\nĐiểm đến cuối cùng của anh ấy là một thị trấn yên tĩnh gần các ngọn núi.\nAnh ấy muốn khám phá thiên nhiên tươi đẹp xung quanh.\nAnh ấy lái xe xuống con đường quanh co.\nNhững cái cây màu xanh và bầu trời trong trẻo.\nAnh ấy nghe bản nhạc yêu thích dọc đường đi.\nAnh ấy dừng chân bên một cái hồ nhỏ để nghỉ ngơi nhanh.\nAnh ấy ăn một quả táo và uống một ít nước tươi mát.\nMặt trời bắt đầu lặn sau những ngọn đồi cao.\nCuối cùng anh ấy đã đến nơi và mỉm cười vui vẻ.', '2026-12-07 11:24:07.132'),
(17, 1, NULL, 'The Big Exam', 'Tom wanted to {{1}} great success in his studies this year.\nHe felt very {{2}} about his new study plan.\nStudying every night became a helpful {{3}} for him.\nHe wanted to {{4}} his English reading skills every single day.\nReaching this major {{5}} took a lot of hard work and time.\nHe woke up early in the morning to review his lessons.\nHis teacher praised him for working so diligently.\nHe practiced writing sentences without making any mistakes.\nHis friends also joined him in the study group.\nThey shared many useful tips with one another.\nFinally, the big exam day arrived at school.\nTom passed the test with a very high score.', 'PUBLISHED', 12, 1, 'Tom muốn đạt được thành công lớn trong việc học của mình năm nay.\nAnh ấy cảm thấy rất tự tin về kế hoạch học tập mới của mình.\nViệc học mỗi tối đã trở thành một thói quen hữu ích đối với anh ấy.\nAnh ấy muốn cải thiện kỹ năng đọc tiếng Anh của mình mỗi ngày.\nViệc đạt được mục tiêu lớn này tốn rất nhiều công sức và thời gian.\nAnh ấy thức dậy sớm vào buổi sáng để ôn lại bài học.\nGiáo viên đã khen ngợi anh ấy vì đã học tập rất chăm chỉ.\nAnh ấy luyện viết các câu mà không mắc lỗi nào.\nCác bạn của anh ấy cũng tham gia cùng anh trong nhóm học tập.\nHọ chia sẻ nhiều mẹo hữu ích cho nhau.\nCuối cùng, ngày thi lớn đã đến ở trường.\nTom đã vượt qua bài kiểm tra với số điểm rất cao.', NULL),
(18, 3, NULL, 'A Trip to Europe', 'Tom is very excited about his upcoming trip.\nHe bought a {{1}} for the long flight.\nEveryone dreams of a relaxing {{2}}.\nHis dream destination is romantic {{3}}.\nHe wants to {{4}} the old streets.\nTom brings a small camera with him.\nHe takes many beautiful pictures.\nIn the evening, he sits at a small café.\nTom writes a {{5}} to send to his family.\nHe puts a stamp on the back of it.\nThis trip brings him a lot of joy.\nHe will always remember this wonderful summer.', 'PUBLISHED', 12, 1, 'Tom đang rất hào hứng với chuyến đi sắp tới.\nAnh ấy đã mua một tấm vé cho chuyến bay dài.\nMọi người đều mơ về một kỳ nghỉ thư giãn.\nĐiểm đến mơ ước của anh ấy là nước Pháp lãng mạn.\nAnh ấy muốn khám phá những con phố cổ kính.\nTom mang theo một chiếc máy ảnh nhỏ.\nAnh ấy chụp rất nhiều bức ảnh đẹp.\nBuổi tối, anh ấy ngồi ở một quán cà phê nhỏ.\nTom viết một chiếc bưu thiếp gửi cho gia đình.\nAnh ấy dán tem lên mặt sau của nó.\nChuyến đi này mang lại cho anh ấy nhiều niềm vui.\nAnh ấy sẽ mãi nhớ về mùa hè tuyệt vời này.', NULL);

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
(23, 5, 2, 205, 1, 'developer'),
(24, 5, 2, 201, 2, 'software'),
(25, 5, 2, 202, 3, 'hardware'),
(26, 5, 2, 203, 4, 'database'),
(27, 5, 2, 204, 5, 'network'),
(28, 5, 2, 206, 6, 'device'),
(40, 8, 1, 101, 1, 'achieve'),
(41, 8, 1, 102, 2, 'confident'),
(42, 8, 1, 103, 3, 'habit'),
(43, 8, 1, 104, 4, 'practice'),
(44, 8, 1, 105, 5, 'improve'),
(55, 7, 1, 101, 1, 'achieve'),
(56, 7, 1, 106, 2, 'goal'),
(57, 7, 1, 105, 3, 'improve'),
(58, 7, 1, 103, 4, 'habit'),
(59, 7, 1, 104, 5, 'practice'),
(65, 9, 3, 301, 1, 'journey'),
(66, 9, 3, 302, 2, 'destination'),
(67, 9, 3, 303, 3, 'luggage'),
(68, 9, 3, 304, 4, 'passport'),
(69, 9, 3, 305, 5, 'explore'),
(80, 10, 1, 103, 1, 'habit'),
(81, 10, 1, 106, 2, 'goal'),
(82, 10, 1, 105, 3, 'improve'),
(83, 10, 1, 104, 4, 'practice'),
(84, 10, 1, 102, 5, 'confident'),
(120, 16, 3, 301, 1, 'journey'),
(121, 16, 3, 303, 2, 'luggage'),
(122, 16, 3, 304, 3, 'passport'),
(123, 16, 3, 302, 4, 'destination'),
(124, 16, 3, 305, 5, 'explore'),
(130, 17, 1, 101, 1, 'achieve'),
(131, 17, 1, 102, 2, 'confident'),
(132, 17, 1, 103, 3, 'habit'),
(133, 17, 1, 105, 4, 'improve'),
(134, 17, 1, 106, 5, 'goal'),
(140, 18, 3, 306, 1, 'ticket'),
(141, 18, 3, 910, 2, 'holiday'),
(142, 18, 3, 911, 3, 'France'),
(143, 18, 3, 305, 4, 'explore'),
(144, 18, 3, 909, 5, 'postcard');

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
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT',
  `deleted_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `topics`
--

INSERT INTO `topics` (`id`, `name`, `description`, `status`, `deleted_at`) VALUES
(1, 'Đời sống hằng ngày', 'Những từ nhỏ, dùng trong mọi cuộc trò chuyện.', 'PUBLISHED', NULL),
(2, 'Công nghệ thông tin', 'Từ vựng quen thuộc trong thế giới công nghệ.', 'PUBLISHED', NULL),
(3, 'Du lịch', 'Tự tin hơn trên mỗi hành trình.', 'PUBLISHED', NULL),
(90, 'Chủ đề nháp', NULL, 'HIDDEN', '2026-12-07 10:38:04.191'),
(91, 'Chủ đề đã ẩn', NULL, 'HIDDEN', '2026-12-07 10:33:25.793'),
(96, 'Kinh te', NULL, 'HIDDEN', '2026-12-07 10:36:58.742');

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
  `status` varchar(12) NOT NULL DEFAULT 'DRAFT',
  `word_atlas_id` varchar(120) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `word_atlas_commit` char(40) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `deleted_at` datetime(3) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `vocabulary`
--

INSERT INTO `vocabulary` (`id`, `topic_id`, `word`, `phonetic`, `meaning_vi`, `example_en`, `example_vi`, `status`, `word_atlas_id`, `word_atlas_commit`, `deleted_at`) VALUES
(101, 1, 'achieve', '/əˈtʃiːv/', 'đạt được', 'She worked hard to achieve her goal.', 'Cô ấy chăm chỉ để đạt mục tiêu.', 'PUBLISHED', NULL, NULL, NULL),
(102, 1, 'confident', '/ˈkɒnfɪdənt/', 'tự tin', 'I feel confident today.', 'Hôm nay tôi thấy tự tin.', 'PUBLISHED', NULL, NULL, NULL),
(103, 1, 'habit', '/ˈhæbɪt/', 'thói quen', 'Reading is a good habit.', 'Đọc sách là một thói quen tốt.', 'PUBLISHED', NULL, NULL, NULL),
(104, 1, 'practice', '/ˈpræktɪs/', 'luyện tập', 'We practice English every day.', 'Chúng tôi luyện tiếng Anh mỗi ngày.', 'PUBLISHED', NULL, NULL, NULL),
(105, 1, 'improve', '/ɪmˈpruːv/', 'cải thiện', 'I want to improve my English.', 'Tôi muốn cải thiện tiếng Anh.', 'PUBLISHED', NULL, NULL, NULL),
(106, 1, 'goal', '/ɡəʊl/', 'mục tiêu', 'My goal is to read a book in English.', 'Mục tiêu của tôi là đọc một cuốn sách tiếng Anh.', 'PUBLISHED', NULL, NULL, NULL),
(201, 2, 'software', '/ˈsɒftweə/', 'phần mềm', 'This software is easy to use.', 'Phần mềm này dễ sử dụng.', 'PUBLISHED', NULL, NULL, NULL),
(202, 2, 'hardware', '/ˈhɑːdweə/', 'phần cứng', 'We need new hardware.', 'Chúng tôi cần phần cứng mới.', 'PUBLISHED', NULL, NULL, NULL),
(203, 2, 'database', '/ˈdeɪtəbeɪs/', 'cơ sở dữ liệu', 'The database stores vocabulary.', 'Cơ sở dữ liệu lưu từ vựng.', 'PUBLISHED', NULL, NULL, NULL),
(204, 2, 'network', '/ˈnetwɜːk/', 'mạng', 'The network is slow today.', 'Hôm nay mạng chậm.', 'PUBLISHED', NULL, NULL, NULL),
(205, 2, 'developer', '/dɪˈveləpə/', 'lập trình viên', 'She is a software developer.', 'Cô ấy là lập trình viên phần mềm.', 'PUBLISHED', NULL, NULL, NULL),
(206, 2, 'device', '/dɪˈvaɪs/', 'thiết bị', 'Connect your device to the computer.', 'Kết nối thiết bị với máy tính.', 'PUBLISHED', NULL, NULL, NULL),
(301, 3, 'journey', '/ˈdʒɜːni/', 'hành trình', 'Our journey starts tomorrow.', 'Hành trình của chúng tôi bắt đầu ngày mai.', 'PUBLISHED', NULL, NULL, NULL),
(302, 3, 'destination', '/ˌdestɪˈneɪʃən/', 'điểm đến', 'Da Nang is our destination.', 'Đà Nẵng là điểm đến của chúng tôi.', 'PUBLISHED', NULL, NULL, NULL),
(303, 3, 'luggage', '/ˈlʌɡɪdʒ/', 'hành lý', 'Please check your luggage.', 'Vui lòng kiểm tra hành lý.', 'PUBLISHED', NULL, NULL, NULL),
(304, 3, 'passport', '/ˈpɑːspɔːt/', 'hộ chiếu', 'Keep your passport safe.', 'Hãy giữ hộ chiếu cẩn thận.', 'PUBLISHED', NULL, NULL, NULL),
(305, 3, 'explore', '/ɪkˈsplɔː/', 'khám phá', 'We explore the old town.', 'Chúng tôi khám phá phố cổ.', 'PUBLISHED', NULL, NULL, NULL),
(306, 3, 'ticket', '/ˈtɪkɪt/', 'vé', 'I bought a train ticket.', NULL, 'PUBLISHED', NULL, NULL, NULL),
(901, 1, 'draft', '/drɑːft/', 'bản nháp', 'This is a draft.', NULL, 'HIDDEN', NULL, NULL, '2026-12-07 10:38:09.230'),
(902, 1, 'hidden', '/ˈhɪdn/', 'đã ẩn', 'The word is hidden.', NULL, 'HIDDEN', NULL, NULL, '2026-12-07 07:37:08.687'),
(906, 3, 'Australian', '/ɒˈstreɪliən/', 'thuộc về nước Úc hoặc người Úc / người Úc', 'We spotted several Australian animals at the wildlife park.', NULL, 'PUBLISHED', 'australian', NULL, NULL),
(907, 3, 'hotel', '/həʊˈtel/', 'khách sạn', 'Our hotel room overlooks a quiet sandy beach.', NULL, 'PUBLISHED', 'hotel', NULL, NULL),
(908, 3, 'arrive', '/əˈraɪv/', 'đến nơi, tới nơi / đến lúc, diễn ra', 'Our guests arrived just as dinner was ready.', NULL, 'PUBLISHED', 'arrive', NULL, NULL),
(909, 3, 'postcard', '/ˈpəʊstkɑːd/', 'bưu thiếp', 'She sent me a postcard from a seaside village.', NULL, 'PUBLISHED', 'postcard', NULL, NULL),
(910, 3, 'holiday', '/ˈhɒlədeɪ/', 'kỳ nghỉ / ngày lễ, ngày nghỉ chính thức / đi nghỉ, đi nghỉ mát', 'We spent our holiday swimming and exploring quiet villages.', NULL, 'PUBLISHED', 'holiday', NULL, NULL),
(911, 3, 'France', '/frɑːns/', 'nước Pháp', 'We travelled through France by train last summer.', NULL, 'PUBLISHED', 'france', NULL, NULL),
(912, 3, 'aeroplane', '/ˈeərəpleɪn/', 'máy bay', 'The aeroplane flew low over the sandy beach.', NULL, 'PUBLISHED', 'aeroplane', NULL, NULL),
(913, 3, 'Rome', '/rəʊm/', 'Roma, thủ đô của Ý', 'We spent our first afternoon in Rome exploring ancient ruins.', NULL, 'PUBLISHED', 'rome', NULL, NULL),
(914, 3, 'east', '/iːst/', 'phía đông, hướng đông / ở phía đông hoặc hướng về phía đông / về phía đông', 'Our kitchen window faces east and catches the morning sun.', NULL, 'PUBLISHED', 'east', NULL, NULL),
(915, 3, 'Africa', '/ˈæfrɪkə/', 'châu Phi', 'My cousin returned from Africa with beautiful handmade baskets.', NULL, 'PUBLISHED', 'africa', NULL, NULL),
(916, 3, 'boat', '/bəʊt/', 'thuyền, tàu nhỏ', 'We hired a small boat and explored the lake.', NULL, 'HIDDEN', 'boat', NULL, '2026-12-07 12:47:34.651'),
(917, 3, 'station', '/ˈsteɪʃən/', 'ga tàu, bến xe / trạm, đài hoặc cơ sở cung cấp một dịch vụ / bố trí ai đó ở một địa điểm để làm nhiệm vụ', 'We hurried to the station with our heavy suitcases.', NULL, 'HIDDEN', 'station', NULL, '2026-12-07 12:47:33.212'),
(918, 3, 'plane', '/pleɪn/', 'máy bay / mặt phẳng / bào nhẵn gỗ', 'Our plane landed just before the rain began.', NULL, 'HIDDEN', 'plane', NULL, '2026-12-07 12:47:31.562'),
(919, 3, 'north', '/nɔːθ/', 'phía bắc, hướng bắc / ở phía bắc hoặc quay về hướng bắc / về phía bắc', 'The north of the island gets snow every winter.', NULL, 'HIDDEN', 'north', NULL, '2026-12-07 12:47:29.470'),
(920, 3, 'ride', '/raɪd/', 'đi bằng xe đạp, cưỡi con vật hoặc đi trên phương tiện / chuyến đi bằng xe hoặc cưỡi con vật', 'We ride our bikes to the lake every weekend.', NULL, 'HIDDEN', 'ride', NULL, '2026-12-07 12:47:27.704'),
(921, 3, 'bus', '/bʌs/', 'xe buýt / chở người bằng xe buýt', 'We caught the last bus home after the concert.', NULL, 'HIDDEN', 'bus', NULL, '2026-12-07 12:47:26.074'),
(922, 3, 'airplane', '/ˈeəpleɪn/', 'máy bay', 'We watched the airplane disappear behind a white cloud.', NULL, 'HIDDEN', 'airplane', NULL, '2026-12-07 12:47:24.603'),
(923, 3, 'map', '/mæp/', 'bản đồ / vẽ bản đồ, ghi lại vị trí', 'We spread the map across the table before leaving.', NULL, 'HIDDEN', 'map', NULL, '2026-12-07 12:47:23.405'),
(924, 3, 'stay', '/steɪ/', 'ở lại, lưu trú tạm thời / tiếp tục ở trong một trạng thái / thời gian lưu trú', 'We stayed at a small hotel beside the lake.', NULL, 'HIDDEN', 'stay', NULL, '2026-12-07 12:47:21.845');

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
  ADD UNIQUE KEY `uq_quiz_answers_display_position` (`attempt_id`,`display_position`),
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
  ADD UNIQUE KEY `uq_vocabulary_word_atlas` (`topic_id`,`word_atlas_id`),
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
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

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
