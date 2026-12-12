-- GreenC database initialization
-- Canonical schema and seed data merged from database(new).sql.
-- MySQL 8.0+ / 8.4
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
