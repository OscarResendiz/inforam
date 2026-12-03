create procedure Sp_Update_Mascara(VID_Mascara uuid,VID_Usuario uuid,VNombreMascara varchar(5000),VMascara mediumtext,VVisibilidad int)
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Update_Mascara                                           *
	* Fecha de creacion: 02/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	-- Declaración de variables que se requieren 
	declare VFechaActualizacion datetime;
	-- Validando que no sean vacios
	if(ltrim(VNombreMascara)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'se requiere el nombre de la mascara';
	end if;
	if(ltrim(VMascara)='') then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'se requiere la mascara';
	end if;
	set VFechaActualizacion= now();
	-- validando que el registro a actualizar exista
	if not exists( select 1 from Mascara where  ID_Mascara=VID_Mascara and ID_Usuario=VID_Usuario) then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se enctro el registro a actualizar';
	end if;
	-- Actualizando el registro
	update 
		Mascara
	set 		
		NombreMascara=VNombreMascara
		,Mascara=VMascara
		,Visibilidad=VVisibilidad
		,FechaActualizacion=VFechaActualizacion
	 where 
		ID_Mascara=VID_Mascara
		and ID_Usuario=VID_Usuario;
end
