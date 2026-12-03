/*
	Escribe un procedimiento llamado crear_lista_emails_alumnos que devuelva la lista de emails de la tabla alumnos separados por un punto y coma.
	Ejemplo: juan@iescelia.org;maria@iescelia.org;pepe@iescelia.org;lucia@iescelia.org
*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `crear_lista_emails_alumnos`()
BEGIN
    select group_concat(email separator ';') `Lista de emails`
    from alumnos;
END$$
DELIMITER ;

CALL `cursores`.`crear_lista_emails_alumnos`();
