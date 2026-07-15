-- phpMyAdmin SQL Dump
-- version 3.5.1
-- http://www.phpmyadmin.net
--
-- Servidor: localhost
-- Tiempo de generación: 14-07-2026 a las 05:18:59
-- Versión del servidor: 5.5.24-log
-- Versión de PHP: 5.4.3

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de datos: `hospital_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE IF NOT EXISTS `citas` (
  `id_cita` int(11) NOT NULL AUTO_INCREMENT,
  `id_paciente` int(11) NOT NULL,
  `id_doctor` int(11) NOT NULL,
  `id_habitacion` int(11) DEFAULT NULL,
  `fecha_cita` datetime NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('Programada','Completada','Cancelada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Programada',
  `creado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cita`),
  KEY `id_paciente` (`id_paciente`),
  KEY `id_doctor` (`id_doctor`),
  KEY `id_habitacion` (`id_habitacion`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=7 ;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`id_cita`, `id_paciente`, `id_doctor`, `id_habitacion`, `fecha_cita`, `motivo`, `estado`, `creado_en`) VALUES
(1, 1, 1, 1, '2026-07-14 09:00:00', 'Dolor en el pecho', 'Programada', '2026-07-14 03:50:52'),
(2, 2, 2, NULL, '2026-07-14 10:30:00', 'Control pediatrico', 'Programada', '2026-07-14 03:50:52'),
(3, 3, 4, 3, '2026-07-15 08:00:00', 'Fractura de muneca', 'Completada', '2026-07-14 03:50:52'),
(4, 4, 5, NULL, '2026-07-16 11:00:00', 'Consulta general', 'Programada', '2026-07-14 03:50:52'),
(5, 5, 3, NULL, '2026-07-12 09:30:00', 'Chequeo anual', 'Completada', '2026-07-14 03:50:52'),
(6, 6, 1, 4, '2026-07-14 22:36:00', 'Dolor estomacal', 'Completada', '2026-07-14 04:37:25');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `doctores`
--

CREATE TABLE IF NOT EXISTS `doctores` (
  `id_doctor` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `especialidad` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `creado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_doctor`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=6 ;

--
-- Volcado de datos para la tabla `doctores`
--

INSERT INTO `doctores` (`id_doctor`, `nombre`, `apellido`, `especialidad`, `telefono`, `email`, `activo`, `creado_en`) VALUES
(1, 'Mariana', 'Reyes', 'Cardiología', '5512340001', 'mariana.reyes@samysalud.com', 1, '2026-07-14 03:50:52'),
(2, 'Carlos', 'Dominguez', 'Pediatría', '5512340002', 'carlos.dominguez@samysalud.com', 1, '2026-07-14 03:50:52'),
(3, 'Ana', 'Torres', 'Medicina General', '5512340003', 'ana.torres@samysalud.com', 1, '2026-07-14 03:50:52'),
(4, 'Luis', 'Ibarra', 'Traumatología', '5512340004', 'luis.ibarra@samysalud.com', 1, '2026-07-14 03:50:52'),
(5, 'Sofia', 'Nunez', 'Ginecología', '5512340005', 'sofia.nunez@samysalud.com', 1, '2026-07-14 03:50:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `habitaciones`
--

CREATE TABLE IF NOT EXISTS `habitaciones` (
  `id_habitacion` int(11) NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('General','Privada','UCI','Urgencias') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `piso` int(11) NOT NULL DEFAULT '1',
  `estado` enum('Disponible','Ocupada','Mantenimiento') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Disponible',
  `id_paciente` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_habitacion`),
  UNIQUE KEY `numero` (`numero`),
  KEY `id_paciente` (`id_paciente`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=7 ;

--
-- Volcado de datos para la tabla `habitaciones`
--

INSERT INTO `habitaciones` (`id_habitacion`, `numero`, `tipo`, `piso`, `estado`, `id_paciente`) VALUES
(1, '101', 'General', 1, 'Disponible', NULL),
(2, '102', 'General', 1, 'Disponible', NULL),
(3, '201', 'Privada', 2, 'Disponible', NULL),
(4, '202', 'Privada', 2, 'Disponible', NULL),
(5, '301', 'UCI', 3, 'Disponible', NULL),
(6, 'U01', 'Urgencias', 1, 'Disponible', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pacientes`
--

CREATE TABLE IF NOT EXISTS `pacientes` (
  `id_paciente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `genero` enum('M','F','Otro') COLLATE utf8mb4_unicode_ci DEFAULT 'Otro',
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_sangre` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alergias` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_paciente`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=7 ;

--
-- Volcado de datos para la tabla `pacientes`
--

INSERT INTO `pacientes` (`id_paciente`, `nombre`, `apellido`, `fecha_nacimiento`, `genero`, `telefono`, `direccion`, `tipo_sangre`, `alergias`, `creado_en`) VALUES
(1, 'Jesus', 'Martinez', '1998-04-12', 'M', '5599990001', 'Av. Reforma 123', 'O+', 'Ninguna', '2026-07-14 03:50:52'),
(2, 'Paola', 'Vega', '1990-11-02', 'F', '5599990002', 'Calle Juarez 45', 'A+', 'Penicilina', '2026-07-14 03:50:52'),
(3, 'Ricardo', 'Salas', '1985-02-20', 'M', '5599990003', 'Av. Insurgentes 900', 'B-', 'Ninguna', '2026-07-14 03:50:52'),
(4, 'Daniela', 'Cortez', '2001-07-09', 'F', '5599990004', 'Priv. Hidalgo 12', 'AB+', 'Ninguna', '2026-07-14 03:50:52'),
(5, 'Fernando', 'Ruiz', '1975-09-30', 'M', '5599990005', 'Calle Morelos 78', 'O-', 'Aspirina', '2026-07-14 03:50:52'),
(6, 'Ezequiel', 'Ramirez', '1999-11-12', 'M', '7351221425', 'Calle los matorralez', 'A', 'Tiene una alergia a polen', '2026-07-14 04:33:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recetas`
--

CREATE TABLE IF NOT EXISTS `recetas` (
  `id_receta` int(11) NOT NULL AUTO_INCREMENT,
  `id_cita` int(11) NOT NULL,
  `medicamento` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dosis` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `indicaciones` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_receta`),
  KEY `id_cita` (`id_cita`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=4 ;

--
-- Volcado de datos para la tabla `recetas`
--

INSERT INTO `recetas` (`id_receta`, `id_cita`, `medicamento`, `dosis`, `indicaciones`, `creado_en`) VALUES
(1, 3, 'Paracetamol', '500mg cada 8 horas', 'Tomar con alimentos por 5 dias', '2026-07-14 03:50:52'),
(2, 5, 'Complejo B', '1 tableta diaria', 'Tomar en ayunas por 30 dias', '2026-07-14 03:50:52'),
(3, 6, 'Paracetamol', '1 cada 5 horas', 'El paciente tiene que guardar reposo ya que con el mas minio esfuerzo pude darle un espasmo', '2026-07-14 04:47:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_completo` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` enum('administrador','medico') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medico',
  `id_doctor` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `creado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci AUTO_INCREMENT=3 ;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `usuario`, `password_hash`, `nombre_completo`, `rol`, `id_doctor`, `activo`, `creado_en`) VALUES
(1, 'admin', '$2y$12$wLUrBIXkCm1eUWrj8VL3NOwbPCZQ3LaQN4JwraSBy9YFNxLJHh2zu', 'Administrador General', 'administrador', NULL, 1, '2026-07-14 03:50:52'),
(2, 'mreyes', '$2y$12$0wXZlzqD/uuEsR42XdI35uh2/jppXvEu9vfJzZtm5wCkv5SLy38Ue', 'Dra. Mariana Reyes', 'medico', 1, 1, '2026-07-14 03:50:52');

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`) ON DELETE CASCADE,
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`id_doctor`) REFERENCES `doctores` (`id_doctor`) ON DELETE CASCADE,
  ADD CONSTRAINT `citas_ibfk_3` FOREIGN KEY (`id_habitacion`) REFERENCES `habitaciones` (`id_habitacion`) ON DELETE SET NULL;

--
-- Filtros para la tabla `habitaciones`
--
ALTER TABLE `habitaciones`
  ADD CONSTRAINT `habitaciones_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`) ON DELETE SET NULL;

--
-- Filtros para la tabla `recetas`
--
ALTER TABLE `recetas`
  ADD CONSTRAINT `recetas_ibfk_1` FOREIGN KEY (`id_cita`) REFERENCES `citas` (`id_cita`) ON DELETE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
