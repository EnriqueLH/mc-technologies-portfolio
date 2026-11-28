CREATE DATABASE IF NOT EXISTS mc_technologies_18_dashboard_indicadores CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_18_dashboard_indicadores;
CREATE TABLE IF NOT EXISTS `indicadores` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `area` VARCHAR(255) NOT NULL,
  `valor` DECIMAL(12,2) NOT NULL,
  `unidad` VARCHAR(255) NOT NULL,
  `fecha_corte` DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
