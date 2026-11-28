CREATE DATABASE IF NOT EXISTS mc_technologies_11_catalogo_productos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_11_catalogo_productos;
CREATE TABLE IF NOT EXISTS `catalogo` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `categoria` VARCHAR(255) NOT NULL,
  `descripcion` TEXT NULL,
  `precio` DECIMAL(12,2) NOT NULL,
  `disponible` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
