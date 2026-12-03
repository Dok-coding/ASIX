DROP DATABASE IF EXISTS `inscripcions_cursos`;
CREATE DATABASE `inscripcions_cursos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;
USE `inscripcions_cursos`;

DROP TABLE IF EXISTS `INSCRIPCIO`;
DROP TABLE IF EXISTS `EDICIO`;
DROP TABLE IF EXISTS `PROFESSOR`;
DROP TABLE IF EXISTS `CURS`;
DROP TABLE IF EXISTS `ALUMNE`;

CREATE TABLE `ALUMNE` (
    `id_alumne` INT AUTO_INCREMENT PRIMARY KEY,
    `nom` VARCHAR(100) NOT NULL,
    `email` VARCHAR(200) NOT NULL,
    UNIQUE KEY `email_uk` (`email`),
    CONSTRAINT `email_ck` CHECK (`email` LIKE '%@%.%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `CURS` (
    `id_curs` INT AUTO_INCREMENT PRIMARY KEY,
    `nom` VARCHAR(100) NOT NULL,
    `preu_base` DECIMAL(8,2) NOT NULL,
    CONSTRAINT `ck_preu` CHECK (`preu_base` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `PROFESSOR` (
    `id_professor` INT AUTO_INCREMENT PRIMARY KEY,
    `nom` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `EDICIO` (
    `id_edicio` INT AUTO_INCREMENT PRIMARY KEY,
    `data_inici` DATE NOT NULL,
    `id_curs` INT NOT NULL,
    `id_professor` INT NOT NULL,
    CONSTRAINT `fk_curs` FOREIGN KEY (`id_curs`) REFERENCES `CURS`(`id_curs`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_professor` FOREIGN KEY (`id_professor`) REFERENCES `PROFESSOR`(`id_professor`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `INSCRIPCIO` (
    `id_alumne` INT NOT NULL,
    `id_edicio` INT NOT NULL,
    `data_inscripcio` DATE NOT NULL,
    `import_aplicat` DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (`id_alumne`, `id_edicio`),
    CONSTRAINT `ck_import` CHECK (`import_aplicat` >= 0),
    CONSTRAINT `fk_alumne` FOREIGN KEY (`id_alumne`) REFERENCES `ALUMNE`(`id_alumne`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_edicio` FOREIGN KEY (`id_edicio`) REFERENCES `EDICIO`(`id_edicio`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;