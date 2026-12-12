-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
