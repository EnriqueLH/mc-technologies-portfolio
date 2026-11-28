CREATE DATABASE IF NOT EXISTS mc_technologies_08_control_ventas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_08_control_ventas;
CREATE TABLE IF NOT EXISTS `operaciones` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `folio` VARCHAR(255) NOT NULL,
  `vendedor` VARCHAR(255) NOT NULL,
  `cliente` VARCHAR(255) NOT NULL,
  `fecha` DATE NOT NULL,
  `importe` DECIMAL(12,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
