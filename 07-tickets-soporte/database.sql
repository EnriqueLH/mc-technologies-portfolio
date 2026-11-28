CREATE DATABASE IF NOT EXISTS mc_technologies_07_tickets_soporte CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_07_tickets_soporte;
CREATE TABLE IF NOT EXISTS `tickets` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `asunto` VARCHAR(255) NOT NULL,
  `solicitante` VARCHAR(255) NOT NULL,
  `prioridad` VARCHAR(255) NOT NULL,
  `estado` VARCHAR(255) NOT NULL,
  `descripcion` TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
