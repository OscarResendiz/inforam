drop procedure SP_GeneraSolicitudRecuperarPassword;
CREATE PROCEDURE `SP_GeneraSolicitudRecuperarPassword`(PEmail varchar(500))
begin
	declare VCodigo varchar(50);
	
	if not exists( select * from usuario where Email=PEmail) then
		call GeneraExcepcion('El email proporcionado no es valido');	
	end if;
	if exists( select 1 from solicitudrecuperarpassword where Email=PEmail and Activo=1 and FechaVencimiento>now()) then
		
		select Codigo from solicitudrecuperarpassword where Email=PEmail and Activo=1 and FechaVencimiento>now();		
	else
		
		set VCodigo=GeneraCodigoValidacion();
		
		insert into solicitudrecuperarpassword(ID_Solicitud,Email,FechaSolicitud,FechaVencimiento,Codigo,Activo)
		values (uuid(),PEmail,now(),date_add(now(), interval 24 hour),VCodigo,1);
		
		select VCodigo as Codigo;
	end if;
end