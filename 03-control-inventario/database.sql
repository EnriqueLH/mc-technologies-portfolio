CREATE DATABASE IF NOT EXISTS mc_technologies_03_control_inventario CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_03_control_inventario;
CREATE TABLE IF NOT EXISTS `productos` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `sku` VARCHAR(255) NOT NULL,
  `categoria` VARCHAR(255) NOT NULL,
  `cantidad` INT NOT NULL,
  `precio` DECIMAL(12,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
