-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
