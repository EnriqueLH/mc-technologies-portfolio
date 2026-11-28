CREATE DATABASE IF NOT EXISTS mc_technologies_09_panel_administrativo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_09_panel_administrativo;
CREATE TABLE IF NOT EXISTS `solicitudes` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `titulo` VARCHAR(255) NOT NULL,
  `area` VARCHAR(255) NOT NULL,
  `responsable` VARCHAR(255) NOT NULL,
  `estado` VARCHAR(255) NOT NULL,
  `detalle` TEXT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
