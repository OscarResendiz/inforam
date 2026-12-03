create procedure Sp_Delete_Mascara(VID_Mascara uuid,VID_Usuario uuid)
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Delete_Mascara                                           *
	* Fecha de creacion: 02/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	-- validando que el registro a eliminar exista
	if not exists( select * from Mascara where  ID_Mascara=VID_Mascara and ID_Usuario=VID_Usuario) then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se enctro el registro a Eliminar';
	end if;
	-- eliminando el registro
	delete from 
		Mascara
	 where 
		ID_Mascara=VID_Mascara;
end
