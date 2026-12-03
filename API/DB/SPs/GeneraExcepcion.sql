drop procedure GeneraExcepcion;
CREATE PROCEDURE `GeneraExcepcion`(mensaje varchar(1000))
begin
	declare msg varchar(5000);
	set msg=CONCAT('{',mensaje,'}');
 		SIGNAL SQLSTATE '45000'  		
        SET MESSAGE_TEXT =msg;      
end