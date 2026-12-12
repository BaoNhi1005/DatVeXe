-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
