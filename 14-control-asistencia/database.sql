CREATE DATABASE IF NOT EXISTS mc_technologies_14_control_asistencia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_14_control_asistencia;
CREATE TABLE IF NOT EXISTS `asistencias` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `empleado` VARCHAR(255) NOT NULL,
  `fecha` DATE NOT NULL,
  `hora_entrada` VARCHAR(255) NOT NULL,
  `hora_salida` VARCHAR(255) NULL,
  `tipo` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
