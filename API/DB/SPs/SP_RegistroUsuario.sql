drop procedure SP_RegistroUsuario;
CREATE PROCEDURE `SP_RegistroUsuario`(PNombre varchar(500),PEmail varchar(500),PPassword varchar(500))
begin
	declare vID_Usuario UUID;
	declare VCodigoValidacion varchar(10);
	
	if( trim(ifnull(PNombre,''))='') then
		call GeneraExcepcion('Se requiere el Nombre');
	end if;
	if( trim(ifnull(PEmail,''))='') then
		call GeneraExcepcion('Se requiere el Correo');
	end if;
	if( trim(ifnull(PPassword,''))='') then
		call GeneraExcepcion('Se requiere el Password');
	end if;
	
	if( ValidaEmail(PEmail)=0) then
		call GeneraExcepcion('El email no es valido');
	end if;
	
	if exists( select 1 from usuario where Email=PEmail) then
		call GeneraExcepcion('El email ya existe');
	end if;

	set vID_Usuario=uuid(); 

	insert into usuario(
		ID_Usuario
		,Nombre
		,Email
		,Password
		,Verificado
		,CodigoVerificacion
		
		
	)
	values(
		vID_Usuario
		,PNombre
		,PEmail
		,AES_ENCRYPT(PPassword,'95011011')
		,0
		,UPPER(SUBSTRING(MD5(CONCAT(RAND(), UUID())), 1, 6))
	);
	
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
		ID_Usuario=vID_Usuario;
end