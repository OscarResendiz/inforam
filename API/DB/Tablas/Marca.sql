create table Marca(
	ID_Marca uuid not null,
	NombreMarca varchar(1000) not null,
  	fechaCreacion datetime NOT NULL DEFAULT current_timestamp(),
  	FechaActualizacion datetime NOT NULL DEFAULT current_timestamp(),
	primary key(ID_Marca),
	UNIQUE KEY `NombreMarca` (`NombreMarca`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
