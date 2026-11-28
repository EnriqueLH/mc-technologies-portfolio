CREATE DATABASE IF NOT EXISTS mc_technologies_13_gestion_escolar CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_13_gestion_escolar;
CREATE TABLE IF NOT EXISTS `alumnos` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `matricula` VARCHAR(255) NOT NULL,
  `nombre` VARCHAR(255) NOT NULL,
  `correo` VARCHAR(255) NULL,
  `grupo` VARCHAR(255) NOT NULL,
  `estatus` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
