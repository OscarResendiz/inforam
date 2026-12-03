SET GLOBAL log_bin_trust_function_creators = 1;
drop function ValidaEmail;
CREATE  FUNCTION `ValidaEmail`(email TEXT) RETURNS int(11)
    DETERMINISTIC
BEGIN
    IF email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$' THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END