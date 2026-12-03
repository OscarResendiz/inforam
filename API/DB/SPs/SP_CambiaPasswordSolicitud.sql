drop procedure SP_CambiaPasswordSolicitud;
CREATE  PROCEDURE `SP_CambiaPasswordSolicitud`(PEmail varchar(500),PCodigoVerificacion varchar(50),PPassword varchar(500) )
begin
	if not exists( select 1 from solicitudrecuperarpassword where Email=PEmail and CodigoVerificacion=PCodigoVerificacion) then
		call GeneraExcepcion('La solicitud no es valida');	
	end if;
	
	if not exists(select 1 from solicitudrecuperarpassword where Email=PEmail and CodigoVerificacion=PCodigoVerificacion and Activo= 1) then
		call GeneraExcepcion('El código ya no es valido, solicite otro');	
	end if;
	
	if exists( select 1 from solicitudrecuperarpassword where Email=PEmail and CodigoVerificacion=PCodigoVerificacion and FechaVencimiento< now()) then
		update solicitudrecuperarpassword set Activo=0 where Email=PEmail and CodigoVerificacion=PCodigoVerificacion;
		call GeneraExcepcion('La solicitud ya vencio, solicite otra');	
	end if;
	
	if(trim(PPassword)='') then
		call GeneraExcepcion('Se requiere el nuevo password');	
	end if;
	
	update usuario set Password=AES_ENCRYPT(PPassword,'95011011')  where Email=PEmail;
	
	update solicitudrecuperarpassword set Activo=0 where Email=PEmail and CodigoVerificacion=PCodigoVerificacion and Activo=1;
	
	select 		
		ID_Usuario
		,Nombre
		,Email
		,Password
		,Verificado
		,CodigoVerificacion
 	from 
 		usuario 
 	where 
 		Email=PEmail;	
end