-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-06-2026 a las 19:49:09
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
-- Base de datos: `cafeteria_escolar`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cafeteria`
--

CREATE TABLE `cafeteria` (
  `id_cafeteria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `horario` varchar(100) NOT NULL,
  `ubicacion` varchar(150) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cafeteria`
--

INSERT INTO `cafeteria` (`id_cafeteria`, `nombre`, `descripcion`, `horario`, `ubicacion`, `telefono`, `email`, `logo`) VALUES
(1, 'cafeteria', 'En esta cafeteria tenemos productos de calidad', '10:50am a 2:10pm', 'Santiago Casandeje CECyTEM', '7122305252', 'cecycafeteria@gmail.com', 'Cecytem');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descrpcion` text NOT NULL,
  `activo` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descrpcion`, `activo`) VALUES
(1, 'bebidas', 'bebidas frescas', 1),
(16, 'postres', 'postres ricos', 1),
(20, 'Platillos', 'Se venden ricos platillos para la comunidad escolar', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(8,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(2, 3, 13, 1, 30.00, 30.00),
(3, 4, 13, 1, 30.00, 30.00),
(4, 4, 14, 1, 20.00, 20.00),
(5, 5, 13, 1, 30.00, 30.00),
(6, 5, 14, 1, 20.00, 20.00),
(7, 6, 13, 1, 30.00, 30.00),
(8, 7, 13, 1, 30.00, 30.00),
(9, 7, 14, 1, 20.00, 20.00),
(10, 8, 14, 1, 20.00, 20.00),
(11, 9, 14, 1, 20.00, 20.00),
(12, 9, 13, 1, 30.00, 30.00),
(13, 9, 15, 1, 35.00, 35.00),
(14, 10, 13, 1, 30.00, 30.00),
(15, 11, NULL, 1, 30.00, 30.00),
(16, 11, NULL, 1, 87.00, 87.00),
(17, 12, NULL, 1, 30.00, 30.00),
(18, 14, NULL, 2, 30.00, 60.00),
(19, 15, NULL, 1, 20.00, 20.00),
(20, 16, NULL, 1, 35.00, 35.00),
(21, 17, NULL, 1, 30.00, 30.00),
(22, 18, 13, 1, 30.00, 30.00),
(23, 19, 20, 1, 15.00, 15.00),
(24, 19, 21, 1, 15.00, 15.00),
(25, 20, 20, 1, 15.00, 15.00),
(26, 21, 13, 1, 30.00, 30.00),
(27, 21, 20, 1, 15.00, 15.00),
(28, 21, 21, 1, 15.00, 15.00),
(29, 22, 20, 1, 15.00, 15.00),
(30, 23, 14, 8, 20.00, 160.00),
(31, 23, 13, 5, 30.00, 150.00),
(32, 23, 15, 1, 35.00, 35.00),
(33, 23, 20, 3, 15.00, 45.00),
(34, 24, 15, 1, 35.00, 35.00),
(35, 24, 14, 1, 20.00, 20.00),
(36, 24, 13, 1, 30.00, 30.00),
(37, 24, 19, 1, 35.00, 35.00),
(38, 24, 20, 1, 15.00, 15.00),
(39, 24, 21, 1, 15.00, 15.00),
(40, 25, 15, 1, 35.00, 35.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `metodo_pago` varchar(56) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha_pago` date NOT NULL,
  `referencia` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `id_pedido`, `metodo_pago`, `monto`, `fecha_pago`, `referencia`) VALUES
(1, 1, 'Efectivo', 35.00, '2026-05-19', 'torta de pierna');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `estado` varchar(50) NOT NULL,
  `observaciones` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `id_usuario`, `fecha`, `total`, `estado`, `observaciones`) VALUES
(1, 3, '2026-05-19', 35.00, 'Terminado', 'se vendio una torta de pierna'),
(2, 3, '2026-06-16', 30.00, 'Pendiente', 'Pedido realizado desde la aplicación'),
(3, 3, '2026-06-16', 30.00, 'Pendiente', 'Pedido realizado desde la aplicación'),
(4, 3, '2026-06-16', 50.00, 'Pendiente', 'Pedido realizado exitosamente'),
(5, 3, '2026-06-16', 50.00, 'Pendiente', 'Pedido realizado exitosamente'),
(6, 4, '2026-06-16', 30.00, 'Pendiente', 'Pedido realizado exitosamente'),
(7, 4, '2026-06-16', 50.00, 'Pendiente', 'Pedido realizado exitosamente'),
(8, 4, '2026-06-17', 20.00, 'Pendiente', 'Pedido realizado exitosamente'),
(9, 4, '2026-06-17', 85.00, 'Pendiente', 'Pedido realizado exitosamente'),
(10, 4, '2026-06-17', 117.00, 'Pendiente', 'Pedido realizado desde el frontend'),
(11, 4, '2026-06-17', 117.00, 'Pendiente', 'Pedido realizado desde frontend'),
(12, 4, '2026-06-17', 30.00, 'Pendiente', 'Pedido realizado desde frontend'),
(13, 4, '2026-06-17', 60.00, 'Pendiente', 'Pedido realizado desde frontend'),
(14, 4, '2026-06-17', 60.00, 'Pendiente', 'Pedido realizado desde frontend'),
(15, 4, '2026-06-17', 20.00, 'Pendiente', 'Pedido realizado desde frontend'),
(16, 4, '2026-06-19', 35.00, 'Pendiente', 'Pedido realizado desde frontend'),
(17, 4, '2026-06-19', 30.00, 'Pendiente', 'Pedido realizado desde frontend'),
(18, 4, '2026-06-19', 30.00, 'Pendiente', 'Pedido realizado desde frontend'),
(19, 4, '2026-06-19', 30.00, 'Pendiente', 'Pedido realizado desde frontend'),
(20, 4, '2026-06-19', 15.00, 'Pendiente', 'Pedido realizado desde frontend'),
(21, 4, '2026-06-19', 60.00, 'Pendiente', 'Pedido realizado desde frontend'),
(22, 4, '2026-06-22', 15.00, 'Pendiente', 'Pedido realizado desde frontend'),
(23, 4, '2026-06-22', 390.00, 'Pendiente', 'Pedido realizado desde frontend'),
(24, 4, '2026-06-22', 150.00, 'Pendiente', 'Pedido realizado desde frontend'),
(25, 4, '2026-06-22', 35.00, 'Pendiente', 'Pedido realizado desde frontend');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_productos` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descrpcion` text NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `imagen` varchar(255) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `activo` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_productos`, `nombre`, `descrpcion`, `precio`, `stock`, `imagen`, `id_categoria`, `activo`) VALUES
(13, 'Sopes', 'queso, lechuga , salsa', 30.00, 7, 'https://th.bing.com/th/id/R.2b71fd462a8c5ca305700f4eab2909e1?rik=A4VhMv7EXg9EOw&pid=ImgRaw&r=0', 20, 1),
(14, 'Fresas con Crema', 'Fresas, Crema, Lechera etc.', 20.00, 10, 'https://tse4.mm.bing.net/th/id/OIP.JCsptHTLAQdJ7gc-UiI3cAHaLH?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 16, 1),
(15, 'Chilaquiles', 'Verdes, queso, crema y pollo', 35.00, 16, 'https://patijinich.com/wp-content/uploads/2012/10/04_GreenChilaquilesRoastedTomatilloSauce_101_Cropped-copy.jpg', 20, 1),
(19, 'Pozole con carne de res', 'carne de res, maíz , lechuga, cebolla, cilandro', 35.00, 8, 'https://tse3.mm.bing.net/th/id/OIP.DoxglWBJSRlU3pS14n4_RAHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 20, 1),
(20, 'Agua de fresa', 'Hielos, azucar', 15.00, 12, 'https://tse4.mm.bing.net/th/id/OIP.ncIF84SE7nMg4CndEsduCAHaE8?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 1, 1),
(21, 'Agua de piña', 'Hielos , azúcar', 15.00, 17, 'https://www.muydelish.com/wp-content/uploads/2022/05/pineapple-water-recipe.jpg', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre`, `descripcion`) VALUES
(1, 'Juan', 'Administrador'),
(2, 'Sergio', 'Estudiante');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `fecha_registro` date NOT NULL,
  `activo` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `id_rol`, `fecha_registro`, `activo`) VALUES
(3, 'Juan', 'juan2@gmail.com', '12354', 1, '2026-05-18', 1),
(4, 'Sergio', 'sergio@gmail.com', '3456', 2, '2026-05-14', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cafeteria`
--
ALTER TABLE `cafeteria`
  ADD PRIMARY KEY (`id_cafeteria`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `fk_detalle_pedido` (`id_pedido`),
  ADD KEY `fk_detalle_producto` (`id_producto`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `fk_pago_pedido` (`id_pedido`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `fk_pedido_usuario` (`id_usuario`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_productos`),
  ADD KEY `fk_producto_categoria` (`id_categoria`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_usuario_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cafeteria`
--
ALTER TABLE `cafeteria`
  MODIFY `id_cafeteria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_productos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `fk_detalle_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  ADD CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_productos`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `fk_pago_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`);

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `fk_pedido_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
