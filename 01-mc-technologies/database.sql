CREATE DATABASE IF NOT EXISTS mc_technologies_01_mc_technologies_digital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_01_mc_technologies_digital;
CREATE TABLE IF NOT EXISTS `leads` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `correo` VARCHAR(255) NOT NULL,
  `telefono` VARCHAR(255) NULL,
  `servicio` VARCHAR(255) NULL,
  `mensaje` TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
