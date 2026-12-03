CREATE TABLE usuario (
  `ID_Usuario` uuid NOT NULL,
  `Nombre` varchar(500) NOT NULL,
  `Email` varchar(500) NOT NULL,
  `Password` varbinary(5000) NOT NULL,
  Verificado int default 0 not null,
  CodigoVerificacion varchar(100) not null,
  PRIMARY KEY (`ID_Usuario`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci

