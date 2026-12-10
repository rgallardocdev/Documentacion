use hospital;
#select TABLA1.CAMPO1, TABLA1.CAMPO2
#	, TABLA2.CAMPO1, TABLA2.CAMPO2
#from TABLA1
#inner join TABLA2
#on TABLA1.CAMPO_RELACION = TABLA2.CAMPO_RELACION
#MOSTRAR EL APELLIDO, OFICIO Y NOMBRE DE DEPARTAMENTO
#DE TODOS LOS EMPLEADOS
select emp.APELLIDO, emp.OFICIO
, dept.DNOMBRE
from emp 
inner join dept 
on emp.DEPT_NO = dept.DEPT_NO order by DEPT.DNOMBRE;
#Existe una serie de normas que podemos saltarnos...
#quitar el nombre de la tabla
#al indicar los campos en el select
#yo no lo recomiendo porque debemos pensar 
select APELLIDO, OFICIO
, DNOMBRE, DEPT.DEPT_NO
from emp 
inner join dept 
on emp.DEPT_NO = dept.DEPT_NO;
#Podemos indicar un alias para los nombres de 
#las tablas en la consulta.
#Imaginemos que el nombre de tabla es muy largo y tendríamos 
#que estar repitiendo dicho nombre por cada campo
select e.APELLIDO, e.OFICIO
, d.DNOMBRE
from emp e
inner join dept d 
on e.DEPT_NO = d.DEPT_NO;
#Por supuesto, podemos utilizar funciones de agrupacion
#con estas consultas.
#Mostrar el nombre del departamento y el máximo salario de 
#cada uno
select dept.DNOMBRE, max(emp.SALARIO) as MAXIMOSALARIO
from emp
inner join dept
on emp.DEPT_NO = dept.DEPT_NO
group by dept.DNOMBRE;
#Por supuesto, podemos utilizar filtros
#where para estas consultas
#Mostrar el apellido, localidad y salario
#de los empleados con oficio ANALISTA
select emp.APELLIDO, dept.LOC, emp.SALARIO
from emp
inner join dept
on emp.DEPT_NO = dept.DEPT_NO 
where emp.OFICIO='ANALISTA';

select * from DEPT;
select distinct DEPT_NO from emp;
#Mostrar el apellido, oficio y localidad
#de todos los empleados aunque no tengan departamento
select emp.APELLIDO, emp.OFICIO, dept.LOC
from emp 
left join dept
on emp.DEPT_NO = dept.DEPT_NO;
#Mostrar el apellido, oficio y localidad
#de todos los departamentos aunque no tengan empleados
select emp.APELLIDO, emp.OFICIO, dept.LOC
from emp 
full join dept
on emp.DEPT_NO = dept.DEPT_NO;
#Muestra el producto cartesiano
select emp.APELLIDO, emp.OFICIO, dept.LOC
from emp 
cross join dept;
#Olvidamos left y right y cosas así, solo sintaxis.
#1) Mostrar el apellido, la especialidad, el nombre 
#del hospital de todos los doctores
#que cobren mas de 250000
select doctor.APELLIDO, doctor.ESPECIALIDAD
, hospital.NOMBRE
from doctor
inner join hospital
on doctor.HOSPITAL_COD = hospital.HOSPITAL_COD
where doctor.SALARIO >= 250000;
#2) Mostrar cuantas personas están trabajando en cada 
#departamento y en cada localidad
select count(emp.APELLIDO) as PERSONAS, dept.DNOMBRE
, dept.LOC
from emp
right join dept
on emp.DEPT_NO = dept.DEPT_NO 
group by dept.DNOMBRE, dept.LOC;
#Mostrar el apellido, función, nombre del hospital
#, nombre de sala de todos los empleados de la plantilla.
select plantilla.APELLIDO, plantilla.FUNCION
, hospital.NOMBRE, sala.NOMBRE
from plantilla 
inner join hospital
on plantilla.HOSPITAL_COD = hospital.HOSPITAL_COD 
inner join sala
on sala.HOSPITAL_COD = hospital.HOSPITAL_COD
and sala.SALA_COD = plantilla.SALA_COD; 


















