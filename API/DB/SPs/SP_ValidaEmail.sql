drop procedure SP_ValidaEmail;
CREATE PROCEDURE `SP_ValidaEmail`(PEmail varchar(500),PCodigoValidacion varchar(10))
begin
	if not exists( select 1 from usuario where Email=PEmail) then
		call GeneraExcepcion('Email icorrecto. verifique');	
	end if;
	
	if not exists( select 1 from usuario where Email=PEmail and CodigoValidacion=PCodigoValidacion and verificado=0) then
		call GeneraExcepcion('Código de validación icorrecto. verifique');	
	end if;
	
	update 
		usuario 
	set 
		verificado=1,
		CodigoSesion=GeneraCodigoSesion(),
		FechaActualizacion=now()
	where 
		Email=PEmail;
end