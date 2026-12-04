#Comentario de base de datos
use hospital;
select * from dept;
select DEPT_NO, DNOMBRE, LOC from dept;

#podemos ordenar los datos de la tabla mediante order by
select * from emp order by apellido;
#descendente
select * from emp order by apellido desc;
#ordenar por mas de un campo, por oficio y dentro por apellido
select * from emp order by oficio, apellido;

#quiero mostrar todos los empleados del departamento 10
select * from emp where DEPT_NO=10;
#mostrar los empleados con oficio DIRECTOR
select * from emp where OFICIO='DIRECTOR';
#mostrar los empleados que se dieron de alta despues 1995
select * from emp where FECHA_ALT > '1995/12/31';
#mostrar los empleados que NO son del departamento 10
select * from emp where DEPT_NO <> 10;
#mostrar todos los empleados del departamento 10 con oficio DIRECTOR
select * from emp where DEPT_NO=10 and OFICIO='DIRECTOR';
#mostrar todos los empleados del departamento 10 y del departamento 20
select * from emp where DEPT_NO=10 or DEPT_NO=20;
#mostrar los empleados que NO son del departamento 10
#debemos evitar la negacion
select * from emp where not DEPT_NO=10;
#siempre lo haremos con operadores, es mas eficiente
select * from emp where DEPT_NO <> 10;
#Mostrar los empleados cuyo salario esté entre 162500 y 208000
select * from emp where SALARIO between 162500 and 208000;
#las dos son iguales
select * from emp where SALARIO >= 162500 and SALARIO <= 208000;
#mostrar todos los empleados cuyo departamento sea 10, 20 y 30 y 39 y 77
select * from emp where DEPT_NO=10 or DEPT_NO=20
or DEPT_NO=30 or DEPT_NO=39 or DEPT_NO=77;
#mostrar todos los empleados cuyo departamento sea 10, 20 y 30 y 39 y 77
select * from emp where DEPT_NO in (10, 20, 30, 39, 77);
#mostrar todos los empleados que no estén en los departamentos
#10 y 20
select * from emp where DEPT_NO <> 10 and DEPT_NO <> 20;
#utilizando el operador not in 
select * from emp where DEPT_NO not in (10, 20);
#mostrar todos los empleados cuyo apellido comienza en s
select * from emp where APELLIDO like 's%';
#mostrar todos los empleados cuyo apellido termina en o
select * from emp where APELLIDO like '%yo';
#mostrar todos los empleados que tengan 4 letras en su apellido
select * from emp where APELLIDO like '____';
#mostrar el oficio de los empleados
select distinct OFICIO from emp;

select APELLIDO, SALARIO, COMISION
, SALARIO + COMISION as TOTALSALARIO from emp;
#podemos utilizar cualquier campo de la consulta para ordenar
select APELLIDO, SALARIO, COMISION
, SALARIO + COMISION as TOTALSALARIO from emp order by totalsalario;
#where solamente puede filtrar por los datos de la tabla
select APELLIDO, SALARIO, COMISION
, SALARIO + COMISION as TOTALSALARIO from emp
where SALARIO + COMISION > 280000;




















