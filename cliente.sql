-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-06-2026 a las 17:28:04
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bd_ventaplus`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id` int(11) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidoPaterno` varchar(100) NOT NULL,
  `apellidoMaterno` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estado` char(1) DEFAULT 'A'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id`, `dni`, `nombres`, `apellidoPaterno`, `apellidoMaterno`, `telefono`, `correo`, `estado`) VALUES
(1, '77777777', 'Carlos', 'Mendoza', 'Ram', '987654321', 'carlos@correo.com', 'I'),
(2, '88888888', 'Ana', 'gaucho', 'florezzzzz', '912345678', 'ana@correo.com', 'I'),
(3, '66666666', 'juan', 'torres', 'toreo', '944319122', 'dasdas@gmail.com', 'I'),
(4, '11112222', 'Luis Alberto', 'Quispe', 'Mamani', '991234567', 'luis.quispe@correo.com', 'I'),
(5, '22223333', 'MarÃ­a Fernanda', 'Gonzaleaaa', 'PÃ©rez', '992345678', 'maria.gonzales@correo.com', 'A'),
(6, '33334444', 'Jorge Luis', 'Rodríguez', 'Sánchez', '993456789', 'jorge.rodriguez@correo.com', 'A'),
(7, '44445555', 'Diana Carolina', 'López', 'Rojas', '994567890', 'diana.lopez@correo.com', 'A'),
(8, '55556666', 'Kevin Jhoel', 'Martínez', 'García', '995678901', 'kevin.martinez@correo.com', 'A'),
(9, '66667777', 'Stefany Solange', 'Chávez', 'Palomino', '996789012', 'stefany.chavez@correo.com', 'A'),
(10, '77778888', 'Christian Omar', 'Ramírez', 'Cruz', '997890123', 'christian.ramirez@correo.com', 'A'),
(11, '88889999', 'Andrea Beatriz', 'Flores', 'Huamán', '998901234', 'andrea.flores@correo.com', 'A'),
(12, '99990000', 'Juan Carlos', 'Espinoza', 'Torres', '999012345', 'juan.espinoza@correo.com', 'A'),
(13, '12341234', 'Fiorella Belén', 'Castillo', 'Vargas', '912345678', 'fiorella.castillo@correo.com', 'A'),
(14, '23452345', 'Diego Alonso', 'Gutiérrez', 'Mendoza', '923456789', 'diego.gutierrez@correo.com', 'A'),
(15, '34563456', 'Claudia Milagros', 'Reye', 'Delgado', '934567890', 'claudia.reyes@correo.com', 'A'),
(16, '45674567', 'Renzo Alessandro', 'Salazar', 'Campos', '945678901', 'renzo.salazar@correo.com', 'I'),
(17, '56785678', 'Nataly Vanessa', 'Peña', 'Arias', '956789012', 'nataly.pena@correo.com', 'A'),
(18, '67896789', 'Anthony Bryan', 'Silva', 'Cárdenas', '967890123', 'anthony.silva@correo.com', 'A'),
(19, '78907890', 'Valeria Alejandra', 'Alva', 'Benites', '978901234', 'valeria.alva@correo.com', 'A'),
(20, '89018901', 'Daniel Eduardo', 'Córdova', 'Paredes', '989012345', 'daniel.cordova@correo.com', 'A'),
(21, '90129012', 'Melissa Tatiana', 'Villanueva', 'Guerrero', '990123456', 'melissa.villanueva@correo.com', 'A'),
(22, '11223344', 'Miguel Ángel', 'Bustamante', 'Soto', '911223344', 'miguel.bustamante@correo.com', 'A'),
(23, '55667788', 'Gabriela lisbeth', 'Miranda', 'Luna', '955667788', 'gabriela.miranda@correo.com', 'A'),
(24, '76489311', 'tomi', 'perez', 'loza', '222222222', 'tomi@gmail.com', 'A'),
(25, '10000000', 'robin', 'tores', 'carrasco', '944319121', 'robin@correo.com', 'I'),
(26, '76488939', 'snayderpro', 'pro', 'protaer', '944318133', 'snayderpro@gmail.com', 'I'),
(28, '11111111', 'Claudia Milagros', 'rsa', 'rsaaaaaaaaaaaaaaaa', '99999999', '', 'A'),
(29, '4444444', 'josepgh', 'aeasedasd', 'asdasd', '99999999', '', 'A'),
(30, '87777777', 'joseph', 'affsdf', 'fsdfsd', '944318122', 'dasdasd@asdasdas', 'A'),
(31, '79222222', 'dasdasdasdasdas', 'asdasdas', 'zxCzxcasd', '944318111', 'dasd@asdasd', 'A'),
(32, '79223222', 'rodrigo', 'dasdas', 'dassd', '944318111', 'eqweq@eqweqwe', 'A'),
(33, '821283w2', 'sanayer', 'dloasdasjm', 'kdnasd', '7632171673173112', 'dassa@das.com', 'A');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dni` (`dni`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
