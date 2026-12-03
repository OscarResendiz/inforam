create table Modelo(
	ID_Modelo uuid not null,
	ID_Marca uuid not null,
	NombreModelo varchar(1000) not null,
  	fechaCreacion datetime NOT NULL DEFAULT current_timestamp(),
  	FechaActualizacion datetime NOT NULL DEFAULT current_timestamp(),
	primary key(ID_Modelo),
	CONSTRAINT `Marca_fk` FOREIGN KEY (`ID_Marca`) REFERENCES `Marca` (`ID_Marca`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
