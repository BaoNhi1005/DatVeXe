-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
