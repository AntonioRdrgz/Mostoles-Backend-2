/*
	Los cursores no permiten almacenar un conjunbto de registros de una o varias tablas relacionadas
    en una estructura que podemos ir recorriendo de forma secuencial, es decir, registro a registro 
    ir realizando operaciones diferentes en dependencia del cumplimiento de determinadas condiciones.
   
   Propiedades de los cursores:
   
   - Asensitive: El servidor puede o no realizar una copia de la tabla resultante.
   - Read only: son de solo lectura y no permiten actualizar los registros.
   - Nonscrollable: Solamente pueden ser recorridos en una direccion, y no podemos saltarnos filas.
		por lo general son FORWARD ONLY
        
	OPERACIONES CON LOS CURSORES:
    
	1- Declarar el cursor DECLARE. El primer paso que tenemos que hacer para trabajar con un cursor
    es declararlo. La sintaxis para declarar un cursor es la siguiente:
        
    DECLARE cursor_name CURSOR FOR select_statement;
        
    2- Una vez declarado hay que abrirlo (OPEN)
    
	OPEN cursor_name;
    
    3- Una vez que el cursor esta abierto, podemos ir obteniendo cada una de las filas con FETCH:
    
    FETCH [[NEXT] FROM] cursor_name INTO var_name [, var_name] ... 
    
    Cuando se esta recorriendo un cursor y no quedan mas registros (filas) por recorrer,
    se lasnza el error NOT FOUND, que se corresponde con el valor SQLSTATE '02000'. 
    Por lo cual cuando estemos trabajando con cursores es necesario declarar un handler para manerar
    este error. La sintaxis seria la siguiente:
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND ... ;
    
    4- Cuando hemos terminado de trabajar con el cursor tenemos que cerrarlo con CLOSE.
	
    Nuestro primer cursor.
    
    General va a ir leyendo registros de dos tablas y va a ir insertando en una
	tercera tabla en dependencia del cumplimiento de determinadas condiciones.
    
    El SP que contiene el cursor le vamos a llamar cursosdemo1
*/

-- Paso 1
drop database if exists test_cursores;
create database test_cursores;
use test_cursores;

-- paso 2
create table t1 ( id int unsigned primary key, data varchar(16));
create table t2 ( i int unsigned);
create table t3 ( data varchar (16), i int unsigned);

insert into t1 values (1, 'A'),(2,'B');
insert into t2 values (10),(20);

-- comprobar que se han creado los registros
table t1;
table t2;

-- paso 3

