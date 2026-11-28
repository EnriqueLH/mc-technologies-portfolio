CREATE DATABASE IF NOT EXISTS mc_technologies_19_gestion_incidencias CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_19_gestion_incidencias;
CREATE TABLE IF NOT EXISTS `incidencias` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `titulo` VARCHAR(255) NOT NULL,
  `categoria` VARCHAR(255) NOT NULL,
  `reporta` VARCHAR(255) NOT NULL,
  `prioridad` VARCHAR(255) NOT NULL,
  `estado` VARCHAR(255) NOT NULL,
  `descripcion` TEXT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
