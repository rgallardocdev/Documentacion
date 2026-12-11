
# CONSULTAS DE ACCIÓN
##############################################################################################################################################################################################
#Dar de alta con fecha actual al empleado José Escriche Barrera como programador perteneciente al departamento de producción. Tendrá un salario base de 70000 pts/mes y no cobrará comisión.
#
select * from emp e; 
select * from dept; 

INSERT INTO hospital.emp
(EMP_NO, APELLIDO, OFICIO, DIR, FECHA_ALT, SALARIO, COMISION, DEPT_NO)
VALUES(8000, 'José Escriche Barrera', 'programador', 7919, NOW(), 70000, 0, (select d.DEPT_NO  from dept d where d.DNOMBRE = 'PRODUCCION MYSQL'));

##############################################################################################################################################################################################
#Se quiere dar de alta un departamento de informática situado en Fuenlabrada (Madrid).
#
select * from dept;
insert into dept  VALUES(50,'INFORMATICA MYSQL','FUENLABRADA');

##############################################################################################################################################################################################
#El departamento de ventas, por motivos peseteros, se traslada a Teruel, realizar dicha modificación.
#
select * from dept;
select * from dept d where d.DEPT_NO = 30;

update dept d set d.LOC = 'TERUEL'
where d.DEPT_NO = 30;

##############################################################################################################################################################################################
#En el departamento anterior (ventas), se dan de alta dos empleados: Julián Romeral y Luis Alonso. Su salario base es el menor que cobre un empleado, y cobrarán una comisión del 15% de dicho salario.
#
select * from dept; 

select MIN(e.SALARIO ) from emp e; 
select MIN(e.SALARIO) * 0.15  from emp e;

select * from emp e order by 1 desc;
select MAX(e.EMP_NO ) from emp e; 

INSERT INTO hospital.emp
(EMP_NO, APELLIDO, OFICIO, DIR, FECHA_ALT, SALARIO, COMISION, DEPT_NO)
VALUES((select MAX(e.EMP_NO) + 1 from emp e), 'Julián Romeral', 'programador', 7919, NOW(), (select MIN(e.SALARIO ) from emp e), (select MIN(e.SALARIO) * 0.15  from emp e), (select d.DEPT_NO  from dept d where d.DNOMBRE = 'VENTAS MYSQL'));

INSERT INTO hospital.emp
(EMP_NO, APELLIDO, OFICIO, DIR, FECHA_ALT, SALARIO, COMISION, DEPT_NO)
VALUES((select MAX(e.EMP_NO) + 1 from emp e), 'Luis Alonso', 'programador', 7919, NOW(), (select MIN(e.SALARIO ) from emp e), (select MIN(e.SALARIO) * 0.15  from emp e), (select d.DEPT_NO  from dept d where d.DNOMBRE = 'VENTAS MYSQL'));

##############################################################################################################################################################################################
#Modificar la comisión de los empleados de la empresa, de forma que todos tengan un incremento del 10% del salario.
#
select e.COMISION , e.salario, e.comision + (e.SALARIO * 0.10)  from emp e; 
update emp e set e.COMISION = e.comision + (e.SALARIO * 0.10) 

##############################################################################################################################################################################################
#Incrementar un 5% el salario de los interinos de la plantilla que trabajen en el turno de noche.
#
select * from plantilla p;
select * from plantilla p where p.FUNCION = 'INTERINO' and P.T = 'N';
update plantilla p set p.SALARIO = p.SALARIO + (p.SALARIO * 0.05) where p.FUNCION = 'INTERINO' and P.T = 'N';

##############################################################################################################################################################################################
#Incrementar en 5000 Pts. el salario de los empleados del departamento de ventas y del presidente, tomando en cuenta los que se dieron de alta antes que el presidente de la empresa.
#
select * from emp e;
select * from emp e	
	where e.OFICIO = 'PRESIDENTE' 
	   or (e.FECHA_ALT < (select e2.FECHA_ALT from emp e2 where e2.OFICIO = 'PRESIDENTE') and
		   e.DEPT_NO = (select d.DEPT_NO from dept d where d.DNOMBRE = 'VENTAS MYSQL'));
		   
#update emp e set e.SALARIO = e.SALARIO + 5000
#	where e.OFICIO = 'PRESIDENTE' 
#	   or (e.FECHA_ALT < (select e2.FECHA_ALT from emp e2 where e2.OFICIO = 'PRESIDENTE') and
#		   e.DEPT_NO = (select d.DEPT_NO from dept d where d.DNOMBRE = 'VENTAS MYSQL'));

# tengo que utilizar esta subselect temporal porque da el siguiente error:
#Error SQL [1093] [HY000]: You can't specify target table 'e' for update in FROM clause
UPDATE emp e 
SET e.SALARIO = e.SALARIO + 5000
WHERE e.OFICIO = 'PRESIDENTE' 
   OR (
       e.FECHA_ALT < (
           SELECT fecha_presi FROM (
               SELECT e2.FECHA_ALT AS fecha_presi 
               FROM emp e2 
               WHERE e2.OFICIO = 'PRESIDENTE'
           ) AS tmp
       ) 
       AND e.DEPT_NO = (
           SELECT d.DEPT_NO 
           FROM dept d 
           WHERE d.DNOMBRE = 'VENTAS MYSQL'
       )
   );

##############################################################################################################################################################################################
#El empleado Sanchez ha pasado por la derecha a un compañero. Debe cobrar de comisión 12.000 ptas más que el empleado Arroyo y su sueldo se ha incrementado un 10% respecto a su compañero.
#
select * from emp e; 
select * from emp e where e.APELLIDO = 'sancha MYSQL';

#update emp e set
#	e.COMISION = (select e2.COMISION from emp e2 where e2.APELLIDO = 'arroyo MYSQL' ) + 12000,
#	e.SALARIO = e.SALARIO + (e.SALARIO * 0.10)
#where e.APELLIDO = 'sancha MYSQL';

# tengo que utilizar esta subselect temporal porque da el siguiente error:
#Error SQL [1093] [HY000]: You can't specify target table 'e' for update in FROM clause
UPDATE emp e 
SET
    e.COMISION = (
        SELECT comision_arroyo FROM (
            SELECT e2.COMISION AS comision_arroyo 
            FROM emp e2 
            WHERE e2.APELLIDO = 'arroyo MYSQL'
        ) AS tmp
    ) + 12000,
    e.SALARIO = e.SALARIO + (e.SALARIO * 0.10)
WHERE e.APELLIDO = 'sancha MYSQL';

##############################################################################################################################################################################################
#Se tienen que desplazar cien camas del Hospital SAN CARLOS para un Hospital de Venezuela. Actualizar el número de camas del Hospital SAN CARLOS.
#
select * from hospital h;
select *, h.NUM_CAMA - 100 from hospital h where h.NOMBRE = 'san carlos mysql';
update hospital h set h.NUM_CAMA = h.NUM_CAMA - 100 where h.NOMBRE = 'san carlos mysql';

##############################################################################################################################################################################################
#Subir el salario y la comisión en 100000 pesetas y veinticinco mil pesetas respectivamente a los empleados que se dieron de alta en este año.
#
select * from emp e;
select * from emp e where e.FECHA_ALT > '2026-01-01';
update emp e set e.SALARIO = e.SALARIO + 100000, e.COMISION = e.COMISION + 25000 where e.FECHA_ALT > '2026-01-01';

##############################################################################################################################################################################################
#Ha llegado un nuevo doctor a la Paz. Su apellido es House y su especialidad es Diagnostico. Introducir el siguiente número de doctor disponible.
#
select * from hospital h;
select * from doctor d;

INSERT INTO hospital.doctor
(HOSPITAL_COD, DOCTOR_NO, APELLIDO, ESPECIALIDAD, SALARIO)
VALUES((select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql'), (select MAX(d.DOCTOR_NO) + 1 from doctor d), 'HOUSE', 'DIAGNOSTICO', (select max(d.SALARIO) + 1 from doctor d ));

##############################################################################################################################################################################################
#Borrar todos los empleados dados de alta entre las fechas 01/01/80 y 31/12/82.
#
select * from emp e;
select * from emp e where e.FECHA_ALT between '1986-01-01' and '1986-12-31';
delete from emp e where e.FECHA_ALT between '1986-01-01' and '1986-12-31';

##############################################################################################################################################################################################
#Modificar el salario de los empleados trabajen en la paz y estén destinados a Psiquiatría. Subirles el sueldo 20000 Ptas. más que al señor Amigo R.
#

select * from plantilla p ;
select * from sala s ;
select * from hospital h ;
select s.SALA_COD from sala s where s.NOMBRE = 'psiquiatria' and s.HOSPITAL_COD  = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql');

#------------------------------------------------------------------------------------------------------------------------------------------------------
#esto (obtener el numero de sala)
select * from sala s where s.NOMBRE = 'psiquiatria' and s.HOSPITAL_COD  = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql');
#es lo mismo pero con INNER JOIN
SELECT s.*
FROM hospital.hospital h
	JOIN hospital.sala s ON h.HOSPITAL_COD = s.HOSPITAL_COD
where s.NOMBRE = 'psiquiatria' and h.NOMBRE = 'la paz mysql';
#------------------------------------------------------------------------------------------------------------------------------------------------------

#------------------------------------------------------------------------------------------------------------------------------------------------------
#esto
select * from plantilla p
	where p.HOSPITAL_COD = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql') and 
		  p.SALA_COD = (select s.SALA_COD from sala s where s.NOMBRE = 'psiquiatria' and s.HOSPITAL_COD  = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql'));
#es igual que esto, pero con INNER JOIN
SELECT p.*
FROM plantilla p
	JOIN hospital h ON p.HOSPITAL_COD = h.HOSPITAL_COD 
	JOIN sala s ON p.HOSPITAL_COD = s.HOSPITAL_COD and p.SALA_COD = s.SALA_COD 
where s.NOMBRE = 'psiquiatria' and h.NOMBRE = 'la paz mysql';	
#------------------------------------------------------------------------------------------------------------------------------------------------------

select p.SALARIO from plantilla p where p.APELLIDO = 'amigo r.';
		  
update plantilla p set p.SALARIO = (select p2.SALARIO from plantilla p2 where p.APELLIDO = 'amigo r.') + 20000
	where p.HOSPITAL_COD = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql') and 
		  p.SALA_COD = (select s.SALA_COD from sala s where s.NOMBRE = 'psiquiatria' and s.HOSPITAL_COD  = (select h.HOSPITAL_COD  from hospital h where h.NOMBRE = 'la paz mysql'));

##############################################################################################################################################################################################
#Insertar un empleado con valores null (por ejemplo la comisión o el oficio), y después borrarlo buscando como valor dicho valor null creado.
#
INSERT INTO emp
(EMP_NO, APELLIDO, OFICIO, DIR, FECHA_ALT, SALARIO, COMISION, DEPT_NO)
VALUES((select max(e.EMP_NO) + 1 from emp e), '', '', 0, NOW(), 0, null, 0);

select * from emp e where ISNULL(e.COMISION ) 

delete from emp e where ISNULL(e.COMISION)

##############################################################################################################################################################################################
#Borrar los empleados cuyo nombre de departamento sea producción.
#
select * from emp e where e.DEPT_NO = (select d.DEPT_NO from dept d where d.DNOMBRE = 'PRODUCCION MYSQL')
#es lo mismo, pero con INNER JOIN
SELECT e.*
FROM emp e
	INNER JOIN dept d ON e.DEPT_NO = d.DEPT_NO
WHERE d.DNOMBRE = 'PRODUCCION MYSQL';

##############################################################################################################################################################################################
#Borrar todos los registros de la tabla Emp sin delete.
#


#Volver a ejecutar los SCRIPTS de BBDD para dejar la base de datos intacta para el siguiente módulo.