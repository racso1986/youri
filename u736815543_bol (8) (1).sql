-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 26-10-2025 a las 18:29:17
-- Versión del servidor: 11.8.3-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u736815543_bol`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cobros`
--

CREATE TABLE `cobros` (
  `id` int(10) UNSIGNED NOT NULL,
  `cliente` varchar(190) NOT NULL,
  `servicio` varchar(100) NOT NULL,
  `yyyymm` char(7) NOT NULL,
  `dia` tinyint(3) UNSIGNED DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas`
--

CREATE TABLE `cuentas` (
  `id` int(11) NOT NULL,
  `streaming_id` int(11) NOT NULL,
  `correo` varchar(191) DEFAULT NULL,
  `plan` varchar(20) DEFAULT NULL,
  `password_plain` varchar(255) DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `whatsapp` varchar(30) DEFAULT NULL,
  `cuenta` varchar(100) DEFAULT NULL,
  `soles` decimal(10,2) DEFAULT 0.00,
  `estado` varchar(20) DEFAULT NULL,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `dispositivo` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuentas`
--

INSERT INTO `cuentas` (`id`, `streaming_id`, `correo`, `plan`, `password_plain`, `fecha_inicio`, `fecha_fin`, `whatsapp`, `cuenta`, `soles`, `estado`, `color`, `dispositivo`, `created_at`) VALUES
(13, 9, 'cuenta1@gmail.com', 'standard', '1234', '2025-09-01', '2025-09-08', '977498954', 'cuenta1', 50.00, 'moroso', NULL, 'tv', '2025-09-11 01:44:27'),
(14, 9, 'cuenta2@gmail.com', 'standard', '1234', '2025-09-01', '2025-09-08', '97749894', 'cuenta1', 15.00, 'moroso', NULL, 'tv', '2025-09-11 01:45:58'),
(21, 7, 'cuenta@gmail.com', 'Estándard', '1234', '2025-09-21', '2025-09-27', '977498954', 'cuenta', 50.00, 'pendiente', NULL, 'tv', '2025-09-22 02:53:18'),
(24, 3, 'perfilo2@gmail.com', 'premium', '1234', '2025-10-04', '2025-11-05', '+51977498954', 'cuenat1', 100.00, 'activo', 'rojo', 'tv', '2025-10-05 00:18:51'),
(27, 3, 'azov@gmail.com', 'premium', '1234', '2025-10-02', '2025-11-03', '977498954', 'perfil', 0.00, 'activo', 'rojo', 'tv', '2025-10-06 13:10:16'),
(28, 3, 'cocox@gmail.com', 'premium', '1234', '2025-10-03', '2025-11-04', '', '', 0.00, 'activo', 'verde', 'tv', '2025-10-06 13:11:37'),
(30, 3, 'axe@gmail.com', 'premium', '1234', '2025-10-03', '2025-11-04', '+51947404255', 'hj', 50.00, 'activo', 'verde', 'tv', '2025-10-06 13:50:40'),
(31, 3, 'yy@gmail.com', NULL, '123', '2025-10-06', '2025-11-07', '+51977498954', 'cuenta1', 0.00, 'activo', NULL, 'tv', '2025-10-06 14:02:59'),
(33, 3, 'cuentacompleta1@gmail.com', 'individual', '1234', '2025-09-10', '2025-09-12', '', '', 50.00, 'pendiente', 'azul', '', '2025-10-06 14:47:45'),
(34, 3, 'zzz@zzz.com', 'estándar', '1234', '2025-10-01', '2025-11-02', '9777498954', 'zzz1', 0.00, 'activo', NULL, 'tv', '2025-10-06 23:43:38'),
(35, 3, 'sauron@gmail.com', NULL, '1234', '2025-10-09', '2025-11-10', '977498954', 'cuenta 1', 0.00, 'activo', NULL, 'tv', '2025-10-09 20:03:52'),
(38, 3, 'ada@gmail.com', 'individual', '123', '2025-10-10', '2025-11-11', '+51 977 498 954', 'cuenta', 0.00, 'activo', 'rojo', 'tv', '2025-10-10 15:32:17'),
(39, 3, 'ae@gmail.com', 'individual', '1234', '2025-10-10', '2025-11-11', '+51 977 498 954', 'cuenta', 0.00, 'activo', 'verde', 'tv', '2025-10-10 15:47:46'),
(41, 3, 'ini@ini.com', 'individual', '1234', '2025-10-10', '2025-11-11', '977 498 954', 'cuenta', 0.00, 'activo', 'azul', 'tv', '2025-10-10 16:39:24'),
(43, 3, 'ala@gmail.com', 'individual', '123', '2025-10-10', '2025-11-11', '+642 977 989 454', 'cuenta', 0.00, 'activo', 'rojo', 'tv', '2025-10-10 17:28:30'),
(44, 3, 'xoxo@gmail.com', NULL, '1234', '2025-10-10', '2025-11-11', '+60 977 498 954', 'conta', 0.00, 'activo', NULL, 'tv', '2025-10-10 17:43:09'),
(45, 12, '666@gmil.com', NULL, '1234', '2025-10-09', '2025-11-14', '666 666 666', 'cuenta', 50.00, 'activo', NULL, 'tv', '2025-10-12 18:04:33'),
(47, 3, '123@gmail.com', 'estándar', '123', '2025-10-10', '2025-11-11', '', '', 0.00, 'activo', NULL, '', '2025-10-16 23:09:51'),
(48, 3, 'osssss@gmail.com', NULL, '1234', '2025-10-16', '2025-11-17', '', 'cuenta', 0.00, 'activo', NULL, 'tv', '2025-10-17 03:42:28'),
(49, 3, 'aaaaaaaaaa@gmail.com', NULL, '1234', '2025-10-16', '2025-11-17', '', 'cuenta', 0.00, 'activo', NULL, 'tv', '2025-10-17 03:53:37'),
(50, 3, 'cuenta5@gmail.com', 'estándar', '5678', '2025-09-11', '2025-09-17', '977498954', 'perfil 1', 200.00, 'activo', NULL, 'tv', '2025-10-17 15:12:11'),
(51, 3, 'lepu@gmail.com', NULL, '1234', '2025-10-17', '2025-11-18', '+51 977 498 954', 'cuenta', 20.00, 'activo', NULL, 'tv', '2025-10-17 15:13:22'),
(52, 3, 'q@gmail.com', 'estándar', '1234', '2025-09-19', '2025-09-26', '977498954', 'pefil', 20.00, 'pendiente', NULL, 'tv', '2025-10-17 16:30:43'),
(53, 3, 'pop@gmil.com', 'premium', '1234', '2025-09-30', '2025-10-31', '', '', 0.00, 'activo', NULL, 'tv', '2025-10-17 16:33:31'),
(54, 3, 'tutu@gmail.com', 'individual', '1234', '2025-09-19', '2025-09-24', '977498954', 'perfil', 25.00, 'pendiente', NULL, 'tv', '2025-10-17 16:37:11'),
(55, 12, 'yoyo@gmail.com', 'premium', '1234', '2025-09-12', '2025-10-14', '+51 977 498 954', 'perfil', 0.00, 'activo', NULL, 'tv', '2025-10-17 16:50:02'),
(56, 12, 'der@gmail.com', 'premium', '12345', '2025-10-17', '2025-12-19', '960 589 529', 'TESTEO G', 50.00, 'activo', NULL, 'smartphone', '2025-10-17 16:52:48'),
(57, 3, 'ddd@gmail.com', 'individual', '1234', '2025-09-18', '2025-09-26', '977498954', 'erf', 25.00, 'pendiente', NULL, 'tv', '2025-10-21 21:57:48'),
(58, 3, 'axxx@gmail.com', NULL, '1234', '2025-10-21', '2025-11-22', '+51 977 498 954', 'cuenta', 0.00, 'activo', NULL, 'tv', '2025-10-21 21:58:39'),
(59, 3, 'ddd@gmail.com', 'premium', '1234', '2025-10-21', '2025-11-21', '977498954', '', 25.00, 'activo', NULL, 'tv', '2025-10-21 22:21:55'),
(60, 3, 'racsox@gmail.com', NULL, '1234', '2025-10-24', '2025-11-25', '', 'cuenta', 100.00, 'activo', NULL, 'tv', '2025-10-24 17:20:04'),
(61, 3, 'cococo@gmail.com', NULL, '1234', '2025-10-24', '2025-11-25', '', 'fffffff', 0.00, 'activo', NULL, 'tv', '2025-10-24 19:03:14'),
(62, 3, 'a@gmail.com', NULL, '123', '2025-10-24', '2025-11-25', '+51 977 498 954', 'cuenta', 100.00, 'activo', NULL, 'tv', '2025-10-24 20:08:42'),
(63, 3, 'a@gmail.com', NULL, '12334', '2025-10-24', '2025-11-25', '+51 977 498 954', 'cuenta', 0.00, 'activo', NULL, 'tv', '2025-10-24 20:23:09'),
(65, 3, 'xyz@gmail.com', 'standard', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'cuenta', 100.00, 'activo', 'rojo', 'tv', '2025-10-25 14:53:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `iptv`
--

CREATE TABLE `iptv` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `usuario` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `url` varchar(512) NOT NULL,
  `whatsapp` varchar(32) NOT NULL DEFAULT '',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','activo') NOT NULL DEFAULT 'activo',
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `iptv`
--

INSERT INTO `iptv` (`id`, `nombre`, `usuario`, `password_plain`, `url`, `whatsapp`, `fecha_inicio`, `fecha_fin`, `soles`, `estado`, `combo`, `color`, `created_at`) VALUES
(1, '(sin nombre)', 'admin', '123', 'https://www.youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-10 20:44:45'),
(2, '(sin nombre)', 'oscar', '123', 'http://youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-10 21:14:36'),
(3, '(sin nombre)', 'coco', 'coco', 'youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 00:08:21'),
(4, '(sin nombre)', 'oxxo', '1234', 'youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 00:29:24'),
(5, '(sin nombre)', 'agro', '123', 'https://www.mifarma.com.pe/', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 18:23:24'),
(6, '', 'tato', '1234', 'https://yredstreaming.com/', '', '0000-00-00', '0000-00-00', 0.00, 'activo', 0, NULL, '2025-10-11 20:26:18'),
(8, 'aaa', 'aaaaa', 'aaaaaa', 'http://aaa', '+51 977 498 954', '2025-10-17', '2025-11-18', 25.00, 'activo', 0, NULL, '2025-10-17 23:30:59'),
(9, 'ssssssssss', 'ssssssssss', 'ssssssss', 'http://sssssss', '+51 977 498 954', '2025-10-17', '2025-11-18', 0.00, 'activo', 0, NULL, '2025-10-17 23:46:54'),
(10, 'bbbbb', 'bbbbbbb', 'bbbbbbb', 'http://bbbbbbbbb', '+51 977 498 954', '2025-10-18', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-18 00:46:50'),
(11, 'ccccccc', 'ccccc', 'ccccccc', 'http://cccccccc', '+51 977 498 954', '2025-10-18', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-18 18:34:15'),
(12, 'aaaaaaaaaaa', 'aaaaaaaa', 'aaaaaaaaaa', 'http://aaaaaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 22:11:51'),
(13, 'zzzzzzzzzzzzzzzzzzz', 'zzzzzzzzzzzzzzzzzz', 'zzzzzzzzzzzzzzzzzzzz', 'http://zzzzzzzzzzzzzzzzzz', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 22:12:31'),
(14, 'aaaaaa', 'aaaaaaa', 'aaaaaaaaa', 'http://aaaaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 23:26:23'),
(15, 'aaaaaaaaa', 'aaaaaaaa', 'aaaaaaa', 'http://aaaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 23:33:35'),
(16, 'aaaaa', 'aaaa', 'aaaaa', 'http://aaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 23:35:04'),
(17, 'aaaaa', 'aaaaaaa', 'aaaaaa', 'http://aaaaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 23:36:13'),
(18, 'aaaaaaa', 'aaaaaaa', 'aaaaaa', 'http://aaaaaaaaaaa', '+51 977 498 954', '2025-10-19', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-19 23:41:45'),
(19, 'aaaaaaa', 'aaaaaa', 'aaaaaaa', 'aaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 00:15:02'),
(20, 'aaaaa', 'aaaaaa', 'aaaaaaaa', 'aaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 00:27:03'),
(21, 'aaaaaa', 'aaaaaaaa', 'aaaaaaa', 'aaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 00:29:31'),
(22, 'aaaaaaaaa', 'aaaaaaaaa', 'aaaaaaa', 'aaaaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 00:55:11'),
(23, 'vvvv', 'vvvvv', 'vvvvv', 'vvvvv', '+51977498954', '2025-10-19', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-20 00:56:25'),
(24, 'aaaa', 'aaaa', 'aaaaaa', 'aaaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:02'),
(25, 'aaaa', 'aaaa', 'aaaaaa', 'aaaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:02'),
(26, 'aaaaaaaa', 'aaaaaaa', 'aaaaaaaa', 'aaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:28'),
(27, 'aaaaaaaa', 'aaaaaaa', 'aaaaaaaa', 'aaaaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:28'),
(28, 'xxxxxxx', 'xxxxxxxxx', 'xxxxxxxxxx', 'xxxxxxxxx', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:59'),
(29, 'xxxxxxx', 'xxxxxxxxx', 'xxxxxxxxxx', 'xxxxxxxxx', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 01:10:59'),
(30, 'xxxxxxxxxx', 'xxxxxx', 'xxxxxxxxxxxx', 'xxxxxxxxxxxx', '+51977498954', '2025-10-19', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-20 01:11:18'),
(31, 'xxxxxxxxxx', 'xxxxxx', 'xxxxxxxxxxxx', 'xxxxxxxxxxxx', '+51977498954', '2025-10-19', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-20 01:11:18'),
(32, 'bbbb', 'bbb', 'bbb', 'bbbbb', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 14:30:03'),
(33, 'bbbb', 'bbb', 'bbb', 'bbbbb', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 14:30:03'),
(34, 'ccc', 'cccc', 'cccc', 'cccc', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 14:30:36'),
(35, 'ccc', 'cccc', 'cccc', 'cccc', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 14:30:36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `iptv_backup`
--

CREATE TABLE `iptv_backup` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `usuario` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `url` varchar(512) NOT NULL,
  `whatsapp` varchar(32) NOT NULL DEFAULT '',
  `perfil` varchar(100) NOT NULL DEFAULT '',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','activo') NOT NULL DEFAULT 'activo',
  `dispositivo` enum('tv','smartphone') NOT NULL DEFAULT 'tv',
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `iptv_backup`
--

INSERT INTO `iptv_backup` (`id`, `nombre`, `usuario`, `password_plain`, `url`, `whatsapp`, `perfil`, `fecha_inicio`, `fecha_fin`, `soles`, `estado`, `dispositivo`, `combo`, `color`, `created_at`) VALUES
(1, '(sin nombre)', 'admin', '123', 'https://www.youtube.com/watch?v=RJymP6YsKKg', '', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 'tv', 0, NULL, '2025-10-10 20:44:45'),
(2, '(sin nombre)', 'oscar', '123', 'http://youtube.com/watch?v=RJymP6YsKKg', '', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 'tv', 0, NULL, '2025-10-10 21:14:36'),
(3, '(sin nombre)', 'coco', 'coco', 'youtube.com/watch?v=RJymP6YsKKg', '', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 'tv', 0, NULL, '2025-10-11 00:08:21'),
(4, '(sin nombre)', 'oxxo', '1234', 'youtube.com/watch?v=RJymP6YsKKg', '', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 'tv', 0, NULL, '2025-10-11 00:29:24'),
(5, '(sin nombre)', 'agro', '123', 'https://www.mifarma.com.pe/', '', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 'tv', 0, NULL, '2025-10-11 18:23:24'),
(6, '', 'tato', '1234', 'https://yredstreaming.com/', '', '', '0000-00-00', '0000-00-00', 0.00, 'activo', 'tv', 0, NULL, '2025-10-11 20:26:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `iptv_cuentas`
--

CREATE TABLE `iptv_cuentas` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `usuario` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `url` varchar(512) NOT NULL,
  `whatsapp` varchar(32) NOT NULL DEFAULT '',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','activo') NOT NULL DEFAULT 'activo',
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `iptv_cuentas`
--

INSERT INTO `iptv_cuentas` (`id`, `nombre`, `usuario`, `password_plain`, `url`, `whatsapp`, `fecha_inicio`, `fecha_fin`, `soles`, `estado`, `combo`, `color`, `created_at`) VALUES
(1, '(sin nombre)', 'admin', '123', 'https://www.youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, 'rojo', '2025-10-10 20:44:45'),
(2, '(sin nombre)', 'oscar', '123', 'http://youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-10 21:14:36'),
(3, '(sin nombre)', 'coco', 'coco', 'youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 00:08:21'),
(4, '(sin nombre)', 'oxxo', '1234', 'youtube.com/watch?v=RJymP6YsKKg', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 00:29:24'),
(5, '(sin nombre)', 'agro', '123', 'https://www.mifarma.com.pe/', '', '2025-10-11', '2025-11-11', 0.00, 'activo', 0, NULL, '2025-10-11 18:23:24'),
(6, '', 'tato', '1234', 'https://yredstreaming.com/', '', '0000-00-00', '0000-00-00', 0.00, 'activo', 0, NULL, '2025-10-11 20:26:18'),
(8, 'aaa', 'aaaaa', 'aaaaaa', 'http://aaa', '+51 977 498 954', '2025-10-17', '2025-11-18', 25.00, 'activo', 0, 'azul', '2025-10-17 23:30:59'),
(9, 'ssssssssss', 'ssssssssss', 'ssssssss', 'http://sssssss', '+51 977 498 954', '2025-10-17', '2025-11-18', 0.00, 'activo', 0, NULL, '2025-10-17 23:46:54'),
(10, 'bbbbb', 'bbbbbbb', 'bbbbbbb', 'http://bbbbbbbbb', '+51 977 498 954', '2025-10-18', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-18 00:46:50'),
(11, 'ccccccc', 'ccccc', 'ccccccc', 'http://cccccccc', '+51 977 498 954', '2025-10-18', '2025-11-19', 0.00, 'activo', 0, NULL, '2025-10-18 18:34:15'),
(12, 'zzz', 'zz', 'zz', 'https://zz', '+519 774 989 54', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 23:40:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `iptv_perfiles`
--

CREATE TABLE `iptv_perfiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `usuario` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `url` varchar(512) NOT NULL,
  `whatsapp` varchar(32) NOT NULL DEFAULT '',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','activo') NOT NULL DEFAULT 'activo',
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `iptv_perfiles`
--

INSERT INTO `iptv_perfiles` (`id`, `nombre`, `usuario`, `password_plain`, `url`, `whatsapp`, `fecha_inicio`, `fecha_fin`, `soles`, `estado`, `combo`, `color`, `created_at`) VALUES
(3, 'aaaa', 'aaaaa', 'aaaa', 'aaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, 'rojo', '2025-10-20 16:03:57'),
(4, 'vvv', 'vvv', 'vvv', 'vvv', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:04:26'),
(5, 'vvv', 'vvv', 'vvv', 'vvv', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:04:26'),
(6, 'ccc', 'ccc', 'ccc', 'ccc', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:27:00'),
(7, 'ccc', 'ccc', 'ccc', 'ccc', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:27:00'),
(8, 'ddd', 'ddd', 'ddd', 'ddd', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:28:40'),
(9, 'ddd', 'ddd', 'ddd', 'ddd', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:28:40'),
(10, 'fff', 'fff', 'fff', 'fff', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:37:24'),
(11, 'fff', 'fff', 'fff', 'fff', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:37:24'),
(12, 'ggggg', 'ggggg', 'ggggg', 'ggggg', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:38:02'),
(13, 'ggggg', 'ggggg', 'ggggg', 'ggggg', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 16:38:02'),
(14, 'kk', 'jj', 'jj', 'https://jj', '+519 774 989 54', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, 'azul', '2025-10-20 17:07:00'),
(15, 'axel rose', 'axe', 'axe', 'https://axe', '+519 774 989 54', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 17:15:24'),
(16, 'aaa', 'aaaaaa', 'aaaaaaa', 'aaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, 'azul', '2025-10-20 17:27:47'),
(17, 'aaaaa', 'jj', 'aaaaaa', 'aaaaaa', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 17:42:09'),
(18, 'kk', 'jj', 'jj', 'https://jj', '+51977498954', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 18:01:01'),
(19, 'kk', 'jj', 'jj', 'https://jj', '51', '2025-10-20', '2025-11-20', 0.00, 'activo', 0, NULL, '2025-10-20 20:08:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfiles`
--

CREATE TABLE `perfiles` (
  `id` int(11) NOT NULL,
  `streaming_id` int(11) NOT NULL,
  `correo` varchar(191) DEFAULT NULL,
  `plan` varchar(20) DEFAULT NULL,
  `password_plain` varchar(255) DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `whatsapp` varchar(30) DEFAULT NULL,
  `perfil` varchar(100) DEFAULT NULL,
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `soles` decimal(10,2) DEFAULT 0.00,
  `estado` varchar(20) DEFAULT NULL,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `dispositivo` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `perfiles`
--

INSERT INTO `perfiles` (`id`, `streaming_id`, `correo`, `plan`, `password_plain`, `fecha_inicio`, `fecha_fin`, `whatsapp`, `perfil`, `combo`, `soles`, `estado`, `color`, `dispositivo`, `created_at`) VALUES
(14, 4, 'cuenta1@gmail.com', 'individual', '1234', '2025-09-11', '2025-09-25', '977498954', 'perfil 1', 0, 50.00, 'pendiente', 'verde', 'tv', '2025-09-10 23:32:35'),
(16, 9, 'cuenta2@gmail.com', 'premium', '1234', '2025-09-10', '2025-10-02', '977498954', 'perfil 1', 0, 15.00, 'pendiente', NULL, 'tv', '2025-09-11 01:42:34'),
(37, 7, 'cuenta1@gmail.com', 'individual', '1234', '2025-09-22', '2025-09-26', '977498954', 'perfil', 1, 100.00, 'pendiente', 'verde', 'tv', '2025-10-24 17:35:55'),
(38, 7, 'cuenta1@gmail.com', 'individual', '1234', '2025-09-22', '2025-09-25', '977498954', 'juan', 1, 200.00, 'pendiente', 'verde', 'tv', '2025-10-24 17:35:55'),
(39, 7, 'cuenta@gamil.com', 'individual', '1234', '2025-09-22', '2025-09-27', '977498954', 'perfilo', 0, 100.00, 'pendiente', NULL, 'tv', '2025-10-24 17:35:55'),
(95, 3, 'b@gmail.com', 'individual', 'bbb', '2025-09-29', '2025-10-31', '977498954', 'perfil', 1, 50.00, 'pendiente', 'azul', 'tv', '2025-10-06 13:10:40'),
(97, 3, 'azov@gmail.com', 'premium', '1234', '2025-10-02', '2025-11-03', '977498954', 'perfil 2', 0, 0.00, 'activo', 'verde', 'tv', '2025-10-06 13:49:56'),
(101, 3, 'oscarcarlinblancas@gmail.com', 'estándar', 'pasoloco3', '2025-09-08', '2025-09-19', '977498954', 'Perfil 3', 0, 50.00, 'activo', NULL, 'smartphone', '2025-10-06 15:23:58'),
(107, 3, 'ocho@ocho.com', 'premium', '1234', '2025-10-08', '2025-11-09', '+51977498954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(108, 3, 'azov@gmail.com', 'premium', '1234', '2025-10-08', '2025-11-09', '+51977498954', 'perfil', 0, 0.00, 'activo', 'verde', 'tv', '2025-10-24 17:35:55'),
(109, 3, 'b@gmail.com', 'premium', 'bbb', '2025-10-09', '2025-11-10', '+51977498954', 'perfilo', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(110, 3, 'oso@gmail.com', 'premium', '1234', '2025-10-09', '2025-11-11', '977 498 954', 'perfilo', 0, 8.00, 'activo', 'verde', 'tv', '2025-10-24 17:35:55'),
(111, 3, 'oso@gmail.com', 'premium', '1234', '2025-10-09', '2025-11-12', '977 498 954', 'perfilo', 0, 6.00, 'activo', 'verde', 'tv', '2025-10-24 17:35:55'),
(112, 3, 'oso@gmail.com', 'premium', '1234', '2025-10-09', '2025-11-10', '977498954', 'perfil', 0, 0.00, 'activo', 'verde', 'tv', '2025-10-24 17:35:55'),
(114, 3, 'zozo@gmail.com', 'premium', '123', '2025-10-10', '2025-11-11', '+88 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(115, 3, 'zozo@gmail.com', 'premium', '123', '2025-10-10', '2025-11-11', '+95 977 498 954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(116, 9, 'racso@gmail.com', 'premium', '1234', '2025-10-12', '2025-11-13', '+52 977 498 954', 'perfilo', 0, 25.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(117, 9, 'disney@gmail.com', 'premium', '123', '2025-10-12', '2025-11-13', '+34 977 498 954', 'perfilo', 0, 25.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(118, 9, 'rada@gmail.com', 'premium', '1234', '2025-10-07', '2025-11-13', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(121, 9, 'z@gmail.com', 'premium', '1234', '2025-09-12', '2025-10-14', '+34 977 498 954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(122, 9, 'y@gmail.com', 'premium', '1234', '2025-09-11', '2025-10-13', '+35 977 498 954', 'perfilo', 0, 250.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(123, 9, 'd@gmail.com', 'premium', '1234', '2025-09-13', '2025-10-15', '+36 977 498 954', 'perfilo', 0, 200.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(125, 9, 'zzz@gmail.com', 'premium', '1235', '2025-09-13', '2025-10-15', '+38 952 036 929', 'perfilox', 0, 150.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(128, 3, 'b@gmail.com', 'premium', 'bbb', '2025-10-01', '2025-11-02', '', '', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(129, 3, 'maxo@gmai.com', 'premium', '1234', '2025-09-19', '2025-09-19', '977498954', 'perfilo', 1, 20.00, 'pendiente', NULL, 'tv', '2025-10-17 16:32:18'),
(130, 3, 'oscarcarlinblancas@gmail.com', 'individual', 'pasopaso', '2025-09-09', '2025-09-19', '977498954', 'perfil 23', 0, 50.00, 'moroso', NULL, 'tv', '2025-10-17 16:34:22'),
(131, 3, 'cuentacompleta2@gmail.com', 'premium', '1234', '2025-09-11', '2025-09-22', '977498954', 'perfil 1', 0, 25.00, 'pendiente', NULL, 'tv', '2025-10-17 16:34:32'),
(132, 3, 'pefilaso@gmail.com', 'premium', '1234', '2025-09-19', '2025-09-30', '977498954', 'perfilo', 1, 25.00, 'pendiente', NULL, 'tv', '2025-10-17 16:37:21'),
(133, 3, 'pefilaso@gmail.com', 'premium', '1234', '2025-09-19', '2025-09-17', '977498954', 'perfil 123', 0, 25.00, 'moroso', NULL, 'tv', '2025-10-17 16:37:40'),
(136, 12, 'xx@gmail.com', 'premium', '1234', '2025-10-17', '2025-11-18', '', '', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(137, 12, 'xx@gmail.com', 'premium', '1234', '2025-10-17', '2025-11-18', '', 'UVA', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(138, 12, 'xx@gmail.com', 'premium', '1234', '2025-10-17', '2025-11-18', '', '', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(139, 12, 'xx@gmail.com', 'premium', '1234', '2025-10-17', '2025-11-18', '', '', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(140, 7, 'MANCO@gmail.com', 'premium', 'CAPAC', '2025-10-17', '2025-12-03', '+51 987 500 200', 'padre', 1, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(141, 7, 'MANCO@gmail.com', 'premium', 'CAPAC', '2025-10-17', '2025-11-18', '587 420 377', 'atahualpa', 1, 100.00, 'activo', NULL, 'smartphone', '2025-10-24 17:35:55'),
(142, 3, 'b@gmail.com', 'premium', 'bbb', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilo', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(143, 3, 'b@gmail.com', 'premium', 'bbb', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilo', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(144, 3, 'b@gmail.com', 'premium', 'bbb', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilo', 1, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(145, 3, 'aba@gmail.com', 'premium', '1234', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(146, 3, 'aba@gmail.com', 'premium', '1234', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(147, 3, 'pedrito@gmail.com', 'premium', '1234', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilio', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(148, 3, 'pedrito@gmail.com', 'premium', '1234', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilio2', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(149, 3, 'pablo@gmail.com', 'premium', '123', '2025-10-21', '2025-11-22', '+51 977 498 954', 'perfilox', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(150, 3, 'pablo@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfilio', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(151, 3, 'pablo@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfilio', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(152, 3, 'cuentacompleta2@gmail.com', 'premium', '1234', '2025-10-22', '2025-11-23', '', '', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(153, 3, 'dox@gmail.com', 'premium', '1234', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfilo', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(154, 3, 'bob@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfilio', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(155, 3, 'cox@gmail.com', 'premium', '1234', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfilio', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(156, 3, 'cox@gmail.com', 'premium', '1234', '2025-10-22', '2025-11-23', '+51 977 498 954', '', 0, 22.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(157, 3, 'das@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfil', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(158, 3, 'das@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 749 895 4', '', 0, 22.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(159, 3, 'papa@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'perfil', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(160, 3, 'papa@gmail.com', 'premium', '123', '2025-10-22', '2025-11-23', '+51 977 498 954', 'ccccccccccccccccc', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(161, 3, 'paxo@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 120.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(162, 3, 'a@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'ddddd', 0, 105.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(163, 3, 'a@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 50.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(164, 3, 'oscar@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfilo', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(165, 3, 'aa@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(166, 3, 'aaa@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(167, 3, 'zozo@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 20.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(168, 3, 'osos@gmail.com', 'premium', '123', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 120.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(169, 3, 'soso@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'ffffffff', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(170, 3, 'maxo@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'ffffffff', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(171, 3, '100@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(172, 3, 'plesk@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 749 895 4', 'perfil', 0, 250.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(173, 3, 'xxxx@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(174, 3, 'yola@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', '', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(175, 3, 'rocco@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 150.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(176, 3, 'aba@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '', 'perfilo', 0, 125.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(177, 3, '1@gmail.com', 'premium', '1234', '2025-10-23', '2025-11-24', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(178, 3, 'obs@gmail.com', 'premium', '1234', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(179, 3, 'racso@gmail.com', 'premium', '1234', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 125.00, 'activo', NULL, 'tv', '2025-10-24 17:35:55'),
(180, 3, 'x@gmail.com', 'premium', '123', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 17:41:08'),
(181, 3, 'a@gmail.com', 'premium', '1234', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-24 20:24:38'),
(182, 3, 'y@gmail.com', 'premium', '1234', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 150.00, 'activo', NULL, 'tv', '2025-10-24 20:25:51'),
(183, 3, 'z@gmail.com', 'premium', '123', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfilo', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 20:26:40'),
(184, 3, 'z@gmail.com', 'premium', '123', '2025-10-24', '2025-11-25', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 20:27:02'),
(185, 3, 'cococo@gmail.com', 'premium', '1234', '2025-10-24', '2025-11-24', '', '', 0, 0.00, 'activo', NULL, 'tv', '2025-10-24 20:27:49'),
(186, 3, 'xyz@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', NULL, 'tv', '2025-10-25 15:28:46'),
(187, 3, 'ddd@gmail.com', 'premium', '1234', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-25 19:59:56'),
(188, 3, 'a@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-25 20:01:56'),
(189, 3, 'coco@gmail.com', 'premium', '1234', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-25 20:22:24'),
(190, 3, 'coco@gmail.com', 'premium', '1234', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 120.00, 'activo', NULL, 'tv', '2025-10-25 22:01:03'),
(191, 3, 'a@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 25.00, 'activo', NULL, 'tv', '2025-10-25 22:01:45'),
(192, 3, 'a@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', '', 0, 25.00, 'activo', NULL, 'tv', '2025-10-25 22:02:24'),
(193, 3, 'zzz@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 0.00, 'activo', NULL, 'tv', '2025-10-25 22:03:36'),
(194, 3, 'zzz@gmail.com', 'premium', '123', '2025-10-25', '2025-11-26', '+51 977 498 954', 'perfil', 0, 25.00, 'activo', NULL, 'tv', '2025-10-25 22:04:01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfiles_familiar`
--

CREATE TABLE `perfiles_familiar` (
  `id` int(11) NOT NULL,
  `streaming_id` int(11) NOT NULL,
  `correo` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `perfil` varchar(100) DEFAULT '',
  `whatsapp` varchar(30) DEFAULT '',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('activo','pendiente','moroso') DEFAULT 'activo',
  `dispositivo` enum('tv','smartphone') DEFAULT 'tv',
  `plan` enum('individual','standard','premium') DEFAULT 'premium',
  `combo` tinyint(1) DEFAULT 0,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `perfiles_familiar`
--

INSERT INTO `perfiles_familiar` (`id`, `streaming_id`, `correo`, `password_plain`, `perfil`, `whatsapp`, `fecha_inicio`, `fecha_fin`, `soles`, `estado`, `dispositivo`, `plan`, `combo`, `color`, `created_at`, `updated_at`) VALUES
(1, 3, 'z@gmail.com', '123', 'perfil', '+51977498954', '2025-10-26', '2025-11-26', 0.00, 'activo', 'tv', 'premium', 0, NULL, '2025-10-26 00:13:57', '2025-10-26 00:13:57'),
(2, 3, 'x@gmail.com', '1234', 'perfil', '+51977498954', '2025-10-26', '2025-11-26', 25.00, 'activo', 'tv', 'premium', 0, NULL, '2025-10-26 00:15:02', '2025-10-26 00:15:02'),
(3, 3, 'x@gmail.com', '1234', '1234', '+51977498954', '2025-10-26', '2025-11-26', 25.00, 'activo', 'tv', 'premium', 0, NULL, '2025-10-26 01:13:03', '2025-10-26 01:13:03'),
(4, 3, 'z@gmail.com', '123', 'perfil', '+51977498954', '2025-10-26', '2025-11-26', 20.00, 'activo', 'tv', 'premium', 0, NULL, '2025-10-26 01:25:05', '2025-10-26 01:25:05'),
(5, 3, 'x@gmail.com', '1234', 'perfilo', '+51977498954', '2025-10-26', '2025-11-26', 120.00, 'activo', 'tv', 'premium', 0, NULL, '2025-10-26 15:53:10', '2025-10-26 15:53:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfiles_pausa`
--

CREATE TABLE `perfiles_pausa` (
  `id` int(10) UNSIGNED NOT NULL,
  `streaming_id` int(11) NOT NULL,
  `plan` enum('individual','estándar','premium') NOT NULL DEFAULT 'individual',
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `correo` varchar(190) NOT NULL,
  `password_plain` varchar(190) NOT NULL,
  `whatsapp` varchar(32) DEFAULT NULL,
  `perfil` varchar(190) DEFAULT NULL,
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','moroso','activo') NOT NULL DEFAULT 'pendiente',
  `dispositivo` enum('tv','smartphone') NOT NULL DEFAULT 'tv',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `perfiles_pausa`
--

INSERT INTO `perfiles_pausa` (`id`, `streaming_id`, `plan`, `color`, `correo`, `password_plain`, `whatsapp`, `perfil`, `combo`, `soles`, `estado`, `dispositivo`, `fecha_inicio`, `fecha_fin`, `created_at`, `updated_at`) VALUES
(3, 9, 'individual', NULL, 'a@gmail.com', '123', '7749845', 'perfilo', 0, 50.00, 'pendiente', 'tv', '2025-09-23', '2025-09-26', '2025-09-23 18:37:08', '2025-09-23 18:37:08'),
(4, 9, 'individual', NULL, 'b@gmail.com', '123', '977498954', 'perf', 0, 0.00, 'pendiente', 'tv', '2025-09-23', '2025-09-26', '2025-09-23 22:17:52', '2025-09-23 22:17:52'),
(5, 9, 'individual', NULL, 'dedo@gmail.com', '123', '', 'perfil', 0, 100.00, 'pendiente', 'tv', '2025-09-24', '2025-09-26', '2025-09-24 15:22:38', '2025-09-24 15:23:03'),
(15, 3, 'premium', NULL, 'zeta@gmail.com', '1234', '977498954', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:04:54', '2025-10-01 19:04:54'),
(16, 3, 'premium', NULL, 'zeta@gmail.com', '1234', '977498954', 'perfil2', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:04:54', '2025-10-01 19:04:54'),
(17, 3, 'individual', NULL, 'zaza@zaza.com', '1234', '977498954', 'zaza1', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:26:09', '2025-10-01 19:26:09'),
(18, 3, 'individual', NULL, 'zaza@zaza.com', '1234', '977498954', 'zaza2', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:26:09', '2025-10-01 19:26:09'),
(20, 3, 'individual', NULL, 'zzz@zzz.com', '1234', '9774987954', 'zzz2', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:42:15', '2025-10-01 19:42:15'),
(21, 3, 'individual', NULL, 'zzz@zzz.com', '1234', '977498954', 'zzz3', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:42:15', '2025-10-01 19:42:15'),
(22, 3, 'individual', 'rojo', 'cuentacompleta2@gmail.com', '1234', '', '', 0, 50.00, 'pendiente', '', '2025-09-11', '2025-09-26', '2025-10-02 21:40:33', '2025-10-16 22:52:19'),
(23, 3, 'premium', NULL, 'pop@gmil.com', 'asafasas', '', '', 0, 50.00, 'pendiente', '', '2025-09-09', '2025-09-26', '2025-10-02 21:40:48', '2025-10-02 21:40:48'),
(24, 3, 'estándar', NULL, 'oscarcarlinblancas@gmail.com', '1234', '', '', 0, 20.00, 'moroso', '', '2025-09-11', '2025-09-11', '2025-10-02 21:41:43', '2025-10-02 21:41:59'),
(25, 3, 'premium', 'rojo', 'cuentay@gmail.com', '123', '', '', 0, 100.00, 'activo', '', '2025-10-03', '2025-11-05', '2025-10-03 07:01:47', '2025-10-16 22:56:12'),
(26, 3, 'premium', NULL, 'cux@cux.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-03', '2025-11-03', '2025-10-03 07:05:22', '2025-10-03 07:05:22'),
(27, 13, 'individual', NULL, 'cunta1@hmail.com', '123', '+51977498954', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-03', '2025-11-05', '2025-10-03 16:17:15', '2025-10-03 16:17:15'),
(28, 13, 'premium', NULL, 'cunta1@hmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-03', '2025-11-03', '2025-10-03 16:17:15', '2025-10-03 16:17:45'),
(35, 3, 'premium', NULL, '0@gmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-16', '2025-11-16', '2025-10-17 03:55:07', '2025-10-17 03:55:07'),
(37, 3, 'estándar', 'azul', 'max@gmail.com', '1234', '977498954', 'perfilo', 0, 25.00, 'pendiente', 'tv', '2025-10-23', '2025-11-23', '2025-10-23 03:29:30', '2025-10-23 03:29:30'),
(38, 3, 'premium', NULL, 'varon123@gmail.com', '234', '977498954', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-23', '2025-11-23', '2025-10-23 03:29:42', '2025-10-23 03:29:42'),
(39, 3, 'premium', 'rojo', 'pax@gmail.com', '1234', '9777498578', 'perfil', 1, 20.00, 'pendiente', 'tv', '2025-10-23', '2025-11-23', '2025-10-23 03:39:13', '2025-10-23 03:39:13'),
(40, 3, 'individual', 'rojo', 'perro@gmail.com', '1234', '977', 'perfilox', 0, 100.00, 'pendiente', 'tv', '2025-10-23', '2025-11-23', '2025-10-23 03:39:51', '2025-10-23 03:39:51'),
(41, 3, 'premium', NULL, 'x@gmail.com', '123', '977498954', 'perfil', 0, 200.00, 'pendiente', 'tv', '2025-10-23', '2025-11-23', '2025-10-23 03:40:47', '2025-10-23 03:40:47'),
(42, 3, 'individual', NULL, 'puc@gmail.com', '1234', '', '', 0, 100.00, 'pendiente', '', '2025-10-23', '2025-11-23', '2025-10-23 03:41:10', '2025-10-23 03:41:10'),
(43, 3, 'premium', NULL, 'a@gmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-24', '2025-11-24', '2025-10-24 20:21:47', '2025-10-24 20:21:47'),
(44, 3, 'individual', NULL, 'b@gmail.com', '1234', '', '', 0, 150.00, 'activo', '', '2025-10-24', '2025-11-25', '2025-10-24 20:28:17', '2025-10-24 20:28:17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfiles_stock`
--

CREATE TABLE `perfiles_stock` (
  `id` int(10) UNSIGNED NOT NULL,
  `streaming_id` int(11) NOT NULL,
  `plan` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` enum('rojo','azul','verde','blanco') DEFAULT NULL,
  `correo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_plain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `perfil` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `combo` tinyint(1) NOT NULL DEFAULT 0,
  `soles` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dispositivo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `perfiles_stock`
--

INSERT INTO `perfiles_stock` (`id`, `streaming_id`, `plan`, `color`, `correo`, `password_plain`, `whatsapp`, `perfil`, `combo`, `soles`, `estado`, `dispositivo`, `fecha_inicio`, `fecha_fin`, `created_at`, `updated_at`) VALUES
(6, 8, 'individual', NULL, 'abc@gmail.com', '1234', '977498954', '', 1, 20.00, 'pendiente', 'tv', '2025-09-19', '2025-09-27', '2025-09-19 19:37:03', '2025-09-19 19:37:03'),
(7, 10, 'individual', NULL, 'correo@gmail.com', '1234', '977498954', '', 1, 80.00, 'pendiente', 'tv', '2025-09-19', '2025-10-05', '2025-09-19 21:31:19', '2025-09-19 21:31:37'),
(9, 9, 'individual', NULL, 'oscar@gmail.com', '123', '977498954', 'perfil', 1, 50.00, 'pendiente', 'tv', '2025-09-22', '2025-09-28', '2025-09-22 14:37:11', '2025-09-22 14:37:25'),
(10, 9, 'individual', NULL, 'a@gmail.com', '1234', '977498954', '123', 1, 100.00, 'pendiente', 'tv', '2025-09-23', '2025-09-28', '2025-09-23 17:18:58', '2025-09-23 17:19:12'),
(25, 3, 'premium', 'verde', 'pax@gmail.com', '1234', '977498954', 'perfil', 1, 20.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 18:37:46', '2025-10-16 20:02:03'),
(27, 3, 'premium', 'verde', 'perro@gmail.com', '1234', '97749894', 'perfil', 0, 100.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 18:39:35', '2025-10-16 20:21:34'),
(29, 3, 'premium', NULL, 'x@gmail.com', '123', '977498954', '123', 0, 200.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 18:41:10', '2025-10-01 18:41:10'),
(30, 3, 'individual', NULL, 'pu@gmail.com', '1234', '977498954', 'perfilo', 0, 25.00, 'pendiente', 'tv', '2025-09-09', '2025-10-02', '2025-10-01 18:42:33', '2025-10-01 18:42:33'),
(31, 3, 'premium', 'azul', 'perfil1@gmail.com', '1234', '977498954', 'perfil1', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 18:52:15', '2025-10-16 20:16:46'),
(32, 3, 'premium', 'rojo', 'perfil1@gmail.com', '1234', '977498954', 'perfil2', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 18:52:15', '2025-10-16 20:16:51'),
(33, 3, 'individual', NULL, 'zeze@zeze.com', '1234', '977498954', 'zeze1', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:27:57', '2025-10-01 19:27:57'),
(34, 3, 'estándar', NULL, 'zeze@zeze.com', '1234', '977498954', 'zeze2', 0, 0.00, 'activo', 'tv', '2025-10-01', '2025-11-02', '2025-10-01 19:27:57', '2025-10-01 19:27:57'),
(38, 3, 'premium', NULL, 'varon123@gmail.com', '234', '', 'perfil 2', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-02 15:09:57', '2025-10-02 15:09:57'),
(39, 3, 'premium', 'verde', 'gulag@gmail.com', '1234', '977498954', 'perfil1', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-02 15:26:47', '2025-10-16 20:26:44'),
(40, 3, 'premium', 'rojo', 'gulag@gmail.com', '1234', '977498954', 'perfil 2', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-02 15:26:47', '2025-10-16 20:26:49'),
(49, 3, 'estándar', NULL, 'zzzzz@zzzzz.com', '124', '+51977498954', 'perfil123', 0, 25.00, 'activo', 'tv', '2025-10-03', '2025-11-05', '2025-10-03 06:57:35', '2025-10-03 06:57:35'),
(50, 3, 'estándar', 'rojo', 'zzzzz@zzzzz.com', '124', '+51977498954', 'perfil 2', 0, 25.00, 'activo', 'tv', '2025-10-03', '2025-11-04', '2025-10-03 06:57:35', '2025-10-16 20:21:45'),
(51, 3, 'estándar', 'azul', 'zzzzz@zzzzz.com', '124', '+51977498954', 'perfil123456', 0, 25.00, 'activo', 'tv', '2025-10-03', '2025-11-04', '2025-10-03 06:57:35', '2025-10-16 20:21:52'),
(53, 13, 'estándar', NULL, 'perfil1@1.com', '123', '+51977498954', 'perfil2', 0, 0.00, 'activo', 'tv', '2025-10-03', '2025-11-04', '2025-10-03 16:06:33', '2025-10-03 16:06:33'),
(54, 13, 'estándar', NULL, 'perfil1@1.com', '123', '+51977498954', 'perfilo 2', 0, 0.00, 'activo', 'tv', '2025-10-03', '2025-11-04', '2025-10-03 16:06:33', '2025-10-03 16:06:33'),
(57, 3, 'premium', 'verde', 'cuentax1@gmail.com', '234', '+51977498954', 'perfil 2', 0, 25.00, 'activo', 'tv', '2025-10-03', '2025-11-04', '2025-10-05 06:17:20', '2025-10-16 20:26:16'),
(58, 3, 'premium', 'rojo', 'perfil1@gmail.com', '1234', '+51977498954', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-05 06:18:03', '2025-10-16 20:16:59'),
(61, 3, 'premium', 'verde', 'perfilo2@xn--gmai-kq2b.com', '123', '+51977498954', 'perfilo', 0, 0.00, 'activo', 'tv', '2025-10-05', '2025-11-06', '2025-10-05 22:44:42', '2025-10-16 20:17:05'),
(62, 3, 'premium', NULL, 'perilax@gmail.com', '1234', '+51977498954', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-06 12:34:30', '2025-10-06 12:34:30'),
(65, 3, 'premium', 'verde', 'aaron@gmail.com', '1234', '', 'perfilo', 0, 0.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-06 23:41:10', '2025-10-16 23:01:14'),
(66, 3, 'premium', 'azul', 'aaron@gmail.com', '1234', '+51889894535', '', 0, 0.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-06 23:41:10', '2025-10-16 23:01:24'),
(67, 3, 'premium', 'verde', 'aaron@gmail.com', '1234', '+51895489543', '', 0, 0.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-06 23:41:10', '2025-10-16 20:38:17'),
(68, 3, 'premium', 'rojo', 'aaron@gmail.com', '1234', '+51977749895', 'fffff', 0, 0.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-06 23:41:10', '2025-10-16 20:01:00'),
(69, 3, 'premium', 'verde', 'c@gmail.com', '1234', '977498954', 'perfilo', 0, 30.00, 'pendiente', 'tv', '2025-09-29', '2025-10-31', '2025-10-07 02:03:26', '2025-10-16 19:59:03'),
(70, 3, 'estándar', 'verde', '1@gmail.com', '1234', '', '', 0, 0.00, 'activo', '', '2025-10-10', '2025-11-11', '2025-10-16 05:46:59', '2025-10-16 23:00:47'),
(71, 3, 'premium', 'azul', 'aaa@gmail.com', '123', '+51 977 989 454', 'perfil', 0, 0.00, 'activo', 'tv', '2025-10-10', '2025-11-11', '2025-10-16 22:31:29', '2025-10-16 23:00:57'),
(72, 3, 'estándar', NULL, 'aaron@gmail.com', '1234', '', '', 0, 0.00, 'activo', '', '2025-10-02', '2025-11-03', '2025-10-16 23:04:05', '2025-10-16 23:04:05'),
(73, 3, 'estándar', NULL, 'aba@gmail.com', '123', '', '', 0, 0.00, 'activo', '', '2025-10-10', '2025-11-11', '2025-10-16 23:05:21', '2025-10-16 23:05:21'),
(74, 3, 'individual', NULL, 'aca@gmail.com', '123', '', '', 0, 0.00, 'activo', '', '2025-10-10', '2025-11-11', '2025-10-16 23:05:39', '2025-10-16 23:05:39'),
(75, 3, 'premium', NULL, '0@gmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-16', '2025-11-17', '2025-10-17 03:54:39', '2025-10-17 03:54:39'),
(76, 3, 'estándar', NULL, 'aaaaaa@gmail.com', '1234', '', 'perfilo', 0, 0.00, 'activo', 'tv', '2025-10-17', '2025-11-18', '2025-10-17 14:18:23', '2025-10-17 14:18:23'),
(77, 3, 'premium', NULL, 'axe@gmail.com', '1234', '519 774 989 54', 'perfilox', 0, 100.00, 'activo', 'tv', '2025-10-02', '2025-11-05', '2025-10-17 14:35:04', '2025-10-17 14:35:04'),
(78, 3, 'premium', NULL, 'axe@gmail.com', '1234', '+51977498954', 'perfil', 0, 50.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-17 14:35:04', '2025-10-17 14:35:04'),
(79, 3, 'premium', NULL, 'axe@gmail.com', '1234', '+51977989545', 'perfilo', 0, 50.00, 'activo', 'tv', '2025-10-07', '2025-11-08', '2025-10-17 14:35:04', '2025-10-17 14:35:04'),
(80, 3, 'premium', NULL, 'axe@gmail.com', '1234', '+51 977 498 954', 'perfil', 0, 100.00, 'activo', 'tv', '2025-10-17', '2025-11-18', '2025-10-17 14:35:04', '2025-10-17 14:35:04'),
(81, 3, 'premium', NULL, 'wachi@gmail.com', '1234+51977498954', '+51977498954', 'perfilo', 0, 0.00, 'activo', 'tv', '2025-10-02', '2025-11-03', '2025-10-17 15:11:37', '2025-10-17 15:11:37'),
(82, 3, 'premium', NULL, 'papa@gmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-09-30', '2025-10-31', '2025-10-17 16:33:48', '2025-10-17 16:33:48'),
(83, 3, 'premium', NULL, 'xx@gmail.com', '1234', '+51977498954', 'perfilo', 0, 0.00, 'activo', 'tv', '2025-10-06', '2025-11-07', '2025-10-17 16:48:35', '2025-10-17 16:48:35'),
(86, 12, 'premium', NULL, 'xx@gmail.com', '1234', '925 036 929', 'perfilo', 0, 50.00, 'activo', 'tv', '2025-10-08', '2025-10-14', '2025-10-17 16:54:51', '2025-10-17 16:54:51'),
(87, 3, 'individual', NULL, 'oscarcarlinblancas@gmail.com', 'pasopaso', '977498954', '50', 0, 100.00, 'pendiente', 'tv', '2025-09-11', '2025-09-25', '2025-10-23 02:35:33', '2025-10-23 02:35:33'),
(89, 3, 'premium', NULL, 'a@gmail.com', '1234', '', '', 0, 0.00, 'activo', 'tv', '2025-10-24', '2025-11-25', '2025-10-24 20:22:38', '2025-10-24 20:22:38'),
(90, 3, 'premium', NULL, 'd@gmail.com', '123', '', '', 0, 0.00, 'activo', 'tv', '2025-10-24', '2025-11-25', '2025-10-24 21:21:23', '2025-10-24 21:21:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `streamings`
--

CREATE TABLE `streamings` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `plan` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `streamings`
--

INSERT INTO `streamings` (`id`, `nombre`, `plan`, `precio`, `logo`, `created_at`) VALUES
(3, 'HBO MAX', 'premium', 100.00, 'uploads/logo_1757434728_5346.jpg', '2025-09-09 16:18:48'),
(4, 'HULU', 'Estándard', 100.00, 'uploads/logo_1757547088_5028.jpg', '2025-09-10 23:31:28'),
(6, 'Prime', 'Estándard', 250.00, 'logo_1757553781_4176.jpg', '2025-09-11 01:23:01'),
(7, 'Netflix', 'Estándard', 200.00, 'logo_1757554730_2113.png', '2025-09-11 01:38:50'),
(9, 'Disney +', 'standard', 100.00, 'logo_1757554781_5341.jpg', '2025-09-11 01:39:41'),
(12, 'Pramount Plus', 'Premium', 99.00, 'logo_1758509292_4514.jpg', '2025-09-22 02:48:12'),
(15, 'perfilox', 'individual', 100.00, 'logo_1759522888_4666.jpg', '2025-10-03 20:21:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_plain` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `email`, `password_plain`, `created_at`) VALUES
(1, 'admin@example.com', '123456', '2025-09-09 16:09:59'),
(2, 'jorge@gmail.com', '123456', '2025-09-09 16:20:17'),
(3, 'agenciamaxidigital@gmail.com', 'Maxi2025.1', '2025-09-09 16:22:32'),
(4, 'prueba@yred2.com', '123456', '2025-09-09 16:32:21'),
(5, 'pernuf@yred2.com', 'fsfsafas', '2025-09-10 19:49:54'),
(6, 'marketingkf74@gmail.com', 'Maxi2024.1', '2025-09-10 19:50:51'),
(7, 'wunomr@yred2.com', '12345xd', '2025-09-11 01:48:47'),
(8, 'bfns@yred2.com', 'makitos99', '2025-09-20 04:04:46'),
(9, 'amigo@gmail.com', '1234', '2025-09-27 00:30:24'),
(10, 'a@gmail.com', '123456', '2025-10-17 14:15:30');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cobros`
--
ALTER TABLE `cobros`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_cli_srv_mes` (`cliente`,`servicio`,`yyyymm`),
  ADD KEY `idx_mes` (`yyyymm`);

--
-- Indices de la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_stream_correo_fin` (`streaming_id`,`correo`,`fecha_fin`),
  ADD KEY `idx_cuentas_stream_created` (`streaming_id`,`created_at` DESC,`id` DESC);

--
-- Indices de la tabla `iptv`
--
ALTER TABLE `iptv`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_iptv_nombre` (`nombre`),
  ADD KEY `idx_iptv_usuario` (`usuario`),
  ADD KEY `idx_iptv_estado` (`estado`),
  ADD KEY `idx_iptv_fecha_fin` (`fecha_fin`),
  ADD KEY `idx_iptv_created_at` (`created_at`);

--
-- Indices de la tabla `iptv_backup`
--
ALTER TABLE `iptv_backup`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_iptv_nombre` (`nombre`),
  ADD KEY `idx_iptv_usuario` (`usuario`),
  ADD KEY `idx_iptv_estado` (`estado`),
  ADD KEY `idx_iptv_fecha_fin` (`fecha_fin`),
  ADD KEY `idx_iptv_created_at` (`created_at`);

--
-- Indices de la tabla `iptv_cuentas`
--
ALTER TABLE `iptv_cuentas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_iptv_nombre` (`nombre`),
  ADD KEY `idx_iptv_usuario` (`usuario`),
  ADD KEY `idx_iptv_estado` (`estado`),
  ADD KEY `idx_iptv_fecha_fin` (`fecha_fin`),
  ADD KEY `idx_iptv_created_at` (`created_at`);

--
-- Indices de la tabla `iptv_perfiles`
--
ALTER TABLE `iptv_perfiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_iptv_nombre` (`nombre`),
  ADD KEY `idx_iptv_usuario` (`usuario`),
  ADD KEY `idx_iptv_estado` (`estado`),
  ADD KEY `idx_iptv_fecha_fin` (`fecha_fin`),
  ADD KEY `idx_iptv_created_at` (`created_at`);

--
-- Indices de la tabla `perfiles`
--
ALTER TABLE `perfiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_stream_correo_fin` (`streaming_id`,`correo`,`fecha_fin`),
  ADD KEY `idx_perfiles_stream_created` (`streaming_id`,`created_at` DESC,`id` DESC);

--
-- Indices de la tabla `perfiles_familiar`
--
ALTER TABLE `perfiles_familiar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_streaming` (`streaming_id`),
  ADD KEY `idx_correo` (`correo`);

--
-- Indices de la tabla `perfiles_pausa`
--
ALTER TABLE `perfiles_pausa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_streaming_id` (`streaming_id`),
  ADD KEY `idx_correo` (`correo`);

--
-- Indices de la tabla `perfiles_stock`
--
ALTER TABLE `perfiles_stock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_streaming_id` (`streaming_id`),
  ADD KEY `idx_correo` (`correo`);

--
-- Indices de la tabla `streamings`
--
ALTER TABLE `streamings`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cobros`
--
ALTER TABLE `cobros`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cuentas`
--
ALTER TABLE `cuentas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de la tabla `iptv`
--
ALTER TABLE `iptv`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de la tabla `iptv_backup`
--
ALTER TABLE `iptv_backup`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `iptv_cuentas`
--
ALTER TABLE `iptv_cuentas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `iptv_perfiles`
--
ALTER TABLE `iptv_perfiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `perfiles`
--
ALTER TABLE `perfiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT de la tabla `perfiles_familiar`
--
ALTER TABLE `perfiles_familiar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `perfiles_pausa`
--
ALTER TABLE `perfiles_pausa`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `perfiles_stock`
--
ALTER TABLE `perfiles_stock`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT de la tabla `streamings`
--
ALTER TABLE `streamings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
