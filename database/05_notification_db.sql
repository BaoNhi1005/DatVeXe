-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
