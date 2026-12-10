#Mostrar el número de empleados de la tabla emp
select COUNT(*) as NUMEROREGISTROS from emp;
select COUNT(APELLIDO) as NUMEROREGISTROS from emp;
#Podemos combinar varias funciones en una misma consulta
#Mostrar el número de empleados, la máxima fecha de alta
#y el mínimo salario de los empleados
select COUNT(*) as NUMEROEMPLEADOS
, MAX(FECHA_ALT) as MAXFECHA
, MIN(SALARIO) as MINIMOSALARIO from emp;
#contar el número de personas que realizan cada oficio.
select COUNT(*) as PERSONAS, OFICIO
from emp 
group by OFICIO;
#mostrar el minimo salario, maximo salario de los doctores
#por especialidad
select min(SALARIO) as MINIMOSALARIO
, max(SALARIO) as MAXIMOSALARIO, ESPECIALIDAD
from DOCTOR 
group by ESPECIALIDAD;
#Por supuesto, podemos agrupar por más de un campo.
#mostrar el número de personas por cada oficio y departamento
select count(*) as PERSONAS, OFICIO, DEPT_NO
from emp 
group by OFICIO, DEPT_NO;
#Contar el número de empleados por cada oficio.
#Solamente queremos los del departamento 20 y 30
select count(*) as PERSONAS, OFICIO
from emp
where DEPT_NO in (10, 20)
group by OFICIO;
#Contar el número de empleados por cada oficio.
#Solo queremos oficios de ANALISTAS Y DIRECTORES
select count(*) as PERSONAS, OFICIO
from emp
group by OFICIO
having OFICIO in ('ANALISTA', 'DIRECTOR');
#Quiero ver la suma salarial por cada departamento.
#Mostrar solo los resultados cuya suma salarial supere 
#1.500.000
select sum(SALARIO) as SUMASALARIAL, DEPT_NO
from emp 
group by DEPT_NO
having sum(SALARIO) > 1500000;
#SUBCONSULTAS
#Quiero mostrar los datos del empleado que más cobra en la empresa
select max(SALARIO) from emp;
select * from emp where SALARIO=650000;


select * from emp where SALARIO=
(select max(SALARIO) from emp);


#Quiero mostrar los empleados que tengan el mismo 
#oficio que 'arroyo MYSQL'
select OFICIO from emp where APELLIDO='arroyo MYSQL';
select * from emp where OFICIO='VENDEDOR';

#Quiero mostrar los empleados que tengan el mismo 
#oficio que 'arroyo MYSQL' o que 'sancha MYSQL'
select OFICIO from emp where APELLIDO='arroyo MYSQL'
or APELLIDO='sancha MYSQL';
select * from emp where OFICIO in
(select OFICIO from emp 
where APELLIDO='arroyo MYSQL' or APELLIDO='sancha MYSQL');












