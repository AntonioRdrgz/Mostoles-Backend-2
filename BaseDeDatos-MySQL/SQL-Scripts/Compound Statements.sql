/*
	Las sentencias compuestas (compound Statements se encuentran en: 
    https://dev.mysql.com/doc/refman/9.7/en/sql-compound-statements.html
    
    a compound statement is a block that can contain other blocks;
    declarations for variables, condition handlers, and cursors;
    and flow control constructs such as loops and conditional tests.
*/
/* Estructuras de Control (Flow Control Constructs)
	
    Sentencias para el control del flujo de ejecucion de un Script (conjunto de sentencias de SQL 
    que tienen relacion entre ellas)
    
    1- Sentencias Condicionales, que como su nombre indica evaluan una condicion (expresion)
    que tiene como resultado un valor buleano(boolean) Verdadero o falso para que la ejecucion del script
    continue por una via u otra
    
		- IF- THEN- ELSE
        
        La sintaxis:
        
         IF search_condition THEN statement_list
			[ELSEIF search_condition THEN statement_list] ...
			[ELSE statement_list]
		END IF
        
        a modo de ejemplo vamos a crear la funcion SimpleCompare, que esta en la documentacion oficial:
        https://dev.mysql.com/doc/refman/9.7/en/if.html
        
        Como la funcion no utiliza sentencias de SQL, mejor crear una base de datos aparte:
*/
        
	DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `SimpleCompare`(n int,m int) RETURNS varchar(20) CHARSET utf8mb4
    NO SQL
BEGIN
	declare s varchar(20);
    
    if n > m 
		then set s = '>';
	elseif n = m 
		then set s = '=';
    else 
		set s = '<';
	end if;
    
    set s = concat(n, ' ', s, ' ', m);
	RETURN s;
END$$
DELIMITER ;

-- llamada de la funcion
select `test`.`SimpleCompare`(10, 5);
select `test`.`SimpleCompare`(10, 10);
select `test`.`SimpleCompare`(5, 10);

/* 	Sentencia condicional CASE, alternativa a la sentencia IF-THEN-ELSE recomendable cuando hay que evaluar varias condiciones:

	https://dev.mysql.com/doc/refman/9.7/en/case.html

	a modo de ejemplo: definir el SP que muestra un mensaje en relacion con el dia de la semana que se recibe como parametro

	¿ por que no creamos una funcion?

	en este caso podriamos haber creado una funcion porque solo se devuelve un resultado, si fueramos a devolver más que un
    resultado, entonces si que un SP habria sido lo mejor

*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `case_example`(in dayOfWeek varchar(50), out message varchar (100) )
BEGIN
	declare dia varchar(50) default " ";
	
    set dia = dayofweek;
    
    case dia
		when "Lunes" then set message = "hoy es lunes";
        when "Martes" then set message = "hoy es martes";
        when "Miercoles" then set message = "hoy es miercoles";
        when "Jueves" then set message = "hoy es Juernes, los nuevos viernes";
        when "Viernes" then set message = "hoy es viernes y el cuerpo lo sabe";
	else set message = " Es fin de semana, si?";
    end case;
END$$
DELIMITER ;

set @dia = "Viernes";
CALL `test`.`case_example`(@dia,@result);
select @result;

/* Ejercicio 1 del viernes 27 noviembre.

Crear una funcion que reciba como parametro una fecha y le extraiga el dia de la semana y muestre
un mensaje en dependencia del dia de la semana en cuestion, es decir, muy similar al del ejemplo anterior
sp case_example*/

-- Solucion Eliso 

DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `mensaje_dia`(fecha DATE) RETURNS varchar(100) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    DECLARE mensaje VARCHAR(100);

		CASE DAYOFWEEK(fecha)
			WHEN 1 THEN SET mensaje = 'Domingo: dia de descanso';
			WHEN 2 THEN SET mensaje = 'Lunes: comienza la semana';
			WHEN 3 THEN SET mensaje = 'Martes: a seguir trabajando';
			WHEN 4 THEN SET mensaje = 'Miercoles: mitad de semana';
			WHEN 5 THEN SET mensaje = 'Jueves: ya casi es viernes';
			WHEN 6 THEN SET mensaje = 'Viernes: llega el fin de semana';
			WHEN 7 THEN SET mensaje = 'Sabado: dia libre';
			ELSE SET mensaje = 'Fecha no valida';
		END CASE;

    RETURN mensaje;
END$$
DELIMITER ;

-- Solucion de Eduardo

DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `ejercicio1`(fecha VARCHAR(20)) RETURNS varchar(100) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    DECLARE dia VARCHAR(50) DEFAULT " ";
    DECLARE idioma_actual VARCHAR(20);
    DECLARE diaSemana VARCHAR(100);
	
    SET dia = DAYNAME(fecha);
    SET idioma_actual = (SELECT @@lc_time_names);
    SET @@lc_time_names = 'es_ES';    

		CASE dia
			WHEN "Lunes" THEN SET diaSemana = "Hoy es Lunes";
			WHEN "Martes" THEN SET diaSemana = "Hoy es Martes";
			WHEN "Miercoles" THEN SET diaSemana = "Hoy es Miercoles";
			WHEN "Jueves" THEN SET diaSemana = "Hoy es Jueves";
			WHEN "Viernes" THEN SET diaSemana = "Hoy es Viernes";
			when "Sabado" then set diaSemana = "Hoy es Sabado";
			when "Domingo" then set diaSemana = "Hoy es Domingo";
		END CASE;

		SET @@lc_time_names = idioma_actual;

    RETURN diaSemana;
END$$
DELIMITER ;

-- Solucion de Vivian
DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `Mensaje del Dia`(fecha DATE) RETURNS varchar(100) CHARSET utf8mb4
DETERMINISTIC
BEGIN
declare message varchar(100);

case dayofweek(fecha)
when "1" then set message = "Hoy es Domigo";
when "2" then set message = "Hoy es Lunes";
when "3" then set message = "Hoy es Martes";
when "4" then set message = "Hoy es Miercoles";
when "5" then set message = "Hoy es Jueves";
when "6" then set message = "Hoy es Viernes";
when "7" then set message = "Hoy es Sabado";
end case;
RETURN message;
END$$
DELIMITER ;


-- Ejercicio 1 
DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `ejercicio1`(fecha VARCHAR(20)) RETURNS varchar(100) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    DECLARE dia VARCHAR(50) DEFAULT " ";
    DECLARE idioma_actual VARCHAR(20);
    DECLARE diaSemana VARCHAR(100);
	
    SET dia = DAYNAME(fecha);
    -- cambiamos el idioma actual por el idioma español
    SET idioma_actual = (SELECT @@lc_time_names);
    SET @@lc_time_names = 'es_ES';    

		CASE dia
			WHEN "1" THEN SET diaSemana = "Hoy es Lunes";
			WHEN "2" THEN SET diaSemana = "Hoy es Martes";
			WHEN "3" THEN SET diaSemana = "Hoy es Miercoles";
			WHEN "4" THEN SET diaSemana = "Hoy es Jueves";
			WHEN "5" THEN SET diaSemana = "Hoy es Viernes";
			when "6" then set diaSemana = "Hoy es Sabado";
			when "7" then set diaSemana = "Hoy es Domingo";
		END CASE;
	-- volvemos a poner el idioma que tenia
		SET @@lc_time_names = idioma_actual;

    RETURN diaSemana;
END$$
DELIMITER ;

-- llamamos al dia, y le ponemos una frase
select `test`.`ejercicio1`(CURDATE());
select `test`.`ejercicio1`("1");
select `test`.`ejercicio1`("2");



/* Sentencias/ instrucciones repetitivas o bucles. EStas sentencias, como su nombre indica, posibilitan
ejecutar un grupo de sentencias mientras se cumpla, o hasta que se cumpla una condicion determinada, o se deje de cumplir

1- LOOP
2- REPEAT
3- WHILE 

	LOOP
    
sintaxis: 

[begin_label:] LOOP
    statement_list
END LOOP [end_label]

a modo de ejemplo:

Crear un SP que incremente el valor de un parametro de entrada hasta que se alcance el valor de 10 */

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `doiterate`(p1 int)
BEGIN
	label1: loop
		set p1 = p1 + 1;
			if p1 < 10 then
				iterate label1;
			end if;
		leave label1;
    end loop label1;
    set @xxx = p1;
END$$
DELIMITER ;


set @p11 = 2;
CALL `test`.`doiterate`(@p11);
select @xxx;

/* Otro ejemplo del loop

crear un SP que incremente el valor de un contador hasta que se alcance un valor tope que tambien se recibe como parametro, la suma acumulada sera un parametro de salida del SP 
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_loop`(in tope int, out suma int)
BEGIN
	declare contador int default 0; -- declaramos el valor de 0 a contador
    
    set contador = 1; -- el contador empieza en 1
    set suma = 0;
    
    bucle: loop
		if contador > tope then
			leave bucle;
		end if;
        set suma = suma + contador; -- concepto de acumulador
        set contador = contador + 1;
    end loop bucle;
END$$
DELIMITER ;

set @tope = 10;
CALL `test`.`ejemplo_bucle_loop`(@tope, @suma);
select @suma;


/* Sentencia de bucle REPEAT

Sintaxis: 

[begin_label:] REPEAT
    statement_list
UNTIL search_condition
END REPEAT [end_label]

a modo de ejemplo, el mismo SP anterior pero con REPEAT en lugar de LOOP */

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_repeat`(in tope int, out suma int)
BEGIN
	declare contador int default 0;
    
    set contador = 1; 
    set suma = 0;
    
    repeat 
        set suma = suma + contador;
        set contador = contador + 1;
	until contador > tope
    end repeat;
END$$
DELIMITER ;

set @tope = 10;
CALL `test`.`ejemplo_bucle_repeat`(@tope,@suma);
select @suma;

/* Sentencia WHILE

Sintaxis:
	[begin_label:] WHILE search_condition DO
    statement_list
END WHILE [end_label]
A modo de ejemplo el mismo procedimiento almacenado SP
*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_while`(in tope int, out suma int)
BEGIN
	declare contador int;
    set contador = 1;
    set suma = 0;
	
    while contador <= tope do 
		set suma = suma + contador;
        set contador = contador + 1;
    end while;
END$$
DELIMITER ;

CALL `test`.`ejemplo_bucle_while`(@tope, @suma);
select @suma;

