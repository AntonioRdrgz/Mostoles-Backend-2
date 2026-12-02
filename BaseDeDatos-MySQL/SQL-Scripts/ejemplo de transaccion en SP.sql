drop database if exists transacciones;
create database transacciones;
use transacciones;

drop table if exists t1;
create table t1 (id int not null primary key, nombre varchar(45) not null);

-- Crear SP ejemplo_de_transaccion

table t1;

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_de_transaccion`()
BEGIN
	
    insert into t1 values (1, 'Eliso'), (2, 'Elias'), (3, 'Julian'), (4,'Belen');    
    update t1 set nombre = "Ariel" where id = 3;
    update t1 set id = 1 where id = 2;
    
END$$
DELIMITER ;

CALL `transacciones`.`ejemplo_de_transaccion`();

-- en el marco de una transaccion

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_de_transaccion`(out result int)
BEGIN
	declare exit handler for sqlexception 
    set result = 0; -- todo OK
		begin
			set result =-1;-- si hay error
            rollback;
		end;
    
    
    start transaction;
    insert into t1 values (1, 'Eliso'), (2, 'Elias'), (3, 'Julian'), (4,'Belen');    
    update t1 set nombre = "Ariel" where id = 3;
    update t1 set id = 1 where id = 2;
    commit;
    
    
END$$
DELIMITER ;

set @result = 0;
CALL `transacciones`.`ejemplo_de_transaccion`(@result);
select @result, case
	when -1 then "No se ha podido ejecutar el SP"
	when 0 then "Todo OK"
end;

