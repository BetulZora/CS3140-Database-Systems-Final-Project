-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema backyardia
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `backyardia` ;

-- -----------------------------------------------------
-- Schema backyardia
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `backyardia` DEFAULT CHARACTER SET utf8 ;
SHOW WARNINGS;
USE `backyardia` ;

-- -----------------------------------------------------
-- Table `people`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `people` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `people` (
  `idpeople` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `firstName` VARCHAR(45) NOT NULL,
  `lastName` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idpeople`))
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `employee`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `employee` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `employee` (
  `people_idpeople` INT UNSIGNED NOT NULL,
  `isFamily` TINYINT NOT NULL DEFAULT 1,
  `isCurrent` TINYINT NOT NULL DEFAULT 1,
  PRIMARY KEY (`people_idpeople`),
  CONSTRAINT `fk_employee_people1`
    FOREIGN KEY (`people_idpeople`)
    REFERENCES `people` (`idpeople`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `customer`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `customer` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `customer` (
  `phone_number` CHAR(10) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `personalnote` VARCHAR(200) NOT NULL,
  `firstcontact` DATE NOT NULL,
  `wayfound` VARCHAR(45) NOT NULL,
  `people_idpeople` INT UNSIGNED NOT NULL,
  `contact_employee` INT UNSIGNED NULL,
  `lastorderdate` DATE NULL,
  PRIMARY KEY (`people_idpeople`),
  INDEX `fk_customer_employee1_idx` (`contact_employee` ASC) VISIBLE,
  CONSTRAINT `fk_customer_people`
    FOREIGN KEY (`people_idpeople`)
    REFERENCES `people` (`idpeople`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_customer_employee1`
    FOREIGN KEY (`contact_employee`)
    REFERENCES `employee` (`people_idpeople`)
    ON DELETE SET NULL
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `plant_type`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `plant_type` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `plant_type` (
  `id_type` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `plant_type` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_type`))
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `plant`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `plant` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `plant` (
  `idplant` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `plantname` VARCHAR(45) NOT NULL,
  `description` VARCHAR(200) NULL,
  `plantorigin` VARCHAR(45) NULL,
  `plant_type_id_type` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`idplant`, `plant_type_id_type`),
  INDEX `fk_plant_plant_type1_idx` (`plant_type_id_type` ASC) VISIBLE,
  CONSTRAINT `fk_plant_plant_type1`
    FOREIGN KEY (`plant_type_id_type`)
    REFERENCES `plant_type` (`id_type`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `order`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `order` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `order` (
  `idorder` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `orderdate` DATE NOT NULL,
  `fullfilleddate` DATE NULL,
  `exchange` VARCHAR(45) NULL,
  `customer_people_idpeople` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`idorder`, `customer_people_idpeople`),
  INDEX `fk_order_customer1_idx` (`customer_people_idpeople` ASC) VISIBLE,
  CONSTRAINT `fk_order_customer1`
    FOREIGN KEY (`customer_people_idpeople`)
    REFERENCES `customer` (`people_idpeople`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `order_has_plant_form`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `order_has_plant_form` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `order_has_plant_form` (
  `idorder_has_plant_form` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `description` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idorder_has_plant_form`))
ENGINE = InnoDB;

SHOW WARNINGS;

-- -----------------------------------------------------
-- Table `order_has_plant`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `order_has_plant` ;

SHOW WARNINGS;
CREATE TABLE IF NOT EXISTS `order_has_plant` (
  `order_idorder` INT UNSIGNED NOT NULL,
  `plant_idplant` INT UNSIGNED NOT NULL,
  `order_has_plant_form_idorder_has_plant_form` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`order_idorder`, `plant_idplant`, `order_has_plant_form_idorder_has_plant_form`),
  INDEX `fk_order_has_plant_plant1_idx` (`plant_idplant` ASC) VISIBLE,
  INDEX `fk_order_has_plant_order1_idx` (`order_idorder` ASC) VISIBLE,
  INDEX `fk_order_has_plant_order_has_plant_form1_idx` (`order_has_plant_form_idorder_has_plant_form` ASC) VISIBLE,
  CONSTRAINT `fk_order_has_plant_order1`
    FOREIGN KEY (`order_idorder`)
    REFERENCES `order` (`idorder`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_order_has_plant_plant1`
    FOREIGN KEY (`plant_idplant`)
    REFERENCES `plant` (`idplant`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_order_has_plant_order_has_plant_form1`
    FOREIGN KEY (`order_has_plant_form_idorder_has_plant_form`)
    REFERENCES `order_has_plant_form` (`idorder_has_plant_form`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SHOW WARNINGS;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
