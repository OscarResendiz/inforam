create table Mascara(
	ID_Mascara uuid NOT NULL,
	ID_Usuario uuid NOT NULL,
	NombreMascara varchar(5000) not null,
	Mascara varchar(65000) not null,
	Datos int not null,
	Visibilidad int not null,
  	fechaCreacion datetime NOT NULL DEFAULT current_timestamp(),
  	FechaActualizacion datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID_Mascara`),
  CONSTRAINT `usuario_fk` FOREIGN KEY (`ID_Usuario`) REFERENCES `usuario` (`ID_Usuario`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
