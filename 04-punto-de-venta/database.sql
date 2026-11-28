CREATE DATABASE IF NOT EXISTS mc_technologies_04_punto_de_venta CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_04_punto_de_venta;
CREATE TABLE IF NOT EXISTS `ventas` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `folio` VARCHAR(255) NOT NULL,
  `cliente` VARCHAR(255) NULL,
  `producto` VARCHAR(255) NOT NULL,
  `cantidad` INT NOT NULL,
  `total` DECIMAL(12,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
