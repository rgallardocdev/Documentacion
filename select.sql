#Seleccionar el apellido, oficio, salario, numero de departamento 
#y su nombre de todos los empleados cuyo salario sea mayor de 300000

select * 
from emp e 
where e.SALARIO > 300000

select e.APELLIDO , e.OFICIO , e.SALARIO, d.DEPT_NO , d.DNOMBRE   
FROM dept d
	JOIN emp e ON d.DEPT_NO = e.DEPT_NO 
where e.SALARIO > 300000

#Mostrar todos los nombres de Hospital con sus nombres de salas correspondientes.

select * from hospital h;

SELECT s.NOMBRE, h.NOMBRE  
FROM hospital h
	JOIN sala s ON h.HOSPITAL_COD = s.HOSPITAL_COD
 
#Calcular cuántos trabajadores de la empresa hay en cada ciudad.
	
select * from emp e;
select * from dept d; 
select count(e.EMP_NO), d.LOC
FROM dept d
	JOIN emp e ON d.DEPT_NO = e.DEPT_NO
group by d.LOC 

#Visualizar cuantas personas realizan cada oficio en cada departamento 
#mostrando el nombre del departamento.

select * from emp e;
select d.DNOMBRE, count(e.EMP_NO), e.OFICIO 
FROM dept d
	JOIN emp e ON d.DEPT_NO = e.DEPT_NO
group by e.OFICIO , d.DNOMBRE 

#Contar cuantas salas hay en cada hospital, 
#mostrando el nombre de las salas y el nombre del hospital.

select count(s.SALA_COD ) as numero, s.NOMBRE as "nombre sala" , h.NOMBRE as "nombre hospital" 
FROM hospital h
	JOIN sala s ON h.HOSPITAL_COD = s.HOSPITAL_COD
group by s.SALA_COD, s.NOMBRE, h.NOMBRE   
	

#Queremos saber cuántos trabajadores se dieron de alta 
#entre el año 1997 y 1998 y en qué departamento.

select * 
from emp e
where e.FECHA_ALT > "1997-01-01" and e.FECHA_ALT < "1998-01-01"

select count(e.EMP_NO ) as "altas", d.DNOMBREas "departamento"  
from emp e
	inner join dept d on e.DEPT_NO = d.DEPT_NO 
where e.FECHA_ALT > "1997-01-01" and e.FECHA_ALT < "1998-01-01"
group by e.EMP_NO 

#Buscar aquellas ciudades con cuatro o más personas trabajando.

select * from dept d

select d.LOC, count(e.EMP_NO ) as personas 
FROM hospital.dept d
	JOIN hospital.emp e ON d.DEPT_NO = e.DEPT_NO
group by d.LOC
having personas > 4

#Calcular la media salarial por ciudad.  
#Mostrar solamente la media para Madrid y Elche.

select * from dept d 
select * from emp e 
select AVG(e.SALARIO ) from emp e

select d.LOC as ciudad, AVG(e.SALARIO ) as "Media Salarial"
FROM hospital.dept d
	JOIN hospital.emp e ON d.DEPT_NO = e.DEPT_NO
where d.LOC = "MADRID" or d.LOC = "ELCHE"
group by d.LOC  
 
#Mostrar los doctores junto con el nombre de hospital en el que ejercen, 
#la dirección y el teléfono del mismo.

select * from doctor d

select d.APELLIDO as apellido, h.NOMBRE as hospital, h.DIRECCION , h.TELEFONO 
FROM hospital.doctor d
	JOIN hospital.hospital h ON h.HOSPITAL_COD = d.HOSPITAL_COD
	
#Mostrar los nombres de los hospitales 
#junto con el mejor salario de los empleados de la plantilla de cada hospital.

select * from hospital;	
select * from plantilla p

select h.NOMBRE as hospital , max(p.SALARIO ) as "salario maximo"
FROM hospital.hospital h
	JOIN hospital.plantilla p ON h.HOSPITAL_COD = p.HOSPITAL_COD
group by h.NOMBRE 

#Visualizar el Apellido, función y turno de los empleados de la plantilla 
#junto con el nombre de la sala y el nombre del hospital con el teléfono.

select * from plantilla 
select * from sala 
select * from hospital 

select p.APELLIDO , p.FUNCION , p.T as turno , s.NOMBRE as sala , h.NOMBRE as hospital , h.TELEFONO 
FROM plantilla p
	JOIN sala s ON p.HOSPITAL_COD = s.HOSPITAL_COD and p.SALA_COD = s.SALA_COD 
	join hospital h on p.HOSPITAL_COD = h.HOSPITAL_COD 
	
#Visualizar el máximo salario, mínimo salario de los Directores 
#dependiendo de la ciudad en la que trabajen. 
#Indicar el número total de directores por ciudad.

select *
from emp e
where e.OFICIO = "DIRECTOR"

select COUNT(d.LOC ) as directores, d.LOC ,  MAX(e.SALARIO) as "salario maximo", MIN(e.SALARIO) as "salario minimo"
FROM hospital.dept d
	JOIN hospital.emp e ON d.DEPT_NO = e.DEPT_NO
where e.OFICIO = "DIRECTOR"
group by d.LOC 