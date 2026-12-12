-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Dumping database structure for user_db
CREATE DATABASE IF NOT EXISTS `user_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `user_db`;

-- Dumping structure for table user_db.driver_profiles
CREATE TABLE IF NOT EXISTS `driver_profiles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `license_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `experience_years` int DEFAULT '1',
  `status` enum('ACTIVE','ON_LEAVE','INACTIVE') COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `license_number` (`license_number`),
  CONSTRAINT `fk_driver_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table user_db.driver_profiles: ~2 rows (approximately)
INSERT INTO `driver_profiles` (`id`, `user_id`, `license_number`, `experience_years`, `status`, `created_at`) VALUES
	(1, 2, 'GPLX-HN-99881', 5, 'ACTIVE', '2026-12-02 10:39:39'),
	(2, 3, 'GPLX-HN-77223', 8, 'ACTIVE', '2026-12-02 10:39:39'),
	(3, 6, '1234567888', 5, 'ACTIVE', '2026-12-09 08:34:48'),
	(4, 10, '098218376123', 5, 'ACTIVE', '2026-12-09 18:08:12'),
	(5, 11, '213124324', 5, 'ACTIVE', '2026-12-09 20:44:09');

-- Dumping structure for table user_db.loyalty_history
CREATE TABLE IF NOT EXISTS `loyalty_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `points_change` int NOT NULL COMMENT 'Dương là tích điểm, âm là tiêu điểm',
  `action_type` enum('WELCOME_BONUS','TRIP_REWARD','REDEEM_DISCOUNT','TIER_UPGRADE','ADMIN_ADJUSTMENT') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_loyalty_user` (`user_id`),
  CONSTRAINT `fk_loyalty_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table user_db.loyalty_history: ~8 rows (approximately)
INSERT INTO `loyalty_history` (`id`, `user_id`, `points_change`, `action_type`, `description`, `created_at`) VALUES
	(1, 4, 500, 'WELCOME_BONUS', 'Thưởng chào mừng kích hoạt tài khoản', '2026-12-02 10:39:39'),
	(2, 4, 350, 'TRIP_REWARD', 'Tích lũy 3% sau khi hoàn thành chuyến Hà Nội - Sa Pa', '2026-12-02 10:39:39'),
	(3, 5, 100, 'WELCOME_BONUS', 'Thưởng 100 điểm chào mừng thành viên mới kích hoạt tài khoản', '2026-12-02 11:04:56'),
	(4, 1, 96, 'TRIP_REWARD', 'Tích lũy điểm hội viên sau khi hết hạn hoàn vé đơn #BK20261202-3259', '2026-12-02 11:13:51'),
	(5, 7, 100, 'WELCOME_BONUS', 'Thưởng 100 điểm chào mừng thành viên mới kích hoạt tài khoản', '2026-12-09 09:44:37'),
	(6, 5, 96, 'TRIP_REWARD', 'Tích lũy điểm hội viên sau khi hết hạn hoàn vé đơn #BK20261209-1924', '2026-12-09 10:13:24'),
	(7, 8, 100, 'WELCOME_BONUS', 'Thưởng 100 điểm chào mừng thành viên mới kích hoạt tài khoản', '2026-12-09 11:04:01'),
	(8, 9, 100, 'WELCOME_BONUS', 'Thưởng 100 điểm chào mừng thành viên mới kích hoạt tài khoản', '2026-12-09 11:29:43'),
	(9, 1, 96, 'TRIP_REWARD', 'Tích lũy điểm hội viên sau khi hết hạn hoàn vé đơn #BK20261209-3335', '2026-12-09 21:59:15'),
	(10, 5, 48, 'TRIP_REWARD', 'Tích lũy điểm hội viên sau khi hết hạn hoàn vé đơn #BK20261209-5623', '2026-12-09 22:39:28');

-- Dumping structure for table user_db.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table user_db.roles: ~3 rows (approximately)
INSERT INTO `roles` (`id`, `name`, `description`) VALUES
	(1, 'ADMIN', 'Quản trị viên toàn hệ thống'),
	(2, 'CUSTOMER', 'Khách hàng đặt vé'),
	(3, 'DRIVER', 'Tài xế / Nhân viên phụ trách chuyến xe');

-- Dumping structure for table user_db.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `membership_tier` enum('BRONZE','SILVER','GOLD') COLLATE utf8mb4_unicode_ci DEFAULT 'BRONZE',
  `loyalty_points` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`),
  KEY `fk_users_role` (`role_id`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table user_db.users: ~9 rows (approximately)
INSERT INTO `users` (`id`, `role_id`, `full_name`, `email`, `phone`, `password_hash`, `avatar_url`, `membership_tier`, `loyalty_points`, `is_active`, `deleted_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Nguyễn Quản Trị', 'admin@vexere.com', '0901000001', '$2a$10$nXd.5.id.ghIP45IrON5JuWmVt1Af1VDhvcrwN0dep1Y2lXROuwLy', NULL, 'GOLD', 2692, 1, NULL, '2026-12-02 10:39:39', '2026-12-09 21:59:15'),
	(2, 3, 'Trần Văn Lái (Tài xế 1)', 'driver1@vexere.com', '0902000001', '$2a$10$nXd.5.id.ghIP45IrON5JuWmVt1Af1VDhvcrwN0dep1Y2lXROuwLy', NULL, 'BRONZE', 0, 1, NULL, '2026-12-02 10:39:39', '2026-12-02 10:39:39'),
	(3, 3, 'Lê Văn Tài (Tài xế 2)', 'driver2@vexere.com', '0902000002', '$2a$10$nXd.5.id.ghIP45IrON5JuWmVt1Af1VDhvcrwN0dep1Y2lXROuwLy', NULL, 'BRONZE', 0, 1, NULL, '2026-12-02 10:39:39', '2026-12-02 11:04:20'),
	(4, 2, 'Hoàng Khách Hàng', 'khachhang@gmail.com', '0903000001', '$2a$10$nXd.5.id.ghIP45IrON5JuWmVt1Af1VDhvcrwN0dep1Y2lXROuwLy', NULL, 'SILVER', 850, 1, NULL, '2026-12-02 10:39:39', '2026-12-02 11:04:15'),
	(5, 2, 'Đỗ Bảo Nhi', 'baonhi@gmail.com', '0338669969', '$2a$10$sVJ1m/qlNxntT7rEdbEc7ernVuitVhFlvjYrOsrgCGVMek7POwZaq', NULL, 'BRONZE', 244, 1, NULL, '2026-12-02 11:04:56', '2026-12-09 22:39:28'),
	(6, 3, 'Phạm Khánh Tài', 'khanhtai@gmail.com', '0334556623', '$2a$10$mqKxvFWknYxaIaWcp4hPnuTxiiZjTwjK/.vyhWrr7evDvX2JyPYlm', NULL, 'BRONZE', 0, 0, '2026-12-09 09:39:20', '2026-12-09 08:34:48', '2026-12-09 09:39:20'),
	(7, 2, 'Đừng Hỏi Em Vì Sao', 'mytam@gmail.com', '0123', '$2a$10$3ULDnY.PmBvyzuQJ0uj5mugaDzM84g/R6fjcC4wWJeqfEs4z6fykq', NULL, 'BRONZE', 100, 0, '2026-12-09 09:45:05', '2026-12-09 09:44:37', '2026-12-09 09:45:05'),
	(8, 2, 'Bo May La Nhat', 'nhi@gmail.com', '019238', '$2a$10$jotyoeXKL9.GM3ByiVGVdOuTmvPX3xRFf3wLPo3hTaGXToKsPGj8S', NULL, 'BRONZE', 100, 0, '2026-12-09 11:05:01', '2026-12-09 11:04:01', '2026-12-09 11:05:01'),
	(9, 2, 'Tao Thích Xem Gey', 'xinhdep@gmail.com', '09213', '$2a$10$uFY9X2.A2BmsT7srJ9TlGesg7UCzQ9NTUhttEBvIDcEQZ0qdJ20NO', NULL, 'BRONZE', 100, 0, '2026-12-09 11:30:05', '2026-12-09 11:29:43', '2026-12-09 11:30:05'),
	(10, 3, 'Không Biết', 'idontknow@gmail.com', '0983451', '$2a$10$gG.a8GqckpDtMNubQl1BqOZKmj1XWHhKPAqOHzrkcwZ5H2tGIin0K', NULL, 'BRONZE', 0, 0, '2026-12-09 18:08:21', '2026-12-09 18:08:12', '2026-12-09 18:08:21'),
	(11, 3, 'ádasd', 'baonhi10052005@gmail.com', '123adA', '$2a$10$QmZ1R2xso6gaVsteIjfPmekTaW5tnywqnHtzybsuQ3hjKqnXeE5n.', NULL, 'BRONZE', 0, 0, '2026-12-09 20:45:07', '2026-12-09 20:44:09', '2026-12-09 20:45:07');

SET FOREIGN_KEY_CHECKS = 1;
