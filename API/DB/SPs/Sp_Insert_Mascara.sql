drop procedure Sp_Insert_Mascara;
create procedure Sp_Insert_Mascara(VID_Usuario uuid,VNombreMascara varchar(5000),VMascara mediumtext,VVisibilidad int)
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Insert_Mascara                                           *
	* Fecha de creacion: 02/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	-- Declaración de variables que se requieren 
	declare VID_Mascara uuid;
	declare VfechaCreacion datetime;
	declare VFechaActualizacion datetime;
	-- Validando que no sean vacios
	if(ltrim(VNombreMascara)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'se requiere el nombre de la mascara';
	end if;
	if(ltrim(VMascara)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'se requiere la mascara';
	end if;
	if not exists (select 1 from usuario where ID_Usuario=VID_Usuario) then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se reconoce el usuario';
	end if;
	set VID_Mascara= uuid();
	set VfechaCreacion= now();
	set VFechaActualizacion= now();
	-- agregando el registro
	insert into Mascara(ID_Usuario,NombreMascara,Mascara,Visibilidad,ID_Mascara,fechaCreacion,FechaActualizacion)
	 values(VID_Usuario,VNombreMascara,VMascara,VVisibilidad,VID_Mascara,VfechaCreacion,VFechaActualizacion);
end
