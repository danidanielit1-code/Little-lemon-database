-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema LittleLemonDB
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema LittleLemonDB
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `LittleLemonDB` DEFAULT CHARACTER SET utf8 ;
USE `LittleLemonDB` ;

-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Clientes` (
  `ClientesID` INT NOT NULL,
  `NombreCliente` VARCHAR(45) NULL,
  PRIMARY KEY (`ClientesID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Clientes` (
  `ClientesID` INT NOT NULL,
  `NombreCliente` VARCHAR(45) NULL,
  PRIMARY KEY (`ClientesID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Menu`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Menu` (
  `PlatilloID` INT NOT NULL AUTO_INCREMENT,
  `NombrePlatillo` VARCHAR(100) NULL,
  `Categoria` VARCHAR(50) NULL,
  `Precio` DECIMAL(10,2) NULL,
  PRIMARY KEY (`PlatilloID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Reservas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Reservas` (
  `ReservasID` INT NOT NULL AUTO_INCREMENT,
  `FechaReserva` DATE NULL,
  `NumeroMesa` INT NULL,
  `Clientes_ClientesID` INT NOT NULL,
  PRIMARY KEY (`ReservasID`),
  INDEX `fk_Reservas_Clientes1_idx` (`Clientes_ClientesID` ASC) VISIBLE,
  CONSTRAINT `fk_Reservas_Clientes1`
    FOREIGN KEY (`Clientes_ClientesID`)
    REFERENCES `LittleLemonDB`.`Clientes` (`ClientesID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Pedidos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Pedidos` (
  `PedidoID` INT NOT NULL,
  `FechaPedido` DATE NULL,
  `Cantidad` INT NULL,
  `CostoTotal` DECIMAL(10,2) NULL,
  `Clientes_ClientesID` INT NOT NULL,
  `Menu_PlatilloID` INT NOT NULL,
  PRIMARY KEY (`PedidoID`),
  INDEX `fk_Pedidos_Clientes_idx` (`Clientes_ClientesID` ASC) VISIBLE,
  INDEX `fk_Pedidos_Menu1_idx` (`Menu_PlatilloID` ASC) VISIBLE,
  CONSTRAINT `fk_Pedidos_Clientes`
    FOREIGN KEY (`Clientes_ClientesID`)
    REFERENCES `LittleLemonDB`.`Clientes` (`ClientesID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Pedidos_Menu1`
    FOREIGN KEY (`Menu_PlatilloID`)
    REFERENCES `LittleLemonDB`.`Menu` (`PlatilloID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
