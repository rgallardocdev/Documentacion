#Mostrar el número de empleado, el apellido y la fecha de alta del empleado más antiguo de la empresa
select e.EMP_NO, e.APELLIDO , e.FECHA_ALT from emp e
where e.FECHA_ALT = (select MIN(e2.FECHA_ALT) from emp e2)

#Mostrar el número de empleado, el apellido y la fecha de alta del empleado más moderno de la empresa.
select e.EMP_NO, e.APELLIDO , e.FECHA_ALT from emp e
where e.FECHA_ALT = (select MAX(e2.FECHA_ALT) from emp e2)

#Visualizar el apellido y el salario de los empleados con el mismo oficio que Jiménez
select e.APELLIDO , e.SALARIO  from emp e where oficio = (select e2.OFICIO from emp e2 where e2.APELLIDO = "jimenez MYSQL")

#Queremos saber el apellido, oficio, salario y número de departamento de los empleados con salario mayor que el mejor salario del departamento 30.
select e.APELLIDO , e.OFICIO , e.SALARIO , e.DEPT_NO  from emp e
where salario >= (select max(e.SALARIO ) as maxsalario from emp e where e.DEPT_NO = 30);

#Mostrar el apellido, la función u oficio, sala o departamento de todos los empleados que trabajen en Empresa o Plantilla.
select e.APELLIDO , e.OFICIO , e.DEPT_NO  from emp e
UNION
select p.APELLIDO , p.FUNCION , p.SALA_COD  from plantilla p ;

#Mostrar apellidos y oficio de los empleados del departamento 20 cuyo trabajo sea el mismo que el de cualquier empleado de ventas.
select e.APELLIDO , e.OFICIO from emp e where e.DEPT_NO = 20 and e.OFICIO in (select e.OFICIO  from emp e where e.DEPT_NO = 30 group by e.OFICIO) 
 
#Mostrar el apellido, función, salario y código de hospital de los empleados de la plantilla 
#que siendo enfermeros o enfermeras pertenecen al hospital SAN CARLOS

select p.APELLIDO , p.FUNCION , p.SALARIO , p.HOSPITAL_COD from plantilla p
where (p.FUNCION = "ENFERMERO" or p.FUNCION = "ENFERMERA") and 
	  (p.HOSPITAL_COD = (select h.HOSPITAL_COD  from hospital h where h.nombre = "san carlos mysql"));

#Averiguar el salario de TODAS las personas de la bbdd, de forma que se aprecien las diferencias salariales entre ellos

select result.apellido , result.oficio , result.salario 
	,case 
		when result.salario < 150000 then  "poco"
		when result.salario between 150000 and 350000 then "medio"
		when result.salario > 350000 then  "mucho"
		else "nada" 
	 end as sueldo
from
(select e.APELLIDO, e.OFICIO  , e.SALARIO as salario from emp e 
union all 
select p.APELLIDO , p.FUNCION , p.SALARIO  from plantilla p
union all
select d.APELLIDO , d.ESPECIALIDAD , d.SALARIO  from doctor d) result

#Visualizar los datos de los hospitales que tienen personal (Doctores) de cardiología
select * from hospital h where h.HOSPITAL_COD in (select d.HOSPITAL_COD  from doctor d where d.ESPECIALIDAD = "Cardiología")

#Mostrar el apellido de los enfermos que nacieron antes que el Señor Miller.

select e.APELLIDO from enfermo e where e.FECHA_NAC <= (select e2.FECHA_NAC  from enfermo e2 where e2.APELLIDO = "Miller G.") 


#Necesitamos un informe para evaluar cómo van las cuentas generales de la empresa.  
#Para ello, necesitamos saber lo que cobra cada persona por cada oficio de manera detallada.  
#Necesitamos el máximo salario y el mínimo más la media salarial, el total de sueldos y el número de trabajadores que hay en cada puesto de toda la base de datos

select result.oficio, max(result.maximo ), AVG(result.media ), SUM(result.suma ), MIN(result.minimo ), count(result.oficio ) from
(select e.OFICIO as oficio , e.SALARIO as maximo, e.SALARIO as media, e.SALARIO as suma, e.SALARIO as minimo, e.SALARIO as numero  from emp e 
union 
select p.FUNCION  , p.SALARIO, p.SALARIO, p.SALARIO, p.SALARIO, p.SALARIO  from plantilla p
union 
select d.ESPECIALIDAD , d.SALARIO, d.SALARIO , d.SALARIO , d.SALARIO , d.SALARIO   from doctor d) result
group by result.oficio 
