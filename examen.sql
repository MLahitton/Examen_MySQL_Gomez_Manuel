-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`table1`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`table1` (
)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Horario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Horario` (
  `idHorario` INT NOT NULL AUTO_INCREMENT,
  `Horario` VARCHAR(45) NULL,
  PRIMARY KEY (`idHorario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Trabajadores`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Trabajadores` (
  `Codigo_trabajador` INT NOT NULL,
  PRIMARY KEY (`Codigo_trabajador`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Medicos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Medicos` (
  `idMedico` INT NOT NULL AUTO_INCREMENT,
  `Cedula` VARCHAR(45) NOT NULL,
  `Nombre` VARCHAR(45) NOT NULL,
  `Apellido` VARCHAR(45) NOT NULL,
  `Horario_idHorario` INT NOT NULL,
  `Trabajadores_Codigo_trabajador` INT NOT NULL,
  PRIMARY KEY (`idMedico`, `Horario_idHorario`, `Trabajadores_Codigo_trabajador`),
  INDEX `fk_Medicos_Horario1_idx` (`Horario_idHorario` ASC) VISIBLE,
  INDEX `fk_Medicos_Trabajadores1_idx` (`Trabajadores_Codigo_trabajador` ASC) VISIBLE,
  CONSTRAINT `fk_Medicos_Horario1`
    FOREIGN KEY (`Horario_idHorario`)
    REFERENCES `mydb`.`Horario` (`idHorario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Medicos_Trabajadores1`
    FOREIGN KEY (`Trabajadores_Codigo_trabajador`)
    REFERENCES `mydb`.`Trabajadores` (`Codigo_trabajador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Funciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Funciones` (
  `idFunciones` INT NOT NULL AUTO_INCREMENT,
  `Funcion` VARCHAR(45) NULL,
  PRIMARY KEY (`idFunciones`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Empleados`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Empleados` (
  `idEmpleado` INT NOT NULL AUTO_INCREMENT,
  `Cedula` VARCHAR(45) NOT NULL,
  `Nombre` VARCHAR(45) NOT NULL,
  `Apellido` VARCHAR(45) NOT NULL,
  `Trabajadores_Codigo_trabajador` INT NOT NULL,
  `Funciones` INT NOT NULL,
  `Horario_idHorario` INT NOT NULL,
  PRIMARY KEY (`idEmpleado`, `Trabajadores_Codigo_trabajador`, `Funciones`, `Horario_idHorario`),
  INDEX `fk_Empleados_Trabajadores1_idx` (`Trabajadores_Codigo_trabajador` ASC) VISIBLE,
  INDEX `fk_Empleados_Funciones1_idx` (`Funciones` ASC) VISIBLE,
  INDEX `fk_Empleados_Horario1_idx` (`Horario_idHorario` ASC) VISIBLE,
  CONSTRAINT `fk_Empleados_Trabajadores1`
    FOREIGN KEY (`Trabajadores_Codigo_trabajador`)
    REFERENCES `mydb`.`Trabajadores` (`Codigo_trabajador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Empleados_Funciones1`
    FOREIGN KEY (`Funciones`)
    REFERENCES `mydb`.`Funciones` (`idFunciones`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Empleados_Horario1`
    FOREIGN KEY (`Horario_idHorario`)
    REFERENCES `mydb`.`Horario` (`idHorario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Reemplazo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Reemplazo` (
  `idReemplazo` INT NOT NULL AUTO_INCREMENT,
  `Inicio` DATETIME NOT NULL,
  `Finalizacion` VARCHAR(45) NOT NULL,
  `id_Reemplazado` INT NOT NULL,
  `id_Reemplazante` INT NOT NULL,
  PRIMARY KEY (`idReemplazo`, `id_Reemplazado`, `id_Reemplazante`),
  INDEX `fk_Reemplazo_Medicos1_idx` (`id_Reemplazado` ASC) VISIBLE,
  INDEX `fk_Reemplazo_Medicos2_idx` (`id_Reemplazante` ASC) VISIBLE,
  CONSTRAINT `fk_Reemplazo_Medicos1`
    FOREIGN KEY (`id_Reemplazado`)
    REFERENCES `mydb`.`Medicos` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Reemplazo_Medicos2`
    FOREIGN KEY (`id_Reemplazante`)
    REFERENCES `mydb`.`Medicos` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Tipo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Tipo` (
  `idTipo` INT NOT NULL AUTO_INCREMENT,
  `Tipo` VARCHAR(45) NULL,
  `Medicos_idMedico` INT NOT NULL,
  PRIMARY KEY (`idTipo`, `Medicos_idMedico`),
  INDEX `fk_Tipo_Medicos1_idx` (`Medicos_idMedico` ASC) VISIBLE,
  CONSTRAINT `fk_Tipo_Medicos1`
    FOREIGN KEY (`Medicos_idMedico`)
    REFERENCES `mydb`.`Medicos` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Pacientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Pacientes` (
  `idPaciente` INT NOT NULL AUTO_INCREMENT,
  `Cedula` VARCHAR(45) NOT NULL,
  `Nombre` VARCHAR(45) NOT NULL,
  `Apellido` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idPaciente`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Cita`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Cita` (
  `idCita` INT NOT NULL AUTO_INCREMENT,
  `Pacientes_idPaciente` INT NOT NULL,
  `Medicos_idMedico` INT NOT NULL,
  PRIMARY KEY (`idCita`, `Pacientes_idPaciente`, `Medicos_idMedico`),
  INDEX `fk_Cita_Pacientes1_idx` (`Pacientes_idPaciente` ASC) VISIBLE,
  INDEX `fk_Cita_Medicos1_idx` (`Medicos_idMedico` ASC) VISIBLE,
  CONSTRAINT `fk_Cita_Pacientes1`
    FOREIGN KEY (`Pacientes_idPaciente`)
    REFERENCES `mydb`.`Pacientes` (`idPaciente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Cita_Medicos1`
    FOREIGN KEY (`Medicos_idMedico`)
    REFERENCES `mydb`.`Medicos` (`idMedico`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Estado vacaciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Estado vacaciones` (
  `idEstado vacaciones` INT NOT NULL AUTO_INCREMENT,
  `Estado vacaciones` VARCHAR(45) NULL,
  PRIMARY KEY (`idEstado vacaciones`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Vacaciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Vacaciones` (
  `idVacaciones medico` INT NOT NULL AUTO_INCREMENT,
  `fecha_inicio` DATE NOT NULL,
  `fecha_final` DATE NOT NULL,
  `Trabajadores_Codigo_trabajador` INT NOT NULL,
  `Estado vacaciones_idEstado vacaciones` INT NOT NULL,
  PRIMARY KEY (`idVacaciones medico`, `Trabajadores_Codigo_trabajador`, `Estado vacaciones_idEstado vacaciones`),
  INDEX `fk_Vacaciones_Trabajadores1_idx` (`Trabajadores_Codigo_trabajador` ASC) VISIBLE,
  INDEX `fk_Vacaciones_Estado vacaciones1_idx` (`Estado vacaciones_idEstado vacaciones` ASC) VISIBLE,
  CONSTRAINT `fk_Vacaciones_Trabajadores1`
    FOREIGN KEY (`Trabajadores_Codigo_trabajador`)
    REFERENCES `mydb`.`Trabajadores` (`Codigo_trabajador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Vacaciones_Estado vacaciones1`
    FOREIGN KEY (`Estado vacaciones_idEstado vacaciones`)
    REFERENCES `mydb`.`Estado vacaciones` (`idEstado vacaciones`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

SELECT medicos,
    (select COUNT(*)
    from pacientes p where c.idPaciente= c.idPaciente) as pacientes_por_medico
from  citas c

SELECT from
