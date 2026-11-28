CREATE DATABASE IF NOT EXISTS mc_technologies_06_citas_reservaciones CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_06_citas_reservaciones;
CREATE TABLE IF NOT EXISTS `citas` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `cliente` VARCHAR(255) NOT NULL,
  `servicio` VARCHAR(255) NOT NULL,
  `fecha` DATE NOT NULL,
  `hora` VARCHAR(255) NOT NULL,
  `estado` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
