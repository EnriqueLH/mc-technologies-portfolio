CREATE DATABASE IF NOT EXISTS mc_technologies_02_crm_clientes CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mc_technologies_02_crm_clientes;
CREATE TABLE IF NOT EXISTS `clientes` (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `correo` VARCHAR(255) NOT NULL,
  `telefono` VARCHAR(255) NULL,
  `empresa` VARCHAR(255) NULL,
  `estado` VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
