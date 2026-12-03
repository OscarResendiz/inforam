CREATE PROCEDURE Sp_Select_Mascaras_Mias(VID_Usuario uuid) 
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Select_Mascaras_Mias                                     *
	* Fecha de creacion: 02/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	select
		ID_Mascara
		,ID_Usuario
		,NombreMascara
		,Mascara
		,Visibilidad
		,fechaCreacion
		,FechaActualizacion
	from 
		Mascara
	where 
		ID_Usuario=VID_Usuario
	order by
		FechaActualizacion desc
		,NombreMascara;
end
