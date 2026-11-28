CREATE DATABASE IF NOT EXISTS mc_technologies_10_facturacion CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_10_facturacion;
CREATE TABLE IF NOT EXISTS `facturas` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `folio` VARCHAR(255) NOT NULL,
  `cliente` VARCHAR(255) NOT NULL,
  `fecha` DATE NOT NULL,
  `subtotal` DECIMAL(12,2) NOT NULL,
  `total` DECIMAL(12,2) NOT NULL,
  `estado` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
