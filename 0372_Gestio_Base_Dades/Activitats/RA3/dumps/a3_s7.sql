DROP DATABASE IF EXISTS `centre_formacio`;
CREATE DATABASE `centre_formacio` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;
USE `centre_formacio`;

DROP TABLE IF EXISTS `MATRICULA`;
DROP TABLE IF EXISTS `EDICIO`;
DROP TABLE IF EXISTS `ALUMNE`;
DROP TABLE IF EXISTS `AULA`;
DROP TABLE IF EXISTS `PROFESSOR`;
DROP TABLE IF EXISTS `CURS`;

CREATE TABLE `CURS` (
    `id_curs` INT AUTO_INCREMENT PRIMARY KEY,
    `codi` VARCHAR(50) NOT NULL,
    `nom` VARCHAR(100) NOT NULL,
    `hores` SMALLINT,
    UNIQUE (`codi`),
    CONSTRAINT `ck_curs_hores` CHECK (`hores` IS NULL OR `hores` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `PROFESSOR` (
    `id_professor` INT AUTO_INCREMENT PRIMARY KEY,
    `dni_nie` VARCHAR(9) NOT NULL,
    `nom` VARCHAR(50) NOT NULL,
    `cognoms` VARCHAR(100) NOT NULL,
    `email` VARCHAR(200),
    UNIQUE (`email`),
    UNIQUE (`dni_nie`),
    CONSTRAINT `ck_prof_valid_nif` CHECK (
        CHAR_LENGTH(`dni_nie`) = 9 AND (
            (
                LEFT(`dni_nie`, 1) IN ('X','Y','Z')
                AND SUBSTRING(`dni_nie`, 2, 7) BETWEEN '0000000' AND '9999999'
                AND RIGHT(`dni_nie`, 1) = SUBSTRING('TRWAGMYFPDXBNJZSQVHLCKE', (
                    CONCAT(
                        CASE LEFT(`dni_nie`, 1)
                            WHEN 'X' THEN '0'
                            WHEN 'Y' THEN '1'
                            WHEN 'Z' THEN '2'
                        END, SUBSTRING(`dni_nie`, 2, 7)
                    ) % 23) + 1, 1)
            )
            OR
            (
                LEFT(`dni_nie`, 1) BETWEEN '0' AND '9'
                AND LEFT(`dni_nie`, 8) BETWEEN '00000000' AND '99999999'
                AND RIGHT(`dni_nie`, 1) = SUBSTRING('TRWAGMYFPDXBNJZSQVHLCKE', (LEFT(`dni_nie`, 8) % 23) + 1, 1)
            )
        )
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `AULA` (
    `id_aula` INT AUTO_INCREMENT PRIMARY KEY,
    `codi` VARCHAR(30) NOT NULL,
    `capacitat` SMALLINT,
    UNIQUE (`codi`),
    CONSTRAINT `ck_aula_capacitat` CHECK (`capacitat` IS NULL OR `capacitat` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `ALUMNE` (
    `id_alumne` INT AUTO_INCREMENT PRIMARY KEY,
    `dni_nie` VARCHAR(9) NOT NULL,
    `nom` VARCHAR(50) NOT NULL,
    `cognoms` VARCHAR(100) NOT NULL,
    `email` VARCHAR(200),
    UNIQUE (`dni_nie`),
    UNIQUE (`email`),
    CONSTRAINT `ck_alum_valid_nif` CHECK (
        CHAR_LENGTH(`dni_nie`) = 9 AND (
            (
                LEFT(`dni_nie`, 1) IN ('X','Y','Z')
                AND SUBSTRING(`dni_nie`, 2, 7) BETWEEN '0000000' AND '9999999'
                AND RIGHT(`dni_nie`, 1) = SUBSTRING('TRWAGMYFPDXBNJZSQVHLCKE', (
                    CONCAT(
                        CASE LEFT(`dni_nie`, 1)
                            WHEN 'X' THEN '0'
                            WHEN 'Y' THEN '1'
                            WHEN 'Z' THEN '2'
                        END, SUBSTRING(`dni_nie`, 2, 7)
                    ) % 23) + 1, 1)
            )
            OR
            (
                LEFT(`dni_nie`, 1) BETWEEN '0' AND '9'
                AND LEFT(`dni_nie`, 8) BETWEEN '00000000' AND '99999999'
                AND RIGHT(`dni_nie`, 1) = SUBSTRING('TRWAGMYFPDXBNJZSQVHLCKE', (LEFT(`dni_nie`, 8) % 23) + 1, 1)
            )
        )
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `EDICIO` (
    `id_edicio` INT AUTO_INCREMENT PRIMARY KEY,
    `data_inici` DATE NOT NULL,
    `data_fi` DATE,
    `id_curs` INT NOT NULL,
    `id_professor` INT NOT NULL,
    `id_aula` INT NOT NULL,
    CONSTRAINT `ck_edicio_dates` CHECK (`data_fi` IS NULL OR `data_fi` >= `data_inici`),
    CONSTRAINT `fk_edicio_curs` FOREIGN KEY (`id_curs`) REFERENCES `CURS`(`id_curs`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_edicio_professor` FOREIGN KEY (`id_professor`) REFERENCES `PROFESSOR`(`id_professor`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_edicio_aula` FOREIGN KEY (`id_aula`) REFERENCES `AULA`(`id_aula`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `MATRICULA` (
    `id_matricula` INT AUTO_INCREMENT PRIMARY KEY,
    `id_alumne` INT NOT NULL,
    `id_edicio` INT NOT NULL,
    `data_matricula` DATE NOT NULL,
    `qualificacio_final` DECIMAL(4,2),
    UNIQUE (`id_alumne`, `id_edicio`),
    CONSTRAINT `ck_matricula_nota` CHECK (`qualificacio_final` IS NULL OR (`qualificacio_final` >= 0 AND `qualificacio_final` <= 10)),
    CONSTRAINT `fk_matricula_alumne` FOREIGN KEY (`id_alumne`) REFERENCES `ALUMNE`(`id_alumne`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_matricula_edicio` FOREIGN KEY (`id_edicio`) REFERENCES `EDICIO`(`id_edicio`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;