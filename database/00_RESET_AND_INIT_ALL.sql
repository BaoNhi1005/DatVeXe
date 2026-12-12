-- DANGER: DESTRUCTIVE FULL RESET
-- This script permanently DROPS all 8 GreenC databases and recreates them.
-- ALL existing data in these databases will be lost. Back up before running.
-- MySQL 8.0+ / 8.4
SET FOREIGN_KEY_CHECKS = 0;
DROP DATABASE IF EXISTS `analytic_db`;
DROP DATABASE IF EXISTS `dispatch_db`;
DROP DATABASE IF EXISTS `voucher_db`;
DROP DATABASE IF EXISTS `notification_db`;
DROP DATABASE IF EXISTS `payment_db`;
DROP DATABASE IF EXISTS `booking_db`;
DROP DATABASE IF EXISTS `trip_db`;
DROP DATABASE IF EXISTS `user_db`;
SET FOREIGN_KEY_CHECKS = 1;

-- GreenC: initialize all 8 microservice databases
-- Based on database(new).sql; includes current schema and its seed data.
-- This script creates databases if missing but DOES NOT drop existing databases.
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


-- Dumping database structure for trip_db
CREATE DATABASE IF NOT EXISTS `trip_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `trip_db`;

-- Dumping structure for table trip_db.buses
CREATE TABLE IF NOT EXISTS `buses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `plate_number` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bus_type` enum('SEAT','SLEEPER','LIMOUSINE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SLEEPER',
  `floor_count` int NOT NULL DEFAULT '1',
  `total_seats` int NOT NULL,
  `status` enum('ACTIVE','MAINTENANCE') COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `plate_number` (`plate_number`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.buses: ~2 rows (approximately)
INSERT INTO `buses` (`id`, `plate_number`, `bus_type`, `floor_count`, `total_seats`, `status`, `created_at`) VALUES
	(1, '29B-998.88', 'SLEEPER', 2, 20, 'ACTIVE', '2026-12-02 10:40:04'),
	(2, '51B-123.45', 'LIMOUSINE', 1, 12, 'ACTIVE', '2026-12-02 10:40:04'),
	(3, '29B-458.12', 'SEAT', 1, 24, 'ACTIVE', '2026-12-12 10:05:56');

-- Dumping structure for table trip_db.reviews
CREATE TABLE IF NOT EXISTS `reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trip_id` int NOT NULL,
  `user_id` int NOT NULL,
  `customer_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` tinyint NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_review_trip` (`trip_id`),
  CONSTRAINT `fk_review_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_chk_1` CHECK (((`rating` >= 1) and (`rating` <= 5)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.reviews: ~2 rows (approximately)
INSERT INTO `reviews` (`id`, `trip_id`, `user_id`, `customer_name`, `rating`, `comment`, `created_at`) VALUES
	(1, 1, 4, 'Hoàng Khách Hàng', 5, 'Xe chạy rất êm, bác tài lái cẩn thận, giường nằm sạch sẽ thơm tho!', '2026-12-02 10:40:04'),
	(2, 1, 5, 'Lê Thị Mai', 5, 'Khởi hành đúng giờ, có nước suối và khăn lạnh miễn phí. Rất hài lòng!', '2026-12-02 10:40:04'),
	(3, 2, 5, 'Hành khách GreenC', 5, 'Tuyệt vời mình từng đi lần quá ư là hài lòng', '2026-12-09 08:46:24'),
	(4, 2, 5, 'Đỗ Bảo Nhi', 5, 'Không nghĩ tìm được nhà xe xịn thế này', '2026-12-09 09:34:14');

-- Dumping structure for table trip_db.routes
CREATE TABLE IF NOT EXISTS `routes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin_station_id` int NOT NULL,
  `destination_station_id` int NOT NULL,
  `distance_km` decimal(6,2) NOT NULL,
  `estimated_hours` decimal(4,2) NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_route_origin` (`origin_station_id`),
  KEY `fk_route_dest` (`destination_station_id`),
  CONSTRAINT `fk_route_dest` FOREIGN KEY (`destination_station_id`) REFERENCES `stations` (`id`),
  CONSTRAINT `fk_route_origin` FOREIGN KEY (`origin_station_id`) REFERENCES `stations` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.routes: ~3 rows (approximately)
INSERT INTO `routes` (`id`, `origin_station_id`, `destination_station_id`, `distance_km`, `estimated_hours`, `base_price`, `created_at`) VALUES
	(1, 1, 2, 315.00, 5.50, 280000.00, '2026-12-02 10:40:04'),
	(2, 2, 1, 315.00, 5.50, 280000.00, '2026-12-02 10:40:04'),
	(3, 3, 4, 305.00, 6.00, 320000.00, '2026-12-02 10:40:04');

-- Dumping structure for table trip_db.seats
CREATE TABLE IF NOT EXISTS `seats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bus_id` int NOT NULL,
  `seat_code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `floor_number` int NOT NULL DEFAULT '1',
  `seat_type` enum('STANDARD','VIP') COLLATE utf8mb4_unicode_ci DEFAULT 'STANDARD',
  `row_position` enum('LEFT','CENTER','RIGHT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LEFT',
  `position_index` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_bus_seat` (`bus_id`,`seat_code`),
  CONSTRAINT `fk_seat_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.seats: ~20 rows (approximately)
INSERT INTO `seats` (`id`, `bus_id`, `seat_code`, `floor_number`, `seat_type`, `row_position`, `position_index`) VALUES
	(1, 1, 'A01', 1, 'VIP', 'LEFT', 1),
	(2, 1, 'A02', 1, 'VIP', 'RIGHT', 2),
	(3, 1, 'A03', 1, 'STANDARD', 'LEFT', 3),
	(4, 1, 'A04', 1, 'STANDARD', 'RIGHT', 4),
	(5, 1, 'A05', 1, 'STANDARD', 'LEFT', 5),
	(6, 1, 'A06', 1, 'STANDARD', 'RIGHT', 6),
	(7, 1, 'A07', 1, 'STANDARD', 'LEFT', 7),
	(8, 1, 'A08', 1, 'STANDARD', 'RIGHT', 8),
	(9, 1, 'A09', 1, 'STANDARD', 'LEFT', 9),
	(10, 1, 'A10', 1, 'STANDARD', 'RIGHT', 10),
	(11, 1, 'B01', 2, 'VIP', 'LEFT', 1),
	(12, 1, 'B02', 2, 'VIP', 'RIGHT', 2),
	(13, 1, 'B03', 2, 'STANDARD', 'LEFT', 3),
	(14, 1, 'B04', 2, 'STANDARD', 'RIGHT', 4),
	(15, 1, 'B05', 2, 'STANDARD', 'LEFT', 5),
	(16, 1, 'B06', 2, 'STANDARD', 'RIGHT', 6),
	(17, 1, 'B07', 2, 'STANDARD', 'LEFT', 7),
	(18, 1, 'B08', 2, 'STANDARD', 'RIGHT', 8),
	(19, 1, 'B09', 2, 'STANDARD', 'LEFT', 9),
	(20, 1, 'B10', 2, 'STANDARD', 'RIGHT', 10),
	(21, 3, 'A-L01', 1, 'STANDARD', 'LEFT', 1),
	(22, 3, 'A-L02', 1, 'STANDARD', 'LEFT', 2),
	(23, 3, 'A-L03', 1, 'STANDARD', 'LEFT', 3),
	(24, 3, 'A-L04', 1, 'STANDARD', 'LEFT', 4),
	(25, 3, 'A-L05', 1, 'STANDARD', 'LEFT', 5),
	(26, 3, 'A-L06', 1, 'STANDARD', 'LEFT', 6),
	(27, 3, 'A-L07', 1, 'STANDARD', 'LEFT', 7),
	(28, 3, 'A-L08', 1, 'STANDARD', 'LEFT', 8),
	(29, 3, 'A-L09', 1, 'STANDARD', 'LEFT', 9),
	(30, 3, 'A-L10', 1, 'STANDARD', 'LEFT', 10),
	(31, 3, 'A-L11', 1, 'STANDARD', 'LEFT', 11),
	(32, 3, 'A-L12', 1, 'STANDARD', 'LEFT', 12),
	(33, 3, 'A-R01', 1, 'STANDARD', 'RIGHT', 1),
	(34, 3, 'A-R02', 1, 'STANDARD', 'RIGHT', 2),
	(35, 3, 'A-R03', 1, 'STANDARD', 'RIGHT', 3),
	(36, 3, 'A-R04', 1, 'STANDARD', 'RIGHT', 4),
	(37, 3, 'A-R05', 1, 'STANDARD', 'RIGHT', 5),
	(38, 3, 'A-R06', 1, 'STANDARD', 'RIGHT', 6),
	(39, 3, 'A-R07', 1, 'STANDARD', 'RIGHT', 7),
	(40, 3, 'A-R08', 1, 'STANDARD', 'RIGHT', 8),
	(41, 3, 'A-R09', 1, 'STANDARD', 'RIGHT', 9),
	(42, 3, 'A-R10', 1, 'STANDARD', 'RIGHT', 10),
	(43, 3, 'A-R11', 1, 'STANDARD', 'RIGHT', 11),
	(44, 3, 'A-R12', 1, 'STANDARD', 'RIGHT', 12);

-- Dumping structure for table trip_db.stations
CREATE TABLE IF NOT EXISTS `stations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.stations: ~4 rows (approximately)
INSERT INTO `stations` (`id`, `name`, `city`, `address`, `created_at`) VALUES
	(1, 'Bến xe Mỹ Đình', 'Hà Nội', 'Số 20 Phạm Hùng, Nam Từ Liêm, Hà Nội', '2026-12-02 10:40:04'),
	(2, 'Bến xe Sa Pa', 'Lào Cai', 'Thị xã Sa Pa, Lào Cai', '2026-12-02 10:40:04'),
	(3, 'Bến xe Miền Đông', 'Hồ Chí Minh', '292 Đinh Bộ Lĩnh, Bình Thạnh, TP.HCM', '2026-12-02 10:40:04'),
	(4, 'Bến xe Liên Tỉnh Đà Lạt', 'Lâm Đồng', 'Số 01 Tô Hiến Thành, TP Đà Lạt', '2026-12-02 10:40:04');

-- Dumping structure for table trip_db.trips
CREATE TABLE IF NOT EXISTS `trips` (
  `id` int NOT NULL AUTO_INCREMENT,
  `route_id` int NOT NULL,
  `bus_id` int NOT NULL,
  `driver_id` int NOT NULL,
  `schedule_id` int DEFAULT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` enum('SCHEDULED','DEPARTED','COMPLETED','CANCELLED') COLLATE utf8mb4_unicode_ci DEFAULT 'SCHEDULED',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `cancel_reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_trip_schedule_departure` (`schedule_id`,`departure_time`),
  KEY `fk_trip_route` (`route_id`),
  KEY `fk_trip_bus` (`bus_id`),
  CONSTRAINT `fk_trip_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`),
  CONSTRAINT `fk_trip_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.trips: ~32 rows (approximately)
INSERT INTO `trips` (`id`, `route_id`, `bus_id`, `driver_id`, `schedule_id`, `departure_time`, `arrival_time`, `price`, `status`, `created_at`, `cancel_reason`, `cancelled_at`) VALUES
	(1, 1, 1, 2, NULL, '2026-12-03 10:40:04', '2026-12-03 16:40:04', 320000.00, 'SCHEDULED', '2026-12-02 10:40:04', NULL, NULL),
	(2, 1, 1, 3, NULL, '2026-12-04 10:40:04', '2026-12-04 16:40:04', 320000.00, 'SCHEDULED', '2026-12-02 10:40:04', NULL, NULL),
	(3, 3, 1, 2, 1, '2026-12-12 05:00:00', '2026-12-12 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(4, 3, 1, 2, 1, '2026-12-13 05:00:00', '2026-12-13 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(5, 3, 1, 2, 1, '2026-12-14 05:00:00', '2026-12-14 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(6, 3, 1, 2, 1, '2026-12-15 05:00:00', '2026-12-15 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(7, 3, 1, 2, 1, '2026-12-16 05:00:00', '2026-12-16 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(8, 3, 1, 2, 1, '2026-12-17 05:00:00', '2026-12-17 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(9, 3, 1, 2, 1, '2026-12-18 05:00:00', '2026-12-18 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(10, 3, 1, 2, 1, '2026-12-19 05:00:00', '2026-12-19 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(11, 3, 1, 2, 1, '2026-12-20 05:00:00', '2026-12-20 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(12, 3, 1, 2, 1, '2026-12-21 05:00:00', '2026-12-21 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(13, 3, 1, 2, 1, '2026-12-22 05:00:00', '2026-12-22 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(14, 3, 1, 2, 1, '2026-12-23 05:00:00', '2026-12-23 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(15, 3, 1, 2, 1, '2026-12-24 05:00:00', '2026-12-24 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(16, 3, 1, 2, 1, '2026-12-25 05:00:00', '2026-12-25 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(17, 3, 1, 2, 1, '2026-12-26 05:00:00', '2026-12-26 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(18, 3, 1, 2, 1, '2026-12-27 05:00:00', '2026-12-27 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(19, 3, 1, 2, 1, '2026-12-28 05:00:00', '2026-12-28 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(20, 3, 1, 2, 1, '2026-12-29 05:00:00', '2026-12-29 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(21, 3, 1, 2, 1, '2026-12-30 05:00:00', '2026-12-30 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(22, 3, 1, 2, 1, '2026-12-31 05:00:00', '2026-12-31 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(23, 3, 1, 2, 1, '2027-01-01 05:00:00', '2027-01-01 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(24, 3, 1, 2, 1, '2027-01-02 05:00:00', '2027-01-02 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(25, 3, 1, 2, 1, '2027-01-03 05:00:00', '2027-01-03 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(26, 3, 1, 2, 1, '2027-01-04 05:00:00', '2027-01-04 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(27, 3, 1, 2, 1, '2027-01-05 05:00:00', '2027-01-05 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(28, 3, 1, 2, 1, '2027-01-06 05:00:00', '2027-01-06 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(29, 3, 1, 2, 1, '2027-01-07 05:00:00', '2027-01-07 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(30, 3, 1, 2, 1, '2027-01-08 05:00:00', '2027-01-08 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(31, 3, 1, 2, 1, '2027-01-09 05:00:00', '2027-01-09 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(32, 3, 1, 2, 1, '2027-01-10 05:00:00', '2027-01-10 11:00:00', 320000.00, 'SCHEDULED', '2026-12-11 15:26:25', NULL, NULL),
	(33, 2, 3, 3, 2, '2026-12-13 06:00:00', '2026-12-13 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(34, 2, 3, 3, 2, '2026-12-14 06:00:00', '2026-12-14 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(35, 2, 3, 3, 2, '2026-12-15 06:00:00', '2026-12-15 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(36, 2, 3, 3, 2, '2026-12-16 06:00:00', '2026-12-16 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(37, 2, 3, 3, 2, '2026-12-17 06:00:00', '2026-12-17 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(38, 2, 3, 3, 2, '2026-12-18 06:00:00', '2026-12-18 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(39, 2, 3, 3, 2, '2026-12-19 06:00:00', '2026-12-19 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(40, 2, 3, 3, 2, '2026-12-20 06:00:00', '2026-12-20 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(41, 2, 3, 3, 2, '2026-12-21 06:00:00', '2026-12-21 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(42, 2, 3, 3, 2, '2026-12-22 06:00:00', '2026-12-22 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(43, 2, 3, 3, 2, '2026-12-23 06:00:00', '2026-12-23 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(44, 2, 3, 3, 2, '2026-12-24 06:00:00', '2026-12-24 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(45, 2, 3, 3, 2, '2026-12-25 06:00:00', '2026-12-25 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(46, 2, 3, 3, 2, '2026-12-26 06:00:00', '2026-12-26 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(47, 2, 3, 3, 2, '2026-12-27 06:00:00', '2026-12-27 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(48, 2, 3, 3, 2, '2026-12-28 06:00:00', '2026-12-28 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(49, 2, 3, 3, 2, '2026-12-29 06:00:00', '2026-12-29 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(50, 2, 3, 3, 2, '2026-12-30 06:00:00', '2026-12-30 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(51, 2, 3, 3, 2, '2026-12-31 06:00:00', '2026-12-31 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(52, 2, 3, 3, 2, '2027-01-01 06:00:00', '2027-01-01 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(53, 2, 3, 3, 2, '2027-01-02 06:00:00', '2027-01-02 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(54, 2, 3, 3, 2, '2027-01-03 06:00:00', '2027-01-03 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(55, 2, 3, 3, 2, '2027-01-04 06:00:00', '2027-01-04 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(56, 2, 3, 3, 2, '2027-01-05 06:00:00', '2027-01-05 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(57, 2, 3, 3, 2, '2027-01-06 06:00:00', '2027-01-06 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(58, 2, 3, 3, 2, '2027-01-07 06:00:00', '2027-01-07 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(59, 2, 3, 3, 2, '2027-01-08 06:00:00', '2027-01-08 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(60, 2, 3, 3, 2, '2027-01-09 06:00:00', '2027-01-09 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(61, 2, 3, 3, 2, '2027-01-10 06:00:00', '2027-01-10 11:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:43', NULL, NULL),
	(62, 2, 3, 2, 4, '2026-12-13 18:00:00', '2026-12-13 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(63, 2, 3, 2, 4, '2026-12-14 18:00:00', '2026-12-14 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(64, 2, 3, 2, 4, '2026-12-15 18:00:00', '2026-12-15 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(65, 2, 3, 2, 4, '2026-12-16 18:00:00', '2026-12-16 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(66, 2, 3, 2, 4, '2026-12-17 18:00:00', '2026-12-17 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(67, 2, 3, 2, 4, '2026-12-18 18:00:00', '2026-12-18 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(68, 2, 3, 2, 4, '2026-12-19 18:00:00', '2026-12-19 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(69, 2, 3, 2, 4, '2026-12-20 18:00:00', '2026-12-20 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(70, 2, 3, 2, 4, '2026-12-21 18:00:00', '2026-12-21 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(71, 2, 3, 2, 4, '2026-12-22 18:00:00', '2026-12-22 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(72, 2, 3, 2, 4, '2026-12-23 18:00:00', '2026-12-23 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(73, 2, 3, 2, 4, '2026-12-24 18:00:00', '2026-12-24 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(74, 2, 3, 2, 4, '2026-12-25 18:00:00', '2026-12-25 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(75, 2, 3, 2, 4, '2026-12-26 18:00:00', '2026-12-26 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(76, 2, 3, 2, 4, '2026-12-27 18:00:00', '2026-12-27 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(77, 2, 3, 2, 4, '2026-12-28 18:00:00', '2026-12-28 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(78, 2, 3, 2, 4, '2026-12-29 18:00:00', '2026-12-29 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(79, 2, 3, 2, 4, '2026-12-30 18:00:00', '2026-12-30 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(80, 2, 3, 2, 4, '2026-12-31 18:00:00', '2026-12-31 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(81, 2, 3, 2, 4, '2027-01-01 18:00:00', '2027-01-01 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(82, 2, 3, 2, 4, '2027-01-02 18:00:00', '2027-01-02 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(83, 2, 3, 2, 4, '2027-01-03 18:00:00', '2027-01-03 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(84, 2, 3, 2, 4, '2027-01-04 18:00:00', '2027-01-04 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(85, 2, 3, 2, 4, '2027-01-05 18:00:00', '2027-01-05 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(86, 2, 3, 2, 4, '2027-01-06 18:00:00', '2027-01-06 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(87, 2, 3, 2, 4, '2027-01-07 18:00:00', '2027-01-07 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(88, 2, 3, 2, 4, '2027-01-08 18:00:00', '2027-01-08 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(89, 2, 3, 2, 4, '2027-01-09 18:00:00', '2027-01-09 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL),
	(90, 2, 3, 2, 4, '2027-01-10 18:00:00', '2027-01-10 23:30:00', 320000.00, 'SCHEDULED', '2026-12-12 10:17:44', NULL, NULL);

-- Dumping structure for table trip_db.trip_live_locations
CREATE TABLE IF NOT EXISTS `trip_live_locations` (
  `trip_id` int NOT NULL,
  `driver_id` int DEFAULT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `speed_kmh` decimal(5,2) NOT NULL DEFAULT '0.00',
  `heading` decimal(5,2) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`trip_id`),
  CONSTRAINT `fk_live_loc_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.trip_live_locations: ~0 rows (approximately)

-- Dumping structure for table trip_db.trip_schedules
CREATE TABLE IF NOT EXISTS `trip_schedules` (
  `id` int NOT NULL AUTO_INCREMENT,
  `route_id` int NOT NULL,
  `departure_time` time NOT NULL,
  `weekdays` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0,1,2,3,4,5,6' COMMENT '0=CN, 1=T2, ..., 6=T7',
  `effective_from` date NOT NULL,
  `effective_until` date DEFAULT NULL,
  `bus_type` enum('SEAT','SLEEPER','LIMOUSINE') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'NULL = mọi loại xe phù hợp',
  `price` decimal(10,2) DEFAULT NULL COMMENT 'NULL = dùng routes.base_price',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_schedule_active_dates` (`is_active`,`effective_from`,`effective_until`),
  KEY `fk_schedule_route` (`route_id`),
  CONSTRAINT `fk_schedule_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table trip_db.trip_schedules: ~0 rows (approximately)
INSERT INTO `trip_schedules` (`id`, `route_id`, `departure_time`, `weekdays`, `effective_from`, `effective_until`, `bus_type`, `price`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
	(1, 3, '05:00:00', '1,2,3,4,5,6,0', '2026-12-11', NULL, 'SLEEPER', 320000.00, 1, 1, '2026-12-11 15:26:25', '2026-12-11 15:26:25'),
	(2, 2, '06:00:00', '1,2,3,4,5,6,0', '2026-12-13', NULL, 'SEAT', 320000.00, 1, 1, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(3, 2, '12:00:00', '1,2,3,4,5,6,0', '2026-12-13', NULL, 'SEAT', 320000.00, 1, 1, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(4, 2, '18:00:00', '1,2,3,4,5,6,0', '2026-12-13', NULL, 'SEAT', 320000.00, 1, 1, '2026-12-12 10:17:43', '2026-12-12 10:17:43');

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for booking_db
CREATE DATABASE IF NOT EXISTS `booking_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `booking_db`;

-- Dumping structure for table booking_db.bookings
CREATE TABLE IF NOT EXISTS `bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `booking_code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int DEFAULT NULL,
  `customer_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trip_id` int NOT NULL,
  `total_seats` int NOT NULL DEFAULT '1',
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('PENDING','CONFIRMED','CANCELLED') COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `refundable_until` datetime DEFAULT NULL,
  `points_awarded` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `booking_code` (`booking_code`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table booking_db.bookings: ~6 rows (approximately)
INSERT INTO `bookings` (`id`, `booking_code`, `user_id`, `customer_name`, `customer_phone`, `customer_email`, `trip_id`, `total_seats`, `total_amount`, `status`, `refundable_until`, `points_awarded`, `created_at`, `updated_at`) VALUES
	(1, 'BK20261106-0001', 4, 'Hoàng Khách Hàng', '0903000001', 'khachhang@gmail.com', 1, 2, 640000.00, 'CONFIRMED', NULL, 0, '2026-12-01 23:56:18', '2026-12-01 23:56:18'),
	(2, 'BK20261202-3259', 1, 'Nguyễn Quản Trị', '0901000001', 'admin@vexere.com', 1, 1, 320000.00, 'CONFIRMED', '2026-12-02 11:13:49', 1, '2026-12-02 10:58:48', '2026-12-02 11:13:51');

-- Dumping structure for table booking_db.seat_locks
CREATE TABLE IF NOT EXISTS `seat_locks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trip_id` int NOT NULL,
  `seat_code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_lock_trip_seat` (`trip_id`,`seat_code`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table booking_db.seat_locks: ~0 rows (approximately)

-- Dumping structure for table booking_db.tickets
CREATE TABLE IF NOT EXISTS `tickets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `trip_id` int NOT NULL,
  `seat_code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `passenger_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ticket_price` decimal(10,2) NOT NULL,
  `qr_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `check_in_status` enum('UNCHECKED','CHECKED_IN') COLLATE utf8mb4_unicode_ci DEFAULT 'UNCHECKED',
  `seat_active` tinyint DEFAULT '1',
  `checked_in_at` datetime DEFAULT NULL,
  `checked_in_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `qr_code` (`qr_code`),
  UNIQUE KEY `uk_trip_seat` (`trip_id`,`seat_code`,`seat_active`),
  KEY `fk_ticket_booking` (`booking_id`),
  CONSTRAINT `fk_ticket_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table booking_db.tickets: ~7 rows (approximately)
INSERT INTO `tickets` (`id`, `booking_id`, `trip_id`, `seat_code`, `passenger_name`, `ticket_price`, `qr_code`, `check_in_status`, `seat_active`, `checked_in_at`, `checked_in_by`) VALUES
	(1, 1, 1, 'A01', 'Hoàng Khách Hàng', 320000.00, 'GC-BK20261106-0001-T0001-A01-VGVM7C', 'UNCHECKED', 1, NULL, NULL),
	(2, 1, 1, 'A02', 'Nguyễn Thị Bạn', 320000.00, 'GC-BK20261106-0001-T0001-A02-5IAI1H', 'UNCHECKED', 1, NULL, NULL),
	(3, 2, 1, 'A10', 'Nguyễn Quản Trị', 320000.00, 'GC-BK20261202-3259-T0001-A10-6HK68F', 'UNCHECKED', 1, NULL, NULL);

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for payment_db
CREATE DATABASE IF NOT EXISTS `payment_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `payment_db`;

-- Dumping structure for table payment_db.payments
CREATE TABLE IF NOT EXISTS `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `booking_code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` enum('VNPAY','MOMO','CASH','BANK_TRANSFER') COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('PENDING','SUCCESS','FAILED','REFUNDED') COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table payment_db.payments: ~6 rows (approximately)
INSERT INTO `payments` (`id`, `booking_id`, `booking_code`, `payment_method`, `amount`, `status`, `transaction_id`, `paid_at`, `created_at`) VALUES
	(1, 1, 'BK20261106-0001', 'VNPAY', 640000.00, 'SUCCESS', 'VNPAY-TRANS-99887766', '2026-12-01 23:56:18', '2026-12-01 23:56:18'),
	(2, 2, 'BK20261202-3259', 'BANK_TRANSFER', 320000.00, 'SUCCESS', 'MB-1796183928957', '2026-12-02 10:58:48', '2026-12-02 10:58:48');

-- Dumping structure for table payment_db.payment_logs
CREATE TABLE IF NOT EXISTS `payment_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `payment_id` int NOT NULL,
  `gateway_response` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_log_payment` (`payment_id`),
  CONSTRAINT `fk_log_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table payment_db.payment_logs: ~6 rows (approximately)
INSERT INTO `payment_logs` (`id`, `payment_id`, `gateway_response`, `created_at`) VALUES
	(1, 1, '{"vnp_ResponseCode":"00","vnp_TransactionNo":"1429988","vnp_Amount":"64000000","vnp_BankCode":"NCB"}', '2026-12-01 23:56:18'),
	(2, 2, '{"received_at":"2026-12-02T03:58:48.963Z","bank_code":"MBBANK","amount_paid":320000,"raw_body":{"payment_id":2,"transaction_id":"MB-1796183928957","gateway_status":"SUCCESS","bank_code":"MBBANK","amount_paid":320000}}', '2026-12-02 10:58:48');

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for notification_db
CREATE DATABASE IF NOT EXISTS `notification_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `notification_db`;

-- Dumping structure for table notification_db.notifications
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `booking_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recipient_email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recipient_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('BOOKING_CONFIRM','REFUND_NOTICE','TRIP_REMINDER','DISPATCH_ALERT','SYSTEM') COLLATE utf8mb4_unicode_ci NOT NULL,
  `channel` enum('EMAIL','SMS','IN_APP') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EMAIL',
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('PENDING','SENT','FAILED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `preview_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `error_message` text COLLATE utf8mb4_unicode_ci,
  `sent_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table notification_db.notifications: ~3 rows (approximately)
INSERT INTO `notifications` (`id`, `user_id`, `booking_code`, `recipient_email`, `recipient_phone`, `type`, `channel`, `subject`, `content`, `status`, `preview_url`, `error_message`, `sent_at`, `created_at`) VALUES
	(1, 4, 'BK20261106-0001', 'khachhang@gmail.com', '0903000001', 'BOOKING_CONFIRM', 'EMAIL', '[GreenC] Xác nhận vé điện tử #BK20261106-0001 (Hà Nội - Sa Pa)', 'Đặt vé thành công 2 ghế A01, A02 chuyến Hà Nội -> Sa Pa. Tổng tiền: 640.000 VNĐ.', 'SENT', NULL, NULL, '2026-12-01 23:56:18', '2026-12-01 23:56:18'),
	(2, 1, 'BK20261202-3259', 'admin@vexere.com', '0901000001', 'BOOKING_CONFIRM', 'EMAIL', '[GreenC] Xác nhận vé điện tử #BK20261202-3259 (Bến xe Mỹ Đình → Bến xe Sa Pa)', 'Xin chào Nguyễn Quản Trị, đơn đặt vé #BK20261202-3259 (Bến xe Mỹ Đình → Bến xe Sa Pa - 10:40) gồm 1 ghế đã được xác nhận. Tổng tiền: 320.000 VNĐ.', 'SENT', 'https://ethereal.email/message/aw-Xej8s.MMEZD5Xaw-Xf8tEX3gchfQ4AAAAAUySwkqAoADON0QG7XeYlOs', NULL, '2026-12-02 10:58:54', '2026-12-02 10:58:49'),
	(5, 1, 'BK20261202-3259', 'admin@vexere.com', '', 'BOOKING_CONFIRM', 'EMAIL', '[GreenC] Xác nhận vé điện tử #BK20261202-3259 (Hà Nội (Bến xe Mỹ Đình) → Lào Cai (Bến xe Sa Pa))', 'Xin chào Nguyễn Quản Trị, đơn đặt vé #BK20261202-3259 (Hà Nội (Bến xe Mỹ Đình) → Lào Cai (Bến xe Sa Pa) - 3/12/2026 10:40) gồm 1 ghế đã được xác nhận. Tổng tiền: 320.000 VNĐ.', 'SENT', 'https://ethereal.email/message/axlaMBhudp.tIgnFaxlaNMtEX3gcjGRaAAAAAaqD8LY.2FPHyjXUE7Af.Bg', NULL, '2026-12-09 20:40:04', '2026-12-09 20:39:46');

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for voucher_db
CREATE DATABASE IF NOT EXISTS `voucher_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `voucher_db`;

-- Dumping structure for table voucher_db.vouchers
CREATE TABLE IF NOT EXISTS `vouchers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_type` enum('PERCENT','FIXED') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `max_discount_amount` decimal(10,2) DEFAULT NULL,
  `min_order_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `route_filter` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usage_limit` int NOT NULL DEFAULT '100',
  `used_count` int NOT NULL DEFAULT '0',
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `per_user_limit` int NOT NULL DEFAULT '1' COMMENT 'So lan moi tai khoan duoc su dung; 0 = khong gioi han',
  `allow_stack` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Cho phep ket hop voi voucher khac',
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table voucher_db.vouchers: ~5 rows (approximately)
INSERT INTO `vouchers` (`id`, `code`, `title`, `description`, `discount_type`, `discount_value`, `max_discount_amount`, `min_order_amount`, `route_filter`, `usage_limit`, `used_count`, `start_date`, `end_date`, `is_active`, `created_at`, `per_user_limit`, `allow_stack`) VALUES
	(1, 'CHAOBANMOI', 'Chào bạn mới - Giảm 20%', 'Giảm 20% tối đa 100.000đ cho mọi tuyến đường EcoBus', 'PERCENT', 20.00, 100000.00, 150000.00, NULL, 500, 0, '2026-01-01 00:00:00', '2027-12-31 23:59:59', 1, '2026-12-01 23:56:18', 1, 0),
	(2, 'VEXETET50', 'Ưu đãi vé xe - Giảm thẳng 50K', 'Giảm trực tiếp 50.000đ cho đơn đặt vé từ 300.000đ trở lên', 'FIXED', 50000.00, NULL, 300000.00, NULL, 200, 0, '2026-01-01 00:00:00', '2027-12-31 23:59:59', 1, '2026-12-01 23:56:18', 1, 0),
	(3, 'SAPA2026', 'Khám phá Sa Pa - Giảm 15%', 'Áp dụng riêng cho các chuyến xe đi Sa Pa, giảm tối đa 120.000đ', 'PERCENT', 15.00, 120000.00, 200000.00, 'Sa Pa', 150, 0, '2026-01-01 00:00:00', '2027-12-31 23:59:59', 1, '2026-12-01 23:56:18', 1, 0),
	(4, 'SALEGIUATHANG1226', 'Sale giữa tháng 12 năm 2026', 'tháng cuối năm đi xe giá rẻ khong lo về chất lượng', 'PERCENT', 30.00, 100000.00, 0.00, 'Bến xe Mỹ Đình → Bến xe Sa Pa', 1, 0, '2026-12-05 09:21:00', '2026-12-20 09:21:00', 0, '2026-12-05 09:21:37', 1, 0),
	(5, 'VENHA122026', 'Về nhà cuối năm cùng GreenC với mã giảm giá siêu sâu, siêu nhiều', 'Về nhà cuối năm cùng GreenC với mã giảm giá siêu sâu, siêu nhiều', 'PERCENT', 50.00, 300000.00, 0.00, NULL, 100, 0, '2026-12-01 11:33:00', '2026-12-31 11:33:00', 1, '2026-12-09 11:33:42', 1, 0);

-- Dumping structure for table voucher_db.voucher_usages
CREATE TABLE IF NOT EXISTS `voucher_usages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `voucher_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `booking_code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  `used_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_voucher_booking` (`voucher_id`,`booking_code`),
  UNIQUE KEY `uk_booking_single_voucher` (`booking_code`),
  CONSTRAINT `fk_usage_voucher` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table voucher_db.voucher_usages: ~0 rows (approximately)

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for dispatch_db
CREATE DATABASE IF NOT EXISTS `dispatch_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dispatch_db`;

-- Dumping structure for table dispatch_db.driver_assignments
CREATE TABLE IF NOT EXISTS `driver_assignments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trip_id` int NOT NULL,
  `driver_id` int NOT NULL,
  `driver_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bus_plate` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shift_date` date NOT NULL,
  `departure_time` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ASSIGNED','IN_PROGRESS','COMPLETED','DELAYED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ASSIGNED',
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `assigned_by` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table dispatch_db.driver_assignments: ~90 rows (approximately)
INSERT INTO `driver_assignments` (`id`, `trip_id`, `driver_id`, `driver_name`, `bus_plate`, `route_name`, `shift_date`, `departure_time`, `status`, `notes`, `assigned_by`, `created_at`, `updated_at`) VALUES
	(1, 1, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Hà Nội (BX Mỹ Đình) → Sa Pa', '2026-12-02', '22:00', 'IN_PROGRESS', 'Xe Limousine VIP 34 phòng - Chạy cao tốc Nội Bài Lào Cai', 1, '2026-12-01 23:56:18', '2026-12-01 23:56:18'),
	(2, 2, 3, 'Lê Văn Tài (Tài xế 2)', '51B-123.45', 'TP.HCM (BX Miền Đông) → Đà Lạt', '2026-12-03', '23:00', 'ASSIGNED', 'Kiểm tra kỹ phanh và lốp trước khi xuất bến', 1, '2026-12-01 23:56:18', '2026-12-01 23:56:18'),
	(3, 32, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-10', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(4, 31, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-09', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(5, 30, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-08', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(6, 29, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-07', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(7, 28, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-06', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(8, 27, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-05', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(9, 26, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-04', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(10, 25, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-03', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(11, 24, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-02', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(12, 23, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2027-01-01', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(13, 22, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-31', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(14, 21, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-30', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(15, 20, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-29', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(16, 19, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-28', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(17, 18, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-27', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(18, 17, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-26', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(19, 16, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-25', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(20, 15, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-24', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(21, 14, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-23', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(22, 13, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-22', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(23, 12, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-21', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(24, 11, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-20', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(25, 10, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-19', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(26, 9, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-18', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(27, 8, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-17', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(28, 7, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-16', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(29, 6, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-15', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(30, 5, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-14', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(31, 4, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-13', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(32, 3, 2, 'Trần Văn Lái (Tài xế 1)', '29B-998.88', 'Bến xe Miền Đông (Hồ Chí Minh) → Bến xe Liên Tỉnh Đà Lạt (Lâm Đồng)', '2026-12-12', '05:00', 'ASSIGNED', 'Đồng bộ từ chuyến được sinh bởi lịch định kỳ', NULL, '2026-12-11 20:09:23', '2026-12-11 20:09:23'),
	(33, 33, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-13', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(34, 34, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-14', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(35, 35, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-15', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(36, 36, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-16', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(37, 37, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-17', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(38, 38, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-18', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(39, 39, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-19', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(40, 40, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-20', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(41, 41, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-21', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(42, 42, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-22', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(43, 43, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-23', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(44, 44, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-24', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(45, 45, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-25', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(46, 46, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-26', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(47, 47, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-27', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(48, 48, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-28', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(49, 49, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-29', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(50, 50, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-30', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(51, 51, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-31', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(52, 52, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-01', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(53, 53, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-02', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(54, 54, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-03', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(55, 55, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-04', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(56, 56, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-05', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(57, 57, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-06', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(58, 58, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-07', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(59, 59, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-08', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(60, 60, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-09', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(61, 61, 3, 'Lê Văn Tài (Tài xế 2)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-10', '06:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:43', '2026-12-12 10:17:43'),
	(62, 62, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-13', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(63, 63, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-14', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(64, 64, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-15', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(65, 65, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-16', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(66, 66, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-17', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(67, 67, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-18', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(68, 68, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-19', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(69, 69, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-20', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(70, 70, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-21', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(71, 71, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-22', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(72, 72, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-23', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(73, 73, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-24', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(74, 74, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-25', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(75, 75, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-26', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(76, 76, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-27', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(77, 77, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-28', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(78, 78, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-29', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(79, 79, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-30', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(80, 80, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2026-12-31', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(81, 81, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-01', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(82, 82, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-02', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(83, 83, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-03', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(84, 84, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-04', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(85, 85, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-05', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(86, 86, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-06', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(87, 87, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-07', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(88, 88, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-08', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(89, 89, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-09', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44'),
	(90, 90, 2, 'Trần Văn Lái (Tài xế 1)', '29B-458.12', 'Bến xe Sa Pa (Lào Cai) → Bến xe Mỹ Đình (Hà Nội)', '2027-01-10', '18:00', 'ASSIGNED', 'Tự động phân công từ lịch chạy', NULL, '2026-12-12 10:17:44', '2026-12-12 10:17:44');

-- Dumping structure for table dispatch_db.journey_logs
CREATE TABLE IF NOT EXISTS `journey_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `checkpoint_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` enum('DEPARTED','REST_STOP','INCIDENT','ARRIVED') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `logged_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_log_assignment` (`assignment_id`),
  CONSTRAINT `fk_log_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `driver_assignments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table dispatch_db.journey_logs: ~2 rows (approximately)
INSERT INTO `journey_logs` (`id`, `assignment_id`, `checkpoint_name`, `event_type`, `description`, `latitude`, `longitude`, `logged_at`) VALUES
	(1, 1, 'Bến xe Mỹ Đình, Hà Nội', 'DEPARTED', 'Xe xuất bến đúng giờ, đủ 18/20 hành khách đã check-in QR.', 21.0285110, 105.7782230, '2026-12-01 23:56:18'),
	(2, 1, 'Trạm dừng nghỉ Km57 Cao tốc NB-LC', 'REST_STOP', 'Xe dừng nghỉ 15 phút cho hành khách vệ sinh và ăn nhẹ.', 21.4832100, 105.2314500, '2026-12-01 23:56:18');

SET FOREIGN_KEY_CHECKS = 1;


-- Dumping database structure for analytic_db
CREATE DATABASE IF NOT EXISTS `analytic_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `analytic_db`;

-- Dumping structure for table analytic_db.daily_revenue_stats
CREATE TABLE IF NOT EXISTS `daily_revenue_stats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `stat_date` date NOT NULL,
  `total_bookings` int NOT NULL DEFAULT '0',
  `total_tickets` int NOT NULL DEFAULT '0',
  `gross_revenue` decimal(14,2) NOT NULL DEFAULT '0.00',
  `refund_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_revenue` decimal(14,2) NOT NULL DEFAULT '0.00',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stat_date` (`stat_date`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table analytic_db.daily_revenue_stats: ~7 rows (approximately)
INSERT INTO `daily_revenue_stats` (`id`, `stat_date`, `total_bookings`, `total_tickets`, `gross_revenue`, `refund_amount`, `net_revenue`, `updated_at`) VALUES
	(1, '2026-11-18', 24, 38, 12160000.00, 320000.00, 11840000.00, '2026-12-01 23:56:18'),
	(2, '2026-11-19', 29, 45, 14400000.00, 0.00, 14400000.00, '2026-12-01 23:56:18'),
	(3, '2026-11-20', 31, 52, 16640000.00, 640000.00, 16000000.00, '2026-12-01 23:56:18'),
	(4, '2026-11-21', 42, 68, 21760000.00, 320000.00, 21440000.00, '2026-12-01 23:56:18'),
	(5, '2026-11-22', 48, 79, 25280000.00, 960000.00, 24320000.00, '2026-12-01 23:56:18'),
	(6, '2026-11-23', 35, 56, 17920000.00, 0.00, 17920000.00, '2026-12-01 23:56:18'),
	(7, '2026-11-24', 39, 62, 19840000.00, 320000.00, 19520000.00, '2026-12-01 23:56:18');

-- Dumping structure for table analytic_db.driver_performance_stats
CREATE TABLE IF NOT EXISTS `driver_performance_stats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `driver_id` int NOT NULL,
  `driver_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed_trips` int NOT NULL DEFAULT '0',
  `delayed_trips` int NOT NULL DEFAULT '0',
  `avg_rating` decimal(3,2) NOT NULL DEFAULT '5.00',
  `total_passengers_carried` int NOT NULL DEFAULT '0',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `driver_id` (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table analytic_db.driver_performance_stats: ~2 rows (approximately)
INSERT INTO `driver_performance_stats` (`id`, `driver_id`, `driver_name`, `completed_trips`, `delayed_trips`, `avg_rating`, `total_passengers_carried`, `updated_at`) VALUES
	(1, 2, 'Trần Văn Lái (Tài xế 1)', 48, 1, 4.95, 890, '2026-12-01 23:56:18'),
	(2, 3, 'Lê Văn Tài (Tài xế 2)', 41, 2, 4.82, 745, '2026-12-01 23:56:18');

-- Dumping structure for table analytic_db.route_performance_stats
CREATE TABLE IF NOT EXISTS `route_performance_stats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `route_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_trips` int NOT NULL DEFAULT '0',
  `total_seats_capacity` int NOT NULL DEFAULT '0',
  `seats_sold` int NOT NULL DEFAULT '0',
  `occupancy_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `total_revenue` decimal(14,2) NOT NULL DEFAULT '0.00',
  `avg_rating` decimal(3,2) NOT NULL DEFAULT '5.00',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `route_name` (`route_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table analytic_db.route_performance_stats: ~4 rows (approximately)
INSERT INTO `route_performance_stats` (`id`, `route_name`, `total_trips`, `total_seats_capacity`, `seats_sold`, `occupancy_rate`, `total_revenue`, `avg_rating`, `updated_at`) VALUES
	(1, 'Hà Nội (BX Mỹ Đình) → Sa Pa', 45, 900, 810, 90.00, 259200000.00, 4.92, '2026-12-01 23:56:18'),
	(2, 'TP.HCM (BX Miền Đông) → Đà Lạt', 38, 760, 665, 87.50, 212800000.00, 4.85, '2026-12-01 23:56:18'),
	(3, 'Hà Nội → Hải Phòng (Limousine)', 60, 720, 612, 85.00, 122400000.00, 4.78, '2026-12-01 23:56:18'),
	(4, 'TP.HCM → Nha Trang', 28, 560, 448, 80.00, 156800000.00, 4.70, '2026-12-01 23:56:18');

SET FOREIGN_KEY_CHECKS = 1;


SET FOREIGN_KEY_CHECKS = 1;
