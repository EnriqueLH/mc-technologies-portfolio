CREATE DATABASE IF NOT EXISTS mc_technologies_16_gestor_proyectos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_16_gestor_proyectos;
CREATE TABLE IF NOT EXISTS `tareas` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `titulo` VARCHAR(255) NOT NULL,
  `proyecto` VARCHAR(255) NOT NULL,
  `responsable` VARCHAR(255) NOT NULL,
  `fecha_limite` DATE NULL,
  `estado` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
