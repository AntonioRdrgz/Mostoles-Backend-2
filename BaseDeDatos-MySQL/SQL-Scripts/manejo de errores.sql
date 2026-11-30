/* 
https://dev.mysql.com/doc/refman/9.7/en/declare-handler.html

Sintaxis:

DECLARE handler_action HANDLER
    FOR condition_value [, condition_value] ...
    statement

handler_action: {
    CONTINUE
  | EXIT
  | UNDO
}

condition_value: {
    mysql_error_code
  | SQLSTATE [VALUE] sqlstate_value
  | condition_name
  | SQLWARNING
  | NOT FOUND
  | SQLEXCEPTION
}

	Ejemplo 1. Declare continue handler

	maneja el error (1022) o la condicion (SQLSTATE '23000') que se genera cuando se intenta insertar un
    registro en una tabla, que se generaria una clave (key) duplicada
 */
 -- Paso 1: Borramos test2 si existiese y la volvemos a crear. despues la ponemos por defecto en uso
 
 drop database if exists test2;
 create database test2;
 use test2;
 
 -- paso 2: crear la tabla 
 create table test2.t (s1 int, primary key (s1));
 
 -- Paso 3: 
 
 DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handlerdemo`()
BEGIN
	declare continue handler for sqlstate '23000' set @x = 1;
    
    set @x = 1;
    insert into test2.t values(1);
    set @x = 2;
    insert into test2.t values(1);
    set @x = 3;
    
END$$
DELIMITER ;

CALL `test2`.`handlerdemo`();
select @x;

/*
	Ejercicio 1
    
    Modificar el SP handerdemo para manejar una condicion llamada "Registro duplicado"
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `Ejercicio1`()
BEGIN

DECLARE REGISTRO_DUPLICADO CONDITION for sqlstate '23000';
DECLARE CONTINUE handler for REGISTRO_DUPLICADO SET @x = 1;    
    set @x = 1;
    insert into test2.t values(1);
    set @x = 2;
    insert into test2.t values(1);
    set @x = 3;
    
END$$
DELIMITER ;


CALL `test2`.`Ejercicio1`();
select @x;

/*
	Ejemplo 2. declare exit handler
    
    La misma base de datos y la misma tabla.
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handlerdemo_exit`()
BEGIN
	declare exit handler for sqlstate '23000' set @x = 1;
    
    set @x = 1;
    insert into test2.t values(1);
    set @x = 2;
    insert into test2.t values(1);
    set @x = 3;
    
END$$
DELIMITER ;

-- eliminar los registros de la tabla t, previamente

truncate table test2.t;

CALL `test2`.`handlerdemo_exit`();
select @x;

/* Ejercicio 2
	modificar el SP anterior, para salir y no hacer absolutamente nada, es decir, no ejecutar 
    ninguna sentencia de SQL
    
    Mostrar el valor de la variable de sesion @x
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handlerdemo_ejercicio2`()
BEGIN
	declare exit handler for sqlstate '23000' begin end;
    
    set @x = 1;
    insert into test2.t values(1);
    set @x = 2;
    insert into test2.t values(1);
    set @x = 3;
    
END$$
DELIMITER ;

call handlerdemo_ejercicio2();
select @x;

