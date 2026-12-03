drop procedure SP_Login;
CREATE  PROCEDURE `SP_Login`(PEmail varchar(500),PPassword varchar(500))
begin
	declare VCodigoSesion varchar(50);
	
	if not exists(select 1 from usuario where Email=PEmail and AES_DECRYPT(Password,'95011011')=PPassword) then
		call GeneraExcepcion('Usuario o contraseña no validos');	
	end if;
	
	 if not exists( select 1 from usuario where Email=PEmail ) then
		call GeneraExcepcion('Usuario inactivo');	
	 end if;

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