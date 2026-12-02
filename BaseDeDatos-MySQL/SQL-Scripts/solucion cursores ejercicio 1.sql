/*
- Escribe las sentencias SQL necesarias para crear una base de datos llamada cursores,
- una tabla llamada alumnos y 4 sentencias de inserción para inicializar la tabla.
- La tabla alumnos está formada por las siguientes columnas:

● id (entero sin signo y clave primaria)
● nombre (cadena de caracteres)
● apellido1 (cadena de caracteres)
● apellido2 (cadena de caracteres
● fecha_nacimiento (fecha)

Una vez creada la tabla se decide añadir una nueva columna a la tabla llamada edad que
será un valor calculado a partir de la columna fecha_nacimiento. Escriba la sentencia SQL
necesaria para modificar la tabla y añadir la nueva columna.

Escriba una función llamada calcular_edad que reciba una fecha y devuelva el número de
años que han transcurrido desde la fecha que se recibe como parámetro hasta fecha actual:

Función: calcular_edad
Entrada: Fecha
Salida: Número de años (entero)

Ahora escriba un procedimiento que permita calcular la edad de todos los alumnmos que ya
existen en la tabla. Para esto será necesario crear un procedimiento llamado
actualizar_columna_edad que calcule la edad de cada alumno y actualice la tabla. Este
procedimiento hará uso de la función calcular_edad que hemos creado en el paso anterior.

*/
-- paso 1, creamos la base de datos llamada cursores

drop database if exists cursores;
create database cursores;
use cursores;

-- creamos la tabla alumnos, y le añadimos 4 sentencias a cada columna

create table `cursores`.`alumnos` ( id int unsigned not null auto_increment, nombre varchar(20) not null, apellido1 varchar(20) not null, apellido2 varchar(20), fecha_nacimiento date not null, primary key(`id`));

insert into `cursores`.`alumnos` (`nombre`,`apellido1`,`apellido2`,`fecha_nacimiento`) 
	values 	('Aroa', 'Anatoli', 'Sanchez','1995-08-23'),
			('Belen', 'Bravo', 'Lopez','1994-11-14'),
            ('Carlos', 'Casas', 'Perez','1982-08-11'),
            ('David', 'Davinci', 'Roman','1980-07-28');
            
-- paso 3, añadir una nueva columna a la tabla llamada edad que será un valor calculado a partir de la columna fecha_nacimiento.

alter table `cursores`.`alumnos` add column `edad` int null after `fecha_nacimiento`;

-- paso 4 Escriba una función llamada calcular_edad que reciba una fecha y devuelva el número de años que han transcurrido desde la fecha que se recibe como parámetro hasta fecha actual

DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `calcular_edad`(fecha date) 
RETURNS int
    DETERMINISTIC
BEGIN
	RETURN timestampdiff(year, fecha, curdate());
END$$
DELIMITER ;

-- comprobamos la funcion

set @fecha_de_nacimiento = '1980-07-28';
select `cursores`.`calcular_edad`(@fecha_de_nacimiento);

-- paso 5 crear un procedimiento que permita calcular la edad de todos los alumnmos que ya existen en la tabla. SP actualizar_columna_edad

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `actualizar_columna_edad`()
BEGIN
-- primero declaramos las variables, luego los cursores y luego los handler
	declare done boolean default false;
    declare idAlumno int unsigned;
    declare fechaNacimiento date;
	declare cursor1 cursor for select id, fecha_nacimiento from alumnos; -- usamos los campos a utilizar en el update
    declare continue handler for not found set done = true; -- el handler continua hasta que no encuentra nada, entonces cambia el done a true
	
    open cursor1;
    
    bucle: loop
		fetch cursor1 into idAlumno, fechaNacimiento;
        if done then
			leave bucle;
        end if;
        
        update alumnos set edad = calcular_edad(fechaNacimiento) where id = idAlumno;
        
    end loop bucle;
    
    close cursor1;
END$$
DELIMITER ;

-- comprobamos el cursor

CALL `cursores`.`actualizar_columna_edad`();

table alumnos;








