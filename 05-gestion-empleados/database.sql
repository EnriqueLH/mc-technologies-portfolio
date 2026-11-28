CREATE DATABASE IF NOT EXISTS mc_technologies_05_gestion_empleados CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_05_gestion_empleados;
CREATE TABLE IF NOT EXISTS `empleados` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `puesto` VARCHAR(255) NOT NULL,
  `correo` VARCHAR(255) NOT NULL,
  `telefono` VARCHAR(255) NULL,
  `fecha_ingreso` DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
