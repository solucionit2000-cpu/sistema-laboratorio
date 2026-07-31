-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-08-2026 a las 01:02:15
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
-- Base de datos: `laboratorio_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cotizaciones`
--

CREATE TABLE `cotizaciones` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_cotizacion`
--

CREATE TABLE `detalle_cotizacion` (
  `id` int(11) NOT NULL,
  `cotizacion_id` int(11) NOT NULL,
  `examen_id` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examenes`
--

CREATE TABLE `examenes` (
  `id` int(11) NOT NULL,
  `seccion_id` int(11) NOT NULL,
  `nombre_examen` varchar(150) NOT NULL,
  `tubo_muestra` varchar(100) NOT NULL,
  `tipo_muestra` varchar(100) DEFAULT NULL,
  `condicion_muestra` varchar(255) NOT NULL,
  `tiempo_resultado` varchar(100) DEFAULT NULL,
  `precio_base` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `examenes`
--

INSERT INTO `examenes` (`id`, `seccion_id`, `nombre_examen`, `tubo_muestra`, `tipo_muestra`, `condicion_muestra`, `tiempo_resultado`, `precio_base`) VALUES
(1006, 4, 'Interleuquina IL 6', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 160.00),
(1007, 4, '17-OH Progesterona', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 34.00),
(1008, 4, 'Ácido Fólico Intraeritrocitario', 'Lila', 'Sangre con EDTA', 'No ayunas', '7 días', 98.00),
(1009, 4, 'Ácido Fólico Sérico', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 33.00),
(1010, 4, 'Ácido Láctico (Lactato)', 'Rojo o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1011, 4, 'Ácido Úrico', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 7.50),
(1012, 4, 'Ácido Úrico en Orina 24hr', 'Galonera', 'Orina 24H', 'No ayunas', 'Mismo día', 7.50),
(1013, 4, 'Ácido Valproico, Dosaje', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '4 días', 97.00),
(1014, 4, 'Ácidos Biliares', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 60.00),
(1015, 4, 'ACTH - Adrenocorticotropa', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 44.00),
(1016, 4, 'Aglutinaciones en Placa (Tifoidea, Brucellas)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 28.00),
(1017, 4, 'Aglutinaciones en Tubo (Tifoidea, Brucellas)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '3 días', 24.00),
(1018, 4, 'Albúmina Sérica o en Orina', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 15.00),
(1019, 4, 'Alfafetoproteína (AFP)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 33.00),
(1020, 4, 'Amilasa', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 19.00),
(1021, 4, 'Amilasa en Orina 24hr', 'Galonera', 'Orina 24H', 'No ayunas', 'Mismo día', 19.00),
(1022, 4, 'ANCA C (PR3)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1023, 4, 'ANCA P (MPO)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1024, 4, 'ANCA Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1025, 4, 'Androstenediona', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 34.00),
(1026, 4, 'Anti Antígeno de Superficie (Anti HBs)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1027, 4, 'Anti Antígeno E, Hepatitis B (Anti HBe)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1028, 4, 'Anti Beta 2 Glicoproteína IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1029, 4, 'Anti Beta 2 Glicoproteína IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1030, 4, 'Anti Cardiolipina IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 36.00),
(1031, 4, 'Anti Cardiolipina IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 36.00),
(1032, 4, 'Anti CCP', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 70.00),
(1033, 4, 'Anti DNA Nativo (DS)/(SS) c/u', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 43.00),
(1034, 4, 'Anti Fosfolípidos (ACL + AL) IgG (Perfil SAF)', 'Rojo y Celeste', 'Suero / Plasma citratado', 'No ayunas', 'Día siguiente', 78.00),
(1035, 4, 'Anti Fosfolípidos (ACL + AL) IgM (Perfil SAF)', 'Rojo y Celeste', 'Suero / Plasma citratado', 'No ayunas', 'Día siguiente', 78.00),
(1036, 4, 'Anti Fosfolípidos Panel Completo (IgG)', 'Rojo y Celeste', 'Suero / Plasma citratado', 'No ayunas', 'Día siguiente', 122.00),
(1037, 4, 'Anti Fosfolípidos Panel Completo (IgM)', 'Rojo y Celeste', 'Suero / Plasma citratado', 'No ayunas', 'Día siguiente', 122.00),
(1038, 4, 'Anti Microsomales', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 34.00),
(1039, 4, 'Anti Mitocondriales (AMA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 50.00),
(1040, 4, 'Anti Músculo Liso (ASMA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 50.00),
(1041, 4, 'Anti Nucleares (ANA Método IFI)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '4 días', 72.00),
(1042, 4, 'Anti Nucleares (ANA Screen)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1043, 4, 'Anti Peroxidasa (TPO)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 34.00),
(1044, 4, 'Anti Smith (SM)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 37.00),
(1045, 4, 'Anti SS-A (RO)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1046, 4, 'Anti SS-B (LA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1047, 4, 'Anti Tiroglobulina (A-TG)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 44.00),
(1048, 4, 'Anticoagulante Lúpico', 'Celeste', 'Plasma citratado', 'No ayunas', 'Día siguiente', 35.00),
(1049, 4, 'Anticore IgG Hepatitis B', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1050, 4, 'Anticore IgM Hepatitis B', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1051, 4, 'Anticore Total Hepatitis B (HBc)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1052, 4, 'Antiestreptolisina \"O\" (ASO) Cuanti', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 25.00),
(1053, 4, 'Antiestreptolisina \"O\" (ASO) Látex', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1054, 4, 'Antígeno Carcinoembrionario (CEA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1055, 4, 'Antígeno de Superficie (HBsAg) ELISA', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1056, 4, 'Antígeno de Superficie (HBsAg) Rápida', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 22.00),
(1057, 4, 'Antígeno E, Hepatitis B (HBeAg)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1058, 4, 'BAAF Tiroideo', 'Láminas fijadas alcohol', 'Tejido tiroideo', 'No especifica', '10 días', 80.00),
(1059, 4, 'Benzodiacepina', 'Frasco', 'Orina simple', 'No ayunas', 'Mismo día', 28.00),
(1060, 4, 'Beta 2 Microglobulina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1061, 4, 'Bilirrubina Total y Fraccionada', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 10.50),
(1062, 4, 'Biopsia Grande', 'Frasco c/ formol', 'Pieza quirúrgica', 'No ayunas', '10 días', 155.00),
(1063, 4, 'Biopsia Mediana', 'Frasco c/ formol', 'Vesícula, apéndice', 'No ayunas', '10 días', 105.00),
(1064, 4, 'Biopsia Punch (Piel)', 'Frasco c/ formol', 'Piel', 'No ayunas', '10 días', 85.00),
(1065, 4, 'Biopsias Pequeñas (Endoscópicas, Cérvix)', 'Frasco c/ formol', 'Gástrica, cérvix', 'No ayunas', '10 días', 85.00),
(1066, 4, 'Block Cell', 'Frasco c/ formol', 'Varios', 'No ayunas', '10 días', 80.00),
(1067, 4, 'Biopsia Residuo Hospitalario > 2 kg', 'Frasco c/ formol', 'Varios', 'No ayunas', 'Desecho', 110.00),
(1068, 4, 'Brucella IgM (ELISA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1069, 4, 'Brucellas 2-Mercaptoetanol', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '2 días', 35.00),
(1070, 4, 'Brucellas - Ac. Bloqueadores', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 25.00),
(1071, 4, 'Brucellas en Placa', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 10.00),
(1072, 4, 'Brucellas Fenómeno de Zona', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 22.00),
(1073, 4, 'Brucellas Rosa de Bengala', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 22.00),
(1074, 4, 'BUN (Nitrógeno Ureico)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 10.00),
(1075, 4, 'Ca-125 (Ovarios)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1076, 4, 'Ca-15.3 (Mama)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1077, 4, 'Ca-19.9 (Colón, Páncreas)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1078, 4, 'Ca-72.4 (Estómago)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1079, 4, 'Calcio en Orina 24hr', 'Galonera', 'Orina 24H', 'No ayunas', 'Mismo día', 15.00),
(1080, 4, 'Calcio Iónico', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 20.00),
(1081, 4, 'Calcio Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1082, 4, 'Calcitonina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 43.00),
(1083, 4, 'Carbamazepina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '3 días', 80.00),
(1084, 4, 'Células L.E', 'Rojo sin centrifugar', 'Coágulo sanguíneo', 'No ayunas', 'Mismo día', 20.00),
(1085, 4, 'Cisticercosis - Western Blot', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '6 días', 220.00),
(1086, 4, 'Citomegalovirus IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1087, 4, 'Citomegalovirus IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1088, 4, 'Chlamydia IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1089, 4, 'Chlamydia IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1090, 4, 'Cloro (Cl) (Suero y Orina)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1091, 4, 'Cobre Orina', 'Frasco orina', 'Orina simple o 24H', 'No ayunas', '7 días', 105.00),
(1092, 4, 'Cobre Sangre', 'Rojo o Amarillo', 'Suero', 'No ayunas', '7 días', 90.00),
(1093, 4, 'Zinc Sérico', 'Rojo o Amarillo', 'Suero', 'Ayunas', '10 días hábiles', 116.00),
(1094, 4, 'Colesterol HDL', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.00),
(1095, 4, 'Colesterol LDL', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.00),
(1096, 4, 'Colesterol Total', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 12.00),
(1097, 4, 'Colesterol VLDL', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.00),
(1098, 4, 'Colinesterasa', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 25.00),
(1099, 4, 'Coloración Gram', 'Lámina fijada', 'Secreciones (varios)', 'No ayunas', 'Día siguiente', 12.00),
(1100, 4, 'Coloración Giemsa', 'Lámina fijada', 'Secreciones (varios)', 'No ayunas', 'Mismo día', 15.00),
(1101, 4, 'Coloración Kinyoun (Coccidios)', 'Lámina fijada', 'Heces', 'No ayunas', 'Mismo día', 12.00),
(1102, 4, 'Coloración Tinta China', 'Tubo estéril', 'LCR, líquidos, otros', 'No ayunas', 'Mismo día', 15.00),
(1103, 4, 'Complemento C3', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1104, 4, 'Complemento C4', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1105, 4, 'Constantes Corpusculares', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 15.00),
(1106, 4, 'Coombs Directo', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 25.00),
(1107, 4, 'Coombs Indirecto', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 25.00),
(1108, 4, 'Coprocultivo', 'Frasco rotulado', 'Heces', 'No ayunas', '4 días', 25.00),
(1109, 4, 'Coproparasitológico Funcional', 'Frasco rotulado', 'Heces', 'No ayunas', 'Día siguiente', 28.00),
(1110, 4, 'Cortisol Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1111, 4, 'Cortisol Total (am, pm) c/u', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1112, 4, 'CPK MB (Isoenzima MB)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 30.00),
(1113, 4, 'CPK Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 25.00),
(1114, 4, 'Creatinina', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.00),
(1115, 4, 'Crioaglutininas', 'Lila / Rojo / Amarillo', 'Suero', 'No ayunas', 'Mismo día', 28.00),
(1116, 4, 'Cromo Orina', 'Frasco orina', 'Orina simple o 24H', 'No ayunas', '7 días', 95.00),
(1117, 4, 'Cromo Sangre', 'Lila', 'Sangre total c/ EDTA', 'No ayunas', '7 días', 90.00),
(1118, 4, 'Cuerpos Cetónicos en Orina', 'Frasco', 'Orina simple', 'No ayunas', 'Mismo día', 10.00),
(1119, 4, 'Cultivo de Esputo (Gérmenes comunes)', 'Frasco boca ancha', 'Esputo', 'No ayunas', '4 días', 28.00),
(1120, 4, 'Cultivo de Hongos', 'Tubo / Frasco estéril', 'Raspado / Muestras', 'No ayunas', '21 días', 28.00),
(1121, 4, 'Cultivo de Líquidos (Pleural, Sinovial, LCR)', 'Tubo / Frasco estéril', 'Líquidos varios', 'No ayunas', '4 días', 28.00),
(1122, 4, 'Cultivo de Secreciones (Varios) c/u', 'Tubo / Frasco estéril', 'Secreciones varias', 'No ayunas', '4 días', 28.00),
(1123, 4, 'Cultivo de Semen', 'Frasco', 'Líquido seminal', 'No ayunas', '4 días', 28.00),
(1124, 4, 'CYFRA 21.1', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '24 horas', 37.00),
(1125, 4, 'Dengue', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 55.00),
(1126, 4, 'Depuración de Creatinina', 'Rojo y Galonera', 'Suero y Orina 24hr', 'No ayunas', 'Mismo día', 25.00),
(1127, 4, 'Deshidrogenasa Láctica (DHL)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 25.00),
(1128, 4, 'DHEA (Deshidroepiandrosterona)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 29.00),
(1129, 4, 'DHEAS (Deshidroepiandrosterona Sulfato)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 29.00),
(1130, 4, 'Digoxina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '3 días', 75.00),
(1131, 4, 'Dímero D', 'Celeste', 'Plasma citratado', 'No ayunas', 'Mismo día', 38.00),
(1132, 4, 'Directo KOH (Hifas y Levaduras)', 'Lámina', 'Raspado varios', 'No ayunas', 'Mismo día', 15.00),
(1133, 4, 'Directo Leishmaniasis', 'Lámina', 'Raspado varios', 'No ayunas', 'Mismo día', 15.00),
(1134, 4, 'Dosaje de Cocaína', 'Frasco', 'Orina simple', 'No ayunas', 'Día siguiente', 35.00),
(1135, 4, 'Dosaje de Marihuana', 'Frasco', 'Orina simple', 'No ayunas', 'Día siguiente', 35.00),
(1136, 4, 'EBNA IgG (Mononucleosis)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1137, 4, 'EBNA IgM (Mononucleosis)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1138, 4, 'Electrolitos (Na, K, Cl)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 31.00),
(1139, 4, 'Electrolitos (Na, K, Cl) Orina Simple y 24h', 'Frasco orina / Galonera', 'Orina', 'No ayunas', 'Mismo día', 31.00),
(1140, 4, 'Espermatograma', 'Frasco', 'Líquido seminal', 'No ayunas', 'Mismo día', 45.00),
(1141, 4, 'Estradiol Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1142, 4, 'Estradiol Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1143, 4, 'Estriol Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1144, 4, 'Estriol Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1145, 4, 'Estrógeno', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1146, 4, 'Estudio LCR (Citológico, Glucosa, Proteínas, DHL, ADA)', '2 Frascos estériles', 'L.C.R.', 'No ayunas', 'Mismo día', 60.00),
(1147, 4, 'Estudio Líquido Pleural (Citológico, Glucosa, Proteínas, DHL, ADA)', '2 Frascos estériles', 'Líquido pleural', 'No ayunas', 'Mismo día', 60.00),
(1148, 4, 'Estudio Líquido Sinovial (Citológico, Glucosa, Proteínas, DHL, FR, Ácido Úrico)', '2 Frascos estériles', 'Líquido sinovial', 'No ayunas', 'Mismo día', 70.00),
(1149, 4, 'Examen Completo de Orina (ECO)', 'Frasco', 'Orina simple', 'No ayunas', 'Mismo día', 12.00),
(1150, 4, 'Factor Reumatoide (Látex)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1151, 4, 'Factor Reumatoide Cuantitativo (ITB)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 22.00),
(1152, 4, 'Fenitoína, Dosaje', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '3 días', 60.00),
(1153, 4, 'Ferritina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1154, 4, 'Fibrinógeno', 'Celeste', 'Plasma citratado', 'No ayunas', 'Mismo día', 24.00),
(1155, 4, 'Fosfatasa Ácida Prostática', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 32.00),
(1156, 4, 'Fosfatasa Ácida Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 32.00),
(1157, 4, 'Fosfatasa Alcalina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 10.00),
(1158, 4, 'Fósforo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1159, 4, 'Fósforo en Orina 24hr', 'Galonera', 'Orina 24H', 'No ayunas', 'Mismo día', 15.00),
(1160, 4, 'FSH - Hormona Folículo Estimulante', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1161, 4, 'FTA Absorbido (IFI)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '2 días', 35.00),
(1162, 4, 'Gammaglutamil Transpeptidasa (GGT)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 24.00),
(1163, 4, 'Glucosa Basal', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.00),
(1164, 4, 'Glucosa Post Prandial', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 10.00),
(1165, 4, 'Gota Gruesa', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 12.00),
(1166, 4, 'Grupo Sanguíneo y Factor Rh', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 10.00),
(1167, 4, 'Haptoglobina', 'Amarillo', 'Suero', 'No ayunas', '4 días', 80.00),
(1168, 4, 'HCG Subunidad Beta Cualitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1169, 4, 'HCG Subunidad Beta Cuantitativo (CLIA)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1170, 4, 'Heces Seriado x 3', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 25.00),
(1171, 4, 'Heces Simple x 1', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 12.00),
(1172, 4, 'Helicobacter Pylori IgA', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1173, 4, 'Helicobacter Pylori IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1174, 4, 'Helicobacter Pylori IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1175, 4, 'Hemocultivo c/ medio BIF', 'Envase estéril', 'Sangre en medio BIF', 'No ayunas', 'Hasta 21 días', 55.00),
(1176, 4, 'Hemoglobina Glicosilada (HbA1c)', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 35.00),
(1177, 4, 'Hemoglobina y Hematocrito', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 10.50),
(1178, 4, 'Hemograma Automatizado', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 14.00),
(1179, 4, 'Hepatitis A IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1180, 4, 'Hepatitis A IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1181, 4, 'Hepatitis A Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1182, 4, 'Hepatitis C - ELISA (Anti HCV)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1183, 4, 'Herpes I IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1184, 4, 'Herpes I IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1185, 4, 'Herpes II IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1186, 4, 'Herpes II IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1187, 4, 'Hidatidosis - ELISA', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1188, 4, 'Hidatidosis - Western Blot', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '5 días', 155.00),
(1189, 4, 'Hierro Sérico', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 19.50),
(1190, 4, 'HIV - ELISA (4ta Generación)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 26.00),
(1191, 4, 'HIV 1 - Western Blot (Confirmatoria)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '4 días', 260.00),
(1192, 4, 'HIV 1-2 Dot Blot (Confirmatoria)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '24 horas', 195.00),
(1193, 4, 'HIV Prueba Rápida', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 18.00),
(1194, 4, 'Hormona Antimülleriana', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 130.00),
(1195, 4, 'Hormona del Crecimiento (HGH)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1196, 4, 'HTLV 1-2', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1197, 4, 'HTLV 1-2 Western Blot', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '4 días', 250.00),
(1198, 4, 'IGF-1 (Factor Insulínico de Crecimiento)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 60.00),
(1199, 4, 'Inmunoglobulina A', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1200, 4, 'Inmunoglobulina E', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1201, 4, 'Inmunoglobulina G', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1202, 4, 'Inmunoglobulina M', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1203, 4, 'Insulina Basal', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1204, 4, 'Insulina Post Prandial', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1205, 4, 'Insulina Tolerancia (4 dosajes)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 105.00),
(1206, 4, 'Lámina Periférica', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 18.00),
(1207, 4, 'LH - Hormona Luteinizante', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1208, 4, 'Lipasa', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 26.00),
(1209, 4, 'Lípidos Totales', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 15.00),
(1210, 4, 'Litio', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '5 días', 70.00),
(1211, 4, 'Magnesio', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1212, 4, 'Mercurio Orina', 'Frasco orina', 'Orina simple', 'No ayunas', '7 días', 105.00),
(1213, 4, 'Mercurio Sangre', 'Lila', 'Sangre total c/ EDTA', 'No ayunas', '7 días', 105.00),
(1214, 4, 'Método de Concentración Parásitos', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 15.00),
(1215, 4, 'Microalbuminuria Orina 24h', 'Frasco', 'Orina simple / 24H', 'No ayunas', 'Mismo día', 30.00),
(1216, 4, 'Microalbuminuria Orina Simple', 'Frasco', 'Orina simple', 'No ayunas', 'Mismo día', 30.00),
(1217, 4, 'Mioglobina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 35.00),
(1218, 4, 'NTX Telopeptido Orina Simple', 'Frasco orina', 'Orina simple', 'No ayunas', '20 días', 135.00),
(1219, 4, 'Papanicolaou - Cérvico Vaginal', 'Lámina fijada', 'Secreción cérvico vaginal', 'No ayunas', '4 días', 18.00),
(1220, 4, 'Papanicolaou - Líquidos (Pleural, Ascítico)', 'Lámina fijada', 'Líquidos, secreciones', 'No ayunas', '4 días', 24.00),
(1221, 4, 'Paratohormona (PTH-M)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1222, 4, 'Paratohormona Intacta (PTH-I)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1223, 4, 'Péptido C', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 40.00),
(1224, 4, 'PCR Ultra Sensible', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1225, 4, 'Plomo Orina', 'Frasco orina', 'Orina simple', 'No ayunas', '7 días', 105.00),
(1226, 4, 'Plomo Sangre', 'Lila', 'Sangre total c/ EDTA', 'No ayunas', '7 días', 105.00),
(1227, 4, 'Potasio (K)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1228, 4, 'Pro BNP (Insuficiencia Cardíaca)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 180.00),
(1229, 4, 'Procalcitonina (Sepsis)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 170.00),
(1230, 4, 'Progesterona', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1231, 4, 'Prolactina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1232, 4, 'Prolactina Pool 1 Dosaje', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1233, 4, 'Prolactina Pool 3 Dosajes', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 38.00),
(1234, 4, 'Proteína C Reactiva (Látex)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1235, 4, 'Proteína C Reactiva Cuantitativo (ITB)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 21.00),
(1236, 4, 'Proteínas Total y Fraccionada', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.50),
(1237, 4, 'Proteinograma Electroforético', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', '3 días', 58.00),
(1238, 4, 'Proteinuria 24hr', 'Galonera', 'Orina 24H', 'No ayunas', 'Mismo día', 25.00),
(1239, 4, 'PSA Índice', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 42.00),
(1240, 4, 'PSA Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1241, 4, 'PSA Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1242, 4, 'Recuento de Eosinófilos', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 10.00),
(1243, 4, 'Recuento de Plaquetas', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 10.00),
(1244, 4, 'Reticulocitos', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 15.00),
(1245, 4, 'Rotavirus en Heces', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 29.00),
(1246, 4, 'RPR Cualitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 12.00),
(1247, 4, 'RPR Cuantitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 20.00),
(1248, 4, 'Rubéola IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1249, 4, 'Rubéola IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1250, 4, 'Rx Inflamatoria en Heces', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 12.00),
(1251, 4, 'Saturación de Transferrina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 30.00),
(1252, 4, 'SCL 70', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 45.00),
(1253, 4, 'Set de Brucelas', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', '3 días', 80.00),
(1254, 4, 'Paul Bunnell', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 35.00),
(1255, 4, 'Sífilis ELISA', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1256, 4, 'Sodio', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1257, 4, 'T3 (Triyodotironina)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 24.00),
(1258, 4, 'T3 Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 25.50),
(1259, 4, 'T4 (Tiroxina)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 24.00),
(1260, 4, 'T4 Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 25.50),
(1261, 4, 'Test de ADA', 'Rojo y/o Amarillo', 'Suero / Líquido', 'No ayunas', 'Mismo día', 35.00),
(1262, 4, 'Test de Graham', 'Lámina con cinta', 'Residuos fecales', 'No ayunas', 'Mismo día', 12.00),
(1263, 4, 'Testosterona Total', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1264, 4, 'Testosterona Libre', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 30.00),
(1265, 4, 'Thevenon en Heces', 'Frasco', 'Heces', 'No ayunas', 'Mismo día', 15.00),
(1266, 4, 'Tiempo de Coagulación y Sangría', 'Lila', 'EDTA', 'No ayunas', 'Mismo día', 15.00),
(1267, 4, 'Tiempo de Protrombina, INR (TP)', 'Celeste', 'Plasma citratado', 'No ayunas', 'Día siguiente', 24.00),
(1268, 4, 'Tiempo de Trombina (TT)', 'Celeste', 'Plasma citratado', 'No ayunas', 'Día siguiente', 24.00),
(1269, 4, 'Tiempo de Tromboplastina (TPTa)', 'Celeste', 'Plasma citratado', 'No ayunas', 'Día siguiente', 24.00),
(1270, 4, 'Tiroglobulina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 40.00),
(1271, 4, 'Tolerancia a la Glucosa (4 Pbas)', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 30.00),
(1272, 4, 'Toxoplasma Gondii IgG', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1273, 4, 'Toxoplasma Gondii IgM', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1274, 4, 'Transaminasa Oxalacética (TGO)', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 12.50),
(1275, 4, 'Transaminasa Pirúvica (TGP)', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 12.50),
(1276, 4, 'Transferrina', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 28.00),
(1277, 4, 'Triglicéridos', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 15.00),
(1278, 4, 'Troponina I, Cuantitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 50.00),
(1279, 4, 'Troponina T, Cuantitativa', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 50.00),
(1280, 4, 'TSH (Hormona Tirotropina)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 24.00),
(1281, 4, 'TSH Ultrasensible', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 25.00),
(1282, 4, 'Urea', 'Rojo y/o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 10.50),
(1283, 4, 'Urocultivo', 'Frasco estéril', 'Orina', 'No ayunas', '4 días', 24.00),
(1284, 4, 'Urocultivo + ECO', 'Frasco estéril', 'Orina', 'No ayunas', '4 días', 28.00),
(1285, 4, 'Variante Du', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 18.00),
(1286, 4, 'VCA IgG (Mononucleosis)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1287, 4, 'VCA IgM (Mononucleosis)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1288, 4, 'VDRL Cualitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 15.00),
(1289, 4, 'VDRL Cuantitativo', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Mismo día', 18.00),
(1290, 4, 'Velocidad de Sedimentación (VSG)', 'Lila', 'Sangre con EDTA', 'No ayunas', 'Mismo día', 12.00),
(1291, 4, 'Vitamina B12', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 32.00),
(1292, 4, 'Vitamina D3 (1,25 Dihidroxi Colecalciferol)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 75.00),
(1293, 4, 'Vitamina D (25 Hidroxi Colecalciferol)', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 75.00),
(1294, 4, 'Waaler Rose', 'Rojo y/o Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 25.00),
(1295, 4, 'PVH Cepas de Alto Riesgo (COBAS)', 'Medio de transporte', 'Hisopado', 'No ayunas', '5 días', 310.00),
(1296, 4, 'COVID PCR Molecular', 'Medio de transporte', 'Hisopado', 'No ayunas', '24 horas', 150.00),
(1297, 4, 'HIV Carga Viral COBAS TAQ', 'Lila', 'Sangre total c/ EDTA', 'No ayunas', '7 días', 780.00),
(1298, 4, 'HLA B27', 'Consultar previo envío', 'Consultar', 'No ayunas', 'Consultar', 260.00),
(1299, 4, 'HBV Carga Viral COBAS TQ', 'Consultar previo envío', 'Consultar', 'No ayunas', 'Consultar', 720.00),
(1300, 4, 'HCV Carga Viral COBAS TQ', 'Consultar previo envío', 'Consultar', 'No ayunas', 'Consultar', 880.00),
(1301, 4, 'HTLV Carga Viral', 'Consultar previo envío', 'Consultar', 'No ayunas', 'Consultar', 680.00),
(1302, 4, 'Panel de Alergia (36 Alérgenos)', 'Rojo / Amarillo', 'Suero', 'No ayunas', '3 días', 185.00),
(1303, 4, 'Perfil ENA', 'Rojo / Amarillo', 'Suero', 'No ayunas', '3 días', 170.00),
(1304, 4, 'Perfil COVID I', 'Lila / Celeste / Rojo', 'Suero y Plasma', 'No ayunas', 'Día siguiente', 120.00),
(1305, 4, 'Perfil COVID II', 'Lila / Celeste / Rojo', 'Suero y Plasma', 'No ayunas', 'Día siguiente', 260.00),
(1306, 4, 'Perfil Anemia I', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 125.00),
(1307, 4, 'Perfil Anemia II', 'Lila y Rojo', 'Suero y Sangre EDTA', 'No ayunas', 'Día siguiente', 40.00),
(1308, 4, 'Perfil Lipídico', 'Rojo / Amarillo', 'Suero', 'Ayunas', 'Mismo día', 30.00),
(1309, 4, 'Perfil Lipídico + Lípidos Totales', 'Rojo / Amarillo', 'Suero', 'Ayunas', 'Mismo día', 40.00),
(1310, 4, 'Perfil Hepático', 'Rojo / Amarillo', 'Suero', 'Ayunas', 'Mismo día', 40.00),
(1311, 4, 'Perfil Hepático + GGTP', 'Rojo / Amarillo', 'Suero', 'Ayunas', 'Mismo día', 45.00),
(1312, 4, 'Perfil Cardíaco', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 92.00),
(1313, 4, 'Perfil de Coagulación', 'Celeste', 'Plasma citratado', 'No ayunas', 'Día siguiente', 58.00),
(1314, 4, 'Perfil Hormonal Femenino I', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 110.00),
(1315, 4, 'Perfil Hormonal Femenino II', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 80.00),
(1316, 4, 'Perfil Pre Natal I', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Mismo día', 68.00),
(1317, 4, 'Perfil Pre Natal II', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Mismo día (Urocultivo 4 días)', 60.00),
(1318, 4, 'Perfil Pre Natal III', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Mismo día (Urocultivo 4 días)', 50.00),
(1319, 4, 'Perfil Prenatal Completo', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Día siguiente', 85.00),
(1320, 4, 'Perfil Estudio Genético', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 90.00),
(1321, 4, 'Perfil Basal', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Mismo día', 60.00),
(1322, 4, 'Perfil Renal', 'Rojo y Frasco', 'Suero y Orina', 'Ayunas', 'Mismo día', 60.00),
(1323, 4, 'Perfil Reumático I', 'Rojo, Lila', 'Suero', 'No ayunas', 'Día siguiente', 60.00),
(1324, 4, 'Perfil Reumático II', '2 Tubos Rojos', 'Suero / Sin centrifugar', 'No ayunas', 'Día siguiente', 75.00),
(1325, 4, 'Perfil Tiroideo I', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 60.00),
(1326, 4, 'Perfil Tiroideo II', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 65.00),
(1327, 4, 'Perfil Androgénico', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 100.00),
(1328, 4, 'Perfil Masculino', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 100.00),
(1329, 4, 'TORCH IgM', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 125.00),
(1330, 4, 'TORCH IgG', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 125.00),
(1331, 4, 'Perfil TORCH Completo', 'Rojo / Amarillo', 'Suero', 'No ayunas', 'Día siguiente', 250.00),
(1332, 4, 'Perfil Chequeo General Anual', 'Lila y Rojo', 'Suero / Orina', 'Ayunas', 'Mismo día', 98.00),
(1333, 4, 'Perfil Pediátrico Completo', 'Lila y Rojo', 'Suero / Heces / Orina', 'Ayunas', 'Mismo día', 50.00),
(1334, 4, 'Paquete Control de Diabetes', 'Lila y Rojo', 'Suero / Sangre EDTA', 'Ayunas', 'Mismo día', 60.00),
(1335, 4, 'Paquete Metabólico Adulto Sano', 'Rojo o Amarillo', 'Suero', 'Ayunas', 'Mismo día', 28.00),
(1336, 4, 'Perfil Prostático', 'Rojo / Amarillo', 'PSA Total, PSA Libre, Índice PSA', 'No ayunas', 'Día siguiente', 75.00),
(1337, 4, 'Perfil Pre Operatorio', 'Rojo, Lila, Frasco', 'Suero, Sangre, Orina', 'Ayunas', 'Día siguiente', 115.00),
(1338, 4, 'Perfil Drogas de Abuso (Orina)', 'Frasco', 'Orina', 'Ayunas', 'Día siguiente', 75.00),
(1339, 4, 'Prueba COVID-19 Cuantitativa', 'Rojo / Amarillo', 'Suero', 'No ayunas', '24 horas', 70.00),
(1340, 4, 'Prueba COVID-19 Neutralizante', 'Rojo / Amarillo', 'Suero', 'No ayunas', '24 horas', 80.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencias`
--

CREATE TABLE `incidencias` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tipo_incidencia` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `estado` enum('PENDIENTE','EN_PROCESO','RESUELTO') DEFAULT 'PENDIENTE',
  `respuesta_solucion` text DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id` int(11) NOT NULL,
  `solicitud_id` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(50) NOT NULL,
  `estado_pago` enum('PENDIENTE','COMPLETADO','RECHAZADO') DEFAULT 'COMPLETADO',
  `codigo_operacion` varchar(100) DEFAULT NULL,
  `fecha_pago` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `planes`
--

CREATE TABLE `planes` (
  `id` int(11) NOT NULL,
  `nombre_plan` varchar(100) NOT NULL,
  `descuento_porcentaje` decimal(5,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `planes`
--

INSERT INTO `planes` (`id`, `nombre_plan`, `descuento_porcentaje`) VALUES
(1, 'Sin Plan / Regular', 0.00),
(2, 'Plan Salud Familiar', 15.00),
(3, 'Plan Adulto Mayor', 20.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `nombre_rol` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre_rol`) VALUES
(1, 'Administrador'),
(2, 'Paciente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id` int(11) NOT NULL,
  `nombre_seccion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id`, `nombre_seccion`) VALUES
(2, 'Bioquímica'),
(1, 'Hematología'),
(4, 'Inmunología'),
(3, 'Microbiología');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `seguimiento_etapas`
--

CREATE TABLE `seguimiento_etapas` (
  `id` int(11) NOT NULL,
  `solicitud_id` int(11) NOT NULL,
  `etapa` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes_analisis`
--

CREATE TABLE `solicitudes_analisis` (
  `id` int(11) NOT NULL,
  `cotizacion_id` int(11) NOT NULL,
  `estado_trazabilidad` enum('PRE_ANALITICA','ANALITICA','POST_ANALITICA','FINALIZADO') DEFAULT 'PRE_ANALITICA',
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `rol_id` int(11) NOT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `telefono_wa` varchar(20) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `rol_id`, `plan_id`, `nombre`, `correo`, `telefono_wa`, `password_hash`, `fecha_registro`) VALUES
(1, 1, NULL, 'Admin Principal', 'admin@labinnova.com', '999888777', '123456', '2026-07-30 21:47:34'),
(2, 2, 2, 'Franklin Choca', 'franklinchoca@gmail.com', '912345678', '654321', '2026-07-30 21:47:34');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cotizacion_id` (`cotizacion_id`),
  ADD KEY `examen_id` (`examen_id`);

--
-- Indices de la tabla `examenes`
--
ALTER TABLE `examenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seccion_id` (`seccion_id`);

--
-- Indices de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `solicitud_id` (`solicitud_id`);

--
-- Indices de la tabla `planes`
--
ALTER TABLE `planes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre_rol` (`nombre_rol`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre_seccion` (`nombre_seccion`);

--
-- Indices de la tabla `seguimiento_etapas`
--
ALTER TABLE `seguimiento_etapas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `solicitud_id` (`solicitud_id`);

--
-- Indices de la tabla `solicitudes_analisis`
--
ALTER TABLE `solicitudes_analisis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cotizacion_id` (`cotizacion_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `rol_id` (`rol_id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `examenes`
--
ALTER TABLE `examenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1341;

--
-- AUTO_INCREMENT de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `planes`
--
ALTER TABLE `planes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `seguimiento_etapas`
--
ALTER TABLE `seguimiento_etapas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `solicitudes_analisis`
--
ALTER TABLE `solicitudes_analisis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD CONSTRAINT `cotizaciones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD CONSTRAINT `detalle_cotizacion_ibfk_1` FOREIGN KEY (`cotizacion_id`) REFERENCES `cotizaciones` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_cotizacion_ibfk_2` FOREIGN KEY (`examen_id`) REFERENCES `examenes` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `examenes`
--
ALTER TABLE `examenes`
  ADD CONSTRAINT `examenes_ibfk_1` FOREIGN KEY (`seccion_id`) REFERENCES `secciones` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD CONSTRAINT `incidencias_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`solicitud_id`) REFERENCES `solicitudes_analisis` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `seguimiento_etapas`
--
ALTER TABLE `seguimiento_etapas`
  ADD CONSTRAINT `seguimiento_etapas_ibfk_1` FOREIGN KEY (`solicitud_id`) REFERENCES `solicitudes_analisis` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `solicitudes_analisis`
--
ALTER TABLE `solicitudes_analisis`
  ADD CONSTRAINT `solicitudes_analisis_ibfk_1` FOREIGN KEY (`cotizacion_id`) REFERENCES `cotizaciones` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`plan_id`) REFERENCES `planes` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
