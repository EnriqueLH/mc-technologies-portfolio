CREATE DATABASE IF NOT EXISTS mc_technologies_20_erp_empresarial CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_20_erp_empresarial;
CREATE TABLE IF NOT EXISTS `registros` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `tipo` VARCHAR(255) NOT NULL,
  `folio` VARCHAR(255) NOT NULL,
  `area` VARCHAR(255) NOT NULL,
  `responsable` VARCHAR(255) NOT NULL,
  `importe` DECIMAL(12,2) NULL,
  `estado` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
