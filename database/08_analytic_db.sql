-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
