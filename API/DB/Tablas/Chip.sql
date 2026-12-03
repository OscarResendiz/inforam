create table Chip(
	ID_Chip uuid NOT NULL,
	ID_Usuario uuid NOT NULL,
	ID_Modelo uuid not null,
	NombreChip varchar(5000) not null,
	Datos varchar(65000) not null,
	Notas varchar(65000),
	Visibilidad int not null,
  	fechaCreacion datetime NOT NULL DEFAULT current_timestamp(),
  	FechaActualizacion datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID_Chip`),
  CONSTRAINT `usuarioChip_fk` FOREIGN KEY (`ID_Usuario`) REFERENCES `usuario` (`ID_Usuario`),
  CONSTRAINT `modelo_fk` FOREIGN KEY (`ID_Modelo`) REFERENCES `Modelo` (`ID_Modelo`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
