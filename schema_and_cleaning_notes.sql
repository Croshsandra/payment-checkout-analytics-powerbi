-- Payment Checkout Analytics: Final Table Structure
-- Note: Original ad-hoc cleaning queries were run in Workbench (via stg_01_deduped, stg_02_text_dates, stg_03_amounts)
-- without being saved as a separate .sql script. This file documents the final schema loaded into Power BI.

CREATE TABLE `clean_payment_checkout` (
  `checkout_session_id` longtext,
  `order_id` longtext,
  `payment_transaction_id` longtext,
  `customer_id` longtext,
  `customer_name` longtext,
  `checkout_ts` datetime DEFAULT NULL,
  `checkout_date` date DEFAULT NULL,
  `channel` varchar(12) NOT NULL DEFAULT '',
  `country` longtext,
  `currency` longtext,
  `total_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(13) NOT NULL DEFAULT '',
  `payment_gateway` varchar(14) NOT NULL DEFAULT '',
  `payment_status` varchar(9) NOT NULL DEFAULT '',
  `checkout_duration_sec` decimal(21,0) DEFAULT NULL,
  `payment_attempts` bigint unsigned DEFAULT NULL,
  `gateway_response_clean` longtext,
  `export_flag` longtext,
  `is_excluded_or_dup` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
