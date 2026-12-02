/*
	Vamos a utilizar el SP "actualizar_columna_edad"

*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `actualizar_columna_edad_en_el_marco_de_una_transaccion`()
BEGIN
-- primero declaramos las variables, luego los cursores y luego los handler
	declare done boolean default false;
    declare idAlumno int unsigned;
    declare fechaNacimiento date;
	declare cursor1 cursor for select id, fecha_nacimiento from alumnos; -- usamos los campos a utilizar en el update
    declare continue handler for not found set done = true; -- el handler continua hasta que no encuentra nada, entonces cambia el done a true
	declare exit handler for sqlexception, sqlwarning rollback;
    
    open cursor1;
    
    bucle: loop
		fetch cursor1 into idAlumno, fechaNacimiento;
        if done then
			leave bucle;
        end if;
        
		start transaction;
        update alumnos set edad = calcular_edad(fechaNacimiento) where id = idAlumno;
        commit;
        
    end loop bucle;
    
    close cursor1;
END$$
DELIMITER ;

table alumnos;
CALL `cursores`.`actualizar_columna_edad_en_el_marco_de_una_transaccion`();


