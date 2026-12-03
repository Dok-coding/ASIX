DROP DATABASE IF EXISTS `projectes_treball`;
CREATE DATABASE `projectes_treball` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;
USE `projectes_treball`;

DROP TABLE IF EXISTS `REGISTRE_HORES`;
DROP TABLE IF EXISTS `ASSIGNACIO_TASCA`;
DROP TABLE IF EXISTS `TASCA_ETIQUETA`;
DROP TABLE IF EXISTS `TASCA`;
DROP TABLE IF EXISTS `SPRINT`;
DROP TABLE IF EXISTS `PROJECTE`;
DROP TABLE IF EXISTS `ETIQUETA`;
DROP TABLE IF EXISTS `EMPLEAT`;
DROP TABLE IF EXISTS `CLIENT`;

CREATE TABLE `CLIENT` (
    `id_client` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `rao_social` VARCHAR(255) NOT NULL,
    `nif` VARCHAR(20) NOT NULL,
    `email` VARCHAR(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `EMPLEAT` (
    `id_empleat` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `nom` VARCHAR(255) NOT NULL,
    `cognoms` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `data_alta` DATE NOT NULL,
    `actiu` BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `ETIQUETA` (
    `id_etiqueta` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `nom` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `PROJECTE` (
    `id_projecte` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `id_client` INT UNSIGNED NOT NULL,
    `id_responsable` INT UNSIGNED NOT NULL,
    `codi` VARCHAR(50) NOT NULL,
    `nom` VARCHAR(255) NOT NULL,
    `data_inici` DATE NOT NULL,
    `data_fi_prevista` DATE,
    `estat` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `SPRINT` (
    `id_projecte` INT UNSIGNED NOT NULL,
    `numero_sprint` INT UNSIGNED NOT NULL,
    `nom` VARCHAR(255) NOT NULL,
    `data_inici` DATE NOT NULL,
    `data_fi` DATE NOT NULL,
    `estat` VARCHAR(50) NOT NULL,
    PRIMARY KEY (`id_projecte`, `numero_sprint`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `TASCA` (
    `id_tasca` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `id_projecte` INT UNSIGNED NOT NULL,
    `numero_sprint` INT UNSIGNED,
    `titol` VARCHAR(255) NOT NULL,
    `descripcio` TEXT,
    `prioritat` VARCHAR(50) NOT NULL,
    `estat` VARCHAR(50) NOT NULL,
    `estimacio_minuts` INT UNSIGNED,
    `data_limit` DATE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `TASCA_ETIQUETA` (
    `id_tasca` INT UNSIGNED NOT NULL,
    `id_etiqueta` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_tasca`, `id_etiqueta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `ASSIGNACIO_TASCA` (
    `id_empleat` INT UNSIGNED NOT NULL,
    `id_tasca` INT UNSIGNED NOT NULL,
    `data_assignacio` DATE NOT NULL,
    `minuts_assignats` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_empleat`, `id_tasca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `REGISTRE_HORES` (
    `id_registre` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `id_tasca` INT UNSIGNED NOT NULL,
    `id_empleat` INT UNSIGNED NOT NULL,
    `data_treball` DATE NOT NULL,
    `minuts` INT UNSIGNED NOT NULL,
    `descripcio` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

ALTER TABLE `SPRINT`
    ADD INDEX `idx_sprint_estat` (`estat`);

ALTER TABLE `PROJECTE`
    ADD INDEX `idx_projecte_client` (`id_client`),
    ADD INDEX `idx_projecte_responsable` (`id_responsable`),
    ADD INDEX `idx_projecte_estat` (`estat`);

ALTER TABLE `TASCA`
    ADD INDEX `idx_tasca_projecte` (`id_projecte`),
    ADD INDEX `idx_tasca_projecte_sprint` (`id_projecte`, `numero_sprint`),
    ADD INDEX `idx_tasca_estat_prioritat` (`estat`, `prioritat`);

ALTER TABLE `TASCA_ETIQUETA`
    ADD INDEX `idx_tasca_etiqueta_etiqueta` (`id_etiqueta`);

ALTER TABLE `ASSIGNACIO_TASCA`
    ADD INDEX `idx_assignacio_tasca` (`id_tasca`);

ALTER TABLE `REGISTRE_HORES`
    ADD INDEX `idx_registre_assignacio` (`id_empleat`, `id_tasca`),
    ADD INDEX `idx_registre_data` (`data_treball`);

ALTER TABLE `CLIENT`
    ADD CONSTRAINT `uk_client_email` UNIQUE KEY (`email`),
    ADD CONSTRAINT `uk_client_nif` UNIQUE KEY (`nif`);

ALTER TABLE `EMPLEAT`
    ADD CONSTRAINT `uk_empleat_email` UNIQUE KEY (`email`);

ALTER TABLE `SPRINT`
    ADD CONSTRAINT `uk_sprint_idnom` UNIQUE KEY (`id_projecte`, `nom`);

ALTER TABLE `ETIQUETA`
    ADD CONSTRAINT `uk_etiqueta_nom` UNIQUE KEY (`nom`);

ALTER TABLE `PROJECTE`
    ADD CONSTRAINT `uk_projecte_codi` UNIQUE KEY (`codi`);

ALTER TABLE `CLIENT`
    ADD CONSTRAINT `ck_client_email` CHECK (`email` LIKE '%@%.%');

ALTER TABLE `EMPLEAT`
    ADD CONSTRAINT `ck_empleat_email` CHECK (`email` LIKE '%@%.%');

ALTER TABLE `ASSIGNACIO_TASCA`
    ADD CONSTRAINT `ck_assignacio_minuts` CHECK (`minuts_assignats` > 0);

ALTER TABLE `REGISTRE_HORES`
    ADD CONSTRAINT `ck_registre_minuts` CHECK (`minuts` > 0 AND `minuts` % 15 = 0);

ALTER TABLE `PROJECTE`
    ADD CONSTRAINT `ck_projecte_data_fi` CHECK (`data_fi_prevista` IS NULL OR `data_fi_prevista` >= `data_inici`);

ALTER TABLE `SPRINT`
    ADD CONSTRAINT `ck_sprint_dates` CHECK (`data_fi` >= `data_inici`);

ALTER TABLE `TASCA`
    ADD CONSTRAINT `ck_tasca_estimacio` CHECK (`estimacio_minuts` IS NULL OR `estimacio_minuts` % 15 = 0);

ALTER TABLE `PROJECTE`
    ADD CONSTRAINT `fk_projecte_client` FOREIGN KEY (`id_client`) REFERENCES `CLIENT` (`id_client`) ON UPDATE CASCADE,
    ADD CONSTRAINT `fk_projecte_responsable` FOREIGN KEY (`id_responsable`) REFERENCES `EMPLEAT` (`id_empleat`) ON UPDATE CASCADE;

ALTER TABLE `SPRINT`
    ADD CONSTRAINT `fk_sprint_projecte` FOREIGN KEY (`id_projecte`) REFERENCES `PROJECTE` (`id_projecte`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `TASCA`
    ADD CONSTRAINT `fk_tasca_projecte` FOREIGN KEY (`id_projecte`) REFERENCES `PROJECTE` (`id_projecte`) ON UPDATE CASCADE,
    ADD CONSTRAINT `fk_tasca_sprint` FOREIGN KEY (`id_projecte`, `numero_sprint`) REFERENCES `SPRINT` (`id_projecte`, `numero_sprint`) ON UPDATE CASCADE;

ALTER TABLE `TASCA_ETIQUETA`
    ADD CONSTRAINT `fk_te_tasca` FOREIGN KEY (`id_tasca`) REFERENCES `TASCA` (`id_tasca`) ON DELETE CASCADE ON UPDATE CASCADE,
    ADD CONSTRAINT `fk_te_etiqueta` FOREIGN KEY (`id_etiqueta`) REFERENCES `ETIQUETA` (`id_etiqueta`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `ASSIGNACIO_TASCA`
    ADD CONSTRAINT `fk_at_tasca` FOREIGN KEY (`id_tasca`) REFERENCES `TASCA` (`id_tasca`) ON UPDATE CASCADE,
    ADD CONSTRAINT `fk_at_empleat` FOREIGN KEY (`id_empleat`) REFERENCES `EMPLEAT` (`id_empleat`) ON UPDATE CASCADE;

ALTER TABLE `REGISTRE_HORES`
    ADD CONSTRAINT `fk_registre_assignacio` FOREIGN KEY (`id_empleat`, `id_tasca`) REFERENCES `ASSIGNACIO_TASCA` (`id_empleat`, `id_tasca`) ON UPDATE CASCADE;