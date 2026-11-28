CREATE DATABASE IF NOT EXISTS mc_technologies_17_plataforma_cursos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_17_plataforma_cursos;
CREATE TABLE IF NOT EXISTS `cursos` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `instructor` VARCHAR(255) NOT NULL,
  `duracion` INT NOT NULL,
  `modalidad` VARCHAR(255) NOT NULL,
  `estatus` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
