CREATE TABLE `solicitudrecuperarpassword` (
  `ID_Solicitud` uuid NOT NULL,
  `Email` varchar(500) NOT NULL,
  `FechaSolicitud` datetime NOT NULL DEFAULT current_timestamp(),
  `FechaVencimiento` datetime NOT NULL,
  `Codigo` varchar(50) DEFAULT NULL,
  `CodigoVerificacion` varchar(50) DEFAULT NULL,
  `Activo` int(11) DEFAULT 0,
  PRIMARY KEY (`ID_Solicitud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
