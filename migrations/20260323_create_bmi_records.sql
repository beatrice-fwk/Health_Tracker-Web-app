CREATE TABLE IF NOT EXISTS `bmi_records` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `user_id` INT(11) DEFAULT NULL,
  `weight_kg` DECIMAL(6,2) NOT NULL,
  `height_cm` DECIMAL(6,2) NOT NULL,
  `bmi_value` DECIMAL(5,2) NOT NULL,
  `bmi_category` VARCHAR(30) NOT NULL,
  `raw_input` TEXT DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_bmi_records_user_id` (`user_id`),
  KEY `idx_bmi_records_created_at` (`created_at`),
  CONSTRAINT `fk_bmi_records_user` FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
