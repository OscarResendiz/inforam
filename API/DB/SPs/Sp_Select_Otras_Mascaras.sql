CREATE PROCEDURE Sp_Select_Otras_Mascaras(VID_Usuario uuid,VNombreMascara varchar(5000)) 
begin
	/*************************************************************************************
	*                                                                                    *
	* Procedimiento alcenado Sp_Select_Otras_Mascaras                                    *
	* Fecha de creacion: 02/12/2026                                                      *
	* Creado por: Oscar Resendiz                                                         *
	* Proposito:                                                                         *
	*                                                                                    *
	**************************************************************************************/
	select
		ID_Mascara
		,m.ID_Usuario
		,u.Nombre as Propietario
		,NombreMascara
		,Mascara
		,Visibilidad
		,fechaCreacion
		,FechaActualizacion
	from 
		Mascara m
		join usuario u on u.ID_Usuario=m.ID_Usuario
	where 
		m.ID_Usuario!=VID_Usuario
		 and NombreMascara like '%'+VNombreMascara+'%'
		 and Visibilidad=1;
end
