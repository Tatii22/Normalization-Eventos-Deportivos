
CREATE SCHEMA IF NOT EXISTS `e_deportivo` DEFAULT CHARACTER SET utf8 ;
USE `e_deportivo` ;

-- -----------------------------------------------------
-- Table `e_deportivo`.`accion_partido`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`accion_partido` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`accion_partido` (
  `id_accion` INT NOT NULL,
  `tipo_accion` ENUM('Gol', 'Tarjeta Amarilla', 'Tarjeta Roja', 'Sustitución', 'Lesión') NOT NULL,
  `minuto` TIME NULL,
  `descripcion` TEXT NULL,
  `id_evento_fk` INT NOT NULL,
  `id_jugador_fk` INT NOT NULL,
  `id_equipo_fk` INT NOT NULL,
  PRIMARY KEY (`id_accion`),
  INDEX `fk_accion_partido_evento1_idx` (`id_evento_fk` ASC) VISIBLE,
  INDEX `fk_accion_partido_jugador1_idx` (`id_jugador_fk` ASC) VISIBLE,
  INDEX `fk_accion_partido_equipo1_idx` (`id_equipo_fk` ASC) VISIBLE,
  CONSTRAINT `fk_accion_partido_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_accion_partido_jugador1`
    FOREIGN KEY (`id_jugador_fk`)
    REFERENCES `e_deportivo`.`jugador` (`id_jugador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_accion_partido_equipo1`
    FOREIGN KEY (`id_equipo_fk`)
    REFERENCES `e_deportivo`.`equipo` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


ALTER TABLE accion_partido
MODIFY COLUMN tipo_accion ENUM('Gol', 'Tarjeta_Amarilla', 'Tarjeta_Roja', 'Sustitución', 'Lesion') NOT NULL;


-- -----------------------------------------------------
-- Table `e_deportivo`.`arbitro`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`arbitro` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`arbitro` (
  `id_arbitro` INT NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_arbitro`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`categoria`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`categoria` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`categoria` (
  `id_categoria` INT NOT NULL,
  `categoria` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_categoria`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`ciudad`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`ciudad` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`ciudad` (
  `id_ciudad` INT NOT NULL,
  `ciudad` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_ciudad`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`comisario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`comisario` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`comisario` (
  `id_arbitro` INT NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_arbitro`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`complejo_deportivo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`complejo_deportivo` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`complejo_deportivo` (
  `id_complejo_deportivo` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `estado` ENUM('disponible', 'mantenimiento') NOT NULL DEFAULT 'disponible',
  `tipo` ENUM('cancha', 'gym', 'piscina') NOT NULL,
  `capacidad` INT(20) NOT NULL,
  `id_sede_fk` INT NOT NULL,
  PRIMARY KEY (`id_complejo_deportivo`),
  INDEX `fk_complejo_deportivo_sede1_idx` (`id_sede_fk` ASC) VISIBLE,
  CONSTRAINT `fk_complejo_deportivo_sede1`
    FOREIGN KEY (`id_sede_fk`)
    REFERENCES `e_deportivo`.`sede` (`id_sede`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`entidad_patrocinadora`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`entidad_patrocinadora` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`entidad_patrocinadora` (
  `id_entidad` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `tipo` ENUM('Empresa', 'Particular', 'Institucion', 'Otro') NOT NULL,
  `contacto` VARCHAR(15) NOT NULL,
  `correo` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_entidad`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `e_deportivo`.`entrenador`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`entrenador` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`entrenador` (
  `id_entrenador` INT NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT(20) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  `especialidad` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_entrenador`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`equipamiento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`equipamiento` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`equipamiento` (
  `id_equipo` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `tipo` VARCHAR(45) NOT NULL,
  `cantidad` INT NOT NULL DEFAULT 0,
  `estado` ENUM('Disponible', 'En uso', 'Dañado', 'Mantenimiento') NULL DEFAULT 'Disponible',
  `  id_complejo_fk` INT NOT NULL,
  PRIMARY KEY (`id_equipo`),
  INDEX `fk_equipamiento_complejo_deportivo1_idx` (`  id_complejo_fk` ASC) VISIBLE,
  CONSTRAINT `fk_equipamiento_complejo_deportivo1`
    FOREIGN KEY (`  id_complejo_fk`)
    REFERENCES `e_deportivo`.`complejo_deportivo` (`id_complejo_deportivo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`equipo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`equipo` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`equipo` (
  `id_equipo` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `id_categoria_fk` INT NOT NULL,
  PRIMARY KEY (`id_equipo`),
  INDEX `fk_equipo_categoria1_idx` (`id_categoria_fk` ASC) VISIBLE,
  CONSTRAINT `fk_equipo_categoria1`
    FOREIGN KEY (`id_categoria_fk`)
    REFERENCES `e_deportivo`.`categoria` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`equipo_jugador`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`equipo_jugador` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`equipo_jugador` (
  `equipo_id_equipo` INT NOT NULL,
  `jugador_id_jugador` INT NOT NULL,
  `fecha_inicio` DATE NOT NULL,
  `fecha_fin` DATE NOT NULL,
  `rol` VARCHAR(45) NOT NULL,
  `numero_camiseta` INT NOT NULL,
  PRIMARY KEY (`equipo_id_equipo`, `jugador_id_jugador`),
  INDEX `fk_equipo_has_jugador_jugador1_idx` (`jugador_id_jugador` ASC) VISIBLE,
  INDEX `fk_equipo_has_jugador_equipo1_idx` (`equipo_id_equipo` ASC) VISIBLE,
  CONSTRAINT `fk_equipo_has_jugador_equipo1`
    FOREIGN KEY (`equipo_id_equipo`)
    REFERENCES `e_deportivo`.`equipo` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_equipo_has_jugador_jugador1`
    FOREIGN KEY (`jugador_id_jugador`)
    REFERENCES `e_deportivo`.`jugador` (`id_jugador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`evento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`evento` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`evento` (
  `id_evento` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `tipo` ENUM('amistoso', 'torneo', 'interno') NOT NULL,
  `fecha` DATETIME NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_evento`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`evento_arbitro`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`evento_arbitro` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`evento_arbitro` (
  `id_arbitro_fk` INT NOT NULL,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_arbitro_fk`, `id_evento_fk`),
  INDEX `fk_arbitro_has_evento_evento1_idx` (`id_evento_fk` ASC) VISIBLE,
  INDEX `fk_arbitro_has_evento_arbitro1_idx` (`id_arbitro_fk` ASC) VISIBLE,
  CONSTRAINT `fk_arbitro_has_evento_arbitro1`
    FOREIGN KEY (`id_arbitro_fk`)
    REFERENCES `e_deportivo`.`arbitro` (`id_arbitro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_arbitro_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = '		';


-- -----------------------------------------------------
-- Table `e_deportivo`.`evento_comisario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`evento_comisario` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`evento_comisario` (
  `id_arbitro_fk` INT NOT NULL,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_arbitro_fk`, `id_evento_fk`),
  INDEX `fk_comisario_has_evento_evento1_idx` (`id_evento_fk` ASC) VISIBLE,
  INDEX `fk_comisario_has_evento_comisario1_idx` (`id_arbitro_fk` ASC) VISIBLE,
  CONSTRAINT `fk_comisario_has_evento_comisario1`
    FOREIGN KEY (`id_arbitro_fk`)
    REFERENCES `e_deportivo`.`comisario` (`id_arbitro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_comisario_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`evento_equipo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`evento_equipo` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`evento_equipo` (
  `id_evento_fk` INT NOT NULL,
  `id_equipo_fk` INT NOT NULL,
  `resultados` INT NOT NULL,
  `evento_equipocol` VARCHAR(45) NULL,
  PRIMARY KEY (`id_evento_fk`, `id_equipo_fk`),
  INDEX `fk_evento_has_equipo_equipo1_idx` (`id_equipo_fk` ASC) VISIBLE,
  INDEX `fk_evento_has_equipo_evento1_idx` (`id_evento_fk` ASC) VISIBLE,
  CONSTRAINT `fk_evento_has_equipo_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_evento_has_equipo_equipo1`
    FOREIGN KEY (`id_equipo_fk`)
    REFERENCES `e_deportivo`.`equipo` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`evento_voluntario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`evento_voluntario` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`evento_voluntario` (
  `id_evento_fk` INT NOT NULL,
  `id_voluntario_fk` INT NOT NULL,
  `rol` VARCHAR(45) NOT NULL,
  `horario` VARCHAR(45) NOT NULL,
  `estado` ENUM('Asignado', 'Pendiente', 'Completado') NOT NULL,
  PRIMARY KEY (`id_evento_fk`, `id_voluntario_fk`),
  INDEX `fk_voluntario_has_evento_evento1_idx` (`id_voluntario_fk` ASC) VISIBLE,
  INDEX `fk_voluntario_has_evento_voluntario1_idx` (`id_evento_fk` ASC) VISIBLE,
  CONSTRAINT `fk_voluntario_has_evento_voluntario1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`voluntario` (`id_voluntario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_voluntario_has_evento_evento1`
    FOREIGN KEY (`id_voluntario_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`jugador`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`jugador` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`jugador` (
  `id_jugador` INT NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `fecha_nacimiento` DATE NOT NULL,
  `peso` DECIMAL(2,2) NOT NULL,
  `estatura` DECIMAL(2,2) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `correo` VARCHAR(50) NOT NULL,
  `id_categoria_fk` INT NOT NULL,
  `id_posicion_fk` INT NOT NULL,
  PRIMARY KEY (`id_jugador`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE,
  INDEX `fk_jugador_categoria_idx` (`id_categoria_fk` ASC) VISIBLE,
  INDEX `fk_jugador_posicion1_idx` (`id_posicion_fk` ASC) VISIBLE,
  CONSTRAINT `fk_jugador_categoria`
    FOREIGN KEY (`id_categoria_fk`)
    REFERENCES `e_deportivo`.`categoria` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_jugador_posicion1`
    FOREIGN KEY (`id_posicion_fk`)
    REFERENCES `e_deportivo`.`posicion` (`id_posicion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`lugar_evento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`lugar_evento` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`lugar_evento` (
  `id_complejo_deportivo_fk` INT NOT NULL,
  `id_evento_fk` INT NOT NULL,
  PRIMARY KEY (`id_complejo_deportivo_fk`, `id_evento_fk`),
  INDEX `fk_complejo_deportivo_has_evento_evento1_idx` (`id_evento_fk` ASC) VISIBLE,
  INDEX `fk_complejo_deportivo_has_evento_complejo_deportivo1_idx` (`id_complejo_deportivo_fk` ASC) VISIBLE,
  CONSTRAINT `fk_complejo_deportivo_has_evento_complejo_deportivo1`
    FOREIGN KEY (`id_complejo_deportivo_fk`)
    REFERENCES `e_deportivo`.`complejo_deportivo` (`id_complejo_deportivo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_complejo_deportivo_has_evento_evento1`
    FOREIGN KEY (`id_evento_fk`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`mantenimiento_equipo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`mantenimiento_equipo` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`mantenimiento_equipo` (
  `id_mantenimiento` INT NOT NULL,
  `descripcion` TEXT NOT NULL,
  `fecha` DATE NOT NULL,
  `costo` DECIMAL(10,2) NOT NULL,
  `estado` ENUM('Pendiente', 'Completado') NOT NULL DEFAULT 'Pendiente',
  `id_equipo_fk` INT NOT NULL,
  PRIMARY KEY (`id_mantenimiento`),
  INDEX `fk_mantenimiento_equipo_equipamiento1_idx` (`id_equipo_fk` ASC) VISIBLE,
  CONSTRAINT `fk_mantenimiento_equipo_equipamiento1`
    FOREIGN KEY (`id_equipo_fk`)
    REFERENCES `e_deportivo`.`equipamiento` (`id_equipo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`patrocinadora_evento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`patrocinadora_evento` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`patrocinadora_evento` (
  `entidad_patrocinadora_id_entidad` INT NOT NULL,
  `evento_id_evento` INT NOT NULL,
  ` monto` DECIMAL(10,2) NOT NULL,
  `fecha_confirmacion` DATE NOT NULL,
  PRIMARY KEY (`entidad_patrocinadora_id_entidad`, `evento_id_evento`),
  INDEX `fk_entidad_patrocinadora_has_evento_evento1_idx` (`evento_id_evento` ASC) VISIBLE,
  INDEX `fk_entidad_patrocinadora_has_evento_entidad_patrocinadora1_idx` (`entidad_patrocinadora_id_entidad` ASC) VISIBLE,
  CONSTRAINT `fk_entidad_patrocinadora_has_evento_entidad_patrocinadora1`
    FOREIGN KEY (`entidad_patrocinadora_id_entidad`)
    REFERENCES `e_deportivo`.`entidad_patrocinadora` (`id_entidad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_entidad_patrocinadora_has_evento_evento1`
    FOREIGN KEY (`evento_id_evento`)
    REFERENCES `e_deportivo`.`evento` (`id_evento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`posicion`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`posicion` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`posicion` (
  `id_posicion` INT NOT NULL,
  `posicion` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_posicion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`programa_categoria`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`programa_categoria` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`programa_categoria` (
  `id_programa_entrenamiento_fk` INT NOT NULL,
  `id_categoria_fk` INT NOT NULL,
  PRIMARY KEY (`id_programa_entrenamiento_fk`, `id_categoria_fk`),
  INDEX `fk_programa_entrenamiento_has_categoria_categoria1_idx` (`id_categoria_fk` ASC) VISIBLE,
  INDEX `fk_programa_entrenamiento_has_categoria_programa_entrenamie_idx` (`id_programa_entrenamiento_fk` ASC) VISIBLE,
  CONSTRAINT `fk_programa_entrenamiento_has_categoria_programa_entrenamiento1`
    FOREIGN KEY (`id_programa_entrenamiento_fk`)
    REFERENCES `e_deportivo`.`programa_entrenamiento` (`id_programa_entrenamiento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_programa_entrenamiento_has_categoria_categoria1`
    FOREIGN KEY (`id_categoria_fk`)
    REFERENCES `e_deportivo`.`categoria` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`programa_entrenamiento`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`programa_entrenamiento` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`programa_entrenamiento` (
  `id_programa_entrenamiento` INT NOT NULL,
  `nombre` VARCHAR(50) NULL,
  `fecha_inic` DATE NOT NULL,
  `duracion` INT NOT NULL,
  `id_entrenador_fk` INT NOT NULL,
  PRIMARY KEY (`id_programa_entrenamiento`),
  INDEX `fk_programa_entrenamiento_entrenador1_idx` (`id_entrenador_fk` ASC) VISIBLE,
  CONSTRAINT `fk_programa_entrenamiento_entrenador1`
    FOREIGN KEY (`id_entrenador_fk`)
    REFERENCES `e_deportivo`.`entrenador` (`id_entrenador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`sede`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`sede` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`sede` (
  `id_sede` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  `id_ciudad_fk` INT NOT NULL,
  PRIMARY KEY (`id_sede`),
  INDEX `fk_sede_ciudad1_idx` (`id_ciudad_fk` ASC) VISIBLE,
  CONSTRAINT `fk_sede_ciudad1`
    FOREIGN KEY (`id_ciudad_fk`)
    REFERENCES `e_deportivo`.`ciudad` (`id_ciudad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`sesion`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`sesion` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`sesion` (
  `id_sesion` INT NOT NULL,
  `fecha_sesion` DATETIME NOT NULL,
  `objetivo` VARCHAR(45) NOT NULL,
  `id_programa_entrenamiento_fk` INT NOT NULL,
  PRIMARY KEY (`id_sesion`),
  INDEX `fk_sesion_programa_entrenamiento1_idx` (`id_programa_entrenamiento_fk` ASC) VISIBLE,
  CONSTRAINT `fk_sesion_programa_entrenamiento1`
    FOREIGN KEY (`id_programa_entrenamiento_fk`)
    REFERENCES `e_deportivo`.`programa_entrenamiento` (`id_programa_entrenamiento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`sesion_jugador`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`sesion_jugador` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`sesion_jugador` (
  `id_jugador_fk` INT NOT NULL,
  `id_sesion_fk` INT NOT NULL,
  `asistencia` TINYINT NULL,
  PRIMARY KEY (`id_jugador_fk`, `id_sesion_fk`),
  INDEX `fk_jugador_has_sesion_sesion1_idx` (`id_sesion_fk` ASC) VISIBLE,
  INDEX `fk_jugador_has_sesion_jugador1_idx` (`id_jugador_fk` ASC) VISIBLE,
  CONSTRAINT `fk_jugador_has_sesion_jugador1`
    FOREIGN KEY (`id_jugador_fk`)
    REFERENCES `e_deportivo`.`jugador` (`id_jugador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_jugador_has_sesion_sesion1`
    FOREIGN KEY (`id_sesion_fk`)
    REFERENCES `e_deportivo`.`sesion` (`id_sesion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `e_deportivo`.`voluntario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `e_deportivo`.`voluntario` ;

CREATE TABLE IF NOT EXISTS `e_deportivo`.`voluntario` (
  `id_voluntario` INT NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `cedula` INT NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `correo` VARCHAR(45) NOT NULL,
  `disponibilidad` TINYINT NOT NULL,
  PRIMARY KEY (`id_voluntario`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE,
  UNIQUE INDEX `cedula_UNIQUE` (`cedula` ASC) VISIBLE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

ALTER TABLE jugador 
MODIFY COLUMN peso DECIMAL(5,2) NOT NULL,
MODIFY COLUMN estatura DECIMAL(4,2) NOT NULL;