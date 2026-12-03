create procedure Sp_Insert_Chip(VID_Usuario uuid,VNombreChip varchar(5000),VDatos mediumtext,VNotas mediumtext,VVisibilidad int,VNombreMarca varchar(1000),VNombreModelo varchar(1000))
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Insert_Chip                                              *
	* Fecha de creacion: 03/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	-- Declaración de variables que se requieren 
	declare VID_Chip uuid;
	declare VfechaCreacion datetime;
	declare VFechaActualizacion datetime;
	declare VID_Marca uuid;
	declare VID_Modelo uuid;
	-- Validando que no sean vacios
	if(ltrim(VNombreChip)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'falta el nombre del chip';
	end if;
	if(ltrim(VNombreModelo)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'falta el modelo';
	end if;
	if(ltrim(VNombreMarca)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Falta la  marca';
	end if;
	if(ltrim(VDatos)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Faltan los datos del chip';
	end if;
	-- Validando llaves foráneas
	if not exists( select * from usuario where ID_Usuario=VID_Usuario ) then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'no se reconoce el usuario';
	end if;

	if not exists( select 1 from Marca where NombreMarca=VNombreMarca) then
		set VID_Marca=uuid();
		insert into Marca(ID_Marca,NombreMarca,fechaCreacion,FechaActualizacion)
		values(VID_Marca,VNombreMarca,now(),now);
	else
		select ID_Marca into VID_Marca from Marca where NombreMarca=VNombreMarca;
	end if;
	if not exists( select 1 from Modelo where ID_Marca=VID_Marca and NombreModelo=VNombreModelo) then
		set VID_Modelo=uuid();
		insert into Modelo(ID_Modelo,ID_Marca,NombreModelo,fechaCreacion,FechaActualizacion)
		values(VID_Modelo,VID_Marca,VNombreModelo,now(),now());
	else
		select ID_Modelo into VID_Modelo from Modelo where ID_Marca=VID_Marca and NombreModelo=VNombreModelo;
	end if;
	set VID_Chip= uuid();
	set VfechaCreacion= now();
	set VFechaActualizacion= now();
	-- agregando el registro
	insert into Chip(ID_Usuario,NombreChip,Datos,Notas,Visibilidad,ID_Chip,fechaCreacion,FechaActualizacion,ID_Modelo)
	 values(VID_Usuario,VNombreChip,VDatos,VNotas,VVisibilidad,VID_Chip,VfechaCreacion,VFechaActualizacion,VID_Modelo);
	 
	 select 
		 c.ID_Chip
		,c.ID_Usuario
		,c.ID_Modelo
		,mo.NombreModelo
		,ma.NombreMarca
		,c.NombreChip
		,c.Datos
		,c.Notas
		,c.Visibilidad
		,c.fechaCreacion
		,c.FechaActualizacion
	from
		Chip c
		join Modelo mo on mo.ID_Modelo=c.ID_Modelo
		join Marca ma on ma.ID_Marca=mo.ID_Marca
	where
		ID_Chip=VID_Chip;
end
