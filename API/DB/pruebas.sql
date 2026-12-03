call SP_RegistroUsuario('Oscar','oscar_resendiz@hotmail.com','Resendiz123#');
call `SP_ValidaEmail`('oscar_resendiz@hotmail.com','15D8AD')
select * from usuario
call SP_Login('oscar_resendiz@hotmail.com','Resendiz123#')
call SP_GeneraSolicitudRecuperarPassword('oscar_resendiz@hotmail.com')
call `SP_CambiaPasswordSolicitud`('oscar_resendiz@hotmail.com','wvcBsi','Re95011011' )
call SP_Login('oscar_resendiz@hotmail.com','Re95011011')
