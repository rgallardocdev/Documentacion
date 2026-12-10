#Mostrar el apellido, su trabajo y salario de 
#todas las personas que están en la bbdd
select APELLIDO, OFICIO, SALARIO from emp
union 
select APELLIDO, FUNCION, SALARIO from plantilla 
union
select APELLIDO, ESPECIALIDAD, SALARIO from doctor;
#Si no queremos eliminar repetidos debemos utilizar union all 
select APELLIDO, OFICIO, SALARIO from emp
union all
select APELLIDO, OFICIO, SALARIO from emp;
#Tambien podemos realizar filtros sobre las consultas
#Quiero mostrar estos datos pero solo de aquellas 
#personas que cobren más de 300000
select APELLIDO, OFICIO as TRABAJO, SALARIO from emp
where SALARIO > 300000
union 
select APELLIDO, FUNCION, SALARIO from plantilla
where SALARIO > 300000
union
select APELLIDO, ESPECIALIDAD, SALARIO from doctor
where SALARIO > 300000;
#consultas a nivel de fila
select APELLIDO, DIRECCION 
	, case SEXO
		when 'F' then 'FEMENINO'
		when 'M' then 'MASCULINO'
		else 'Otro'
	  end as GENERO
from ENFERMO;
#Tabla plantilla
#Mostrar el apellido, función y turno de la plantilla
#con el campo T formateado a MAÑANA, TARDE Y NOCHE
select APELLIDO, FUNCION, 
	case T
		when 'M' then 'MAÑANA'
		when 'N' then 'NOCHE'
		else 'TARDE'
	end as TURNO
from plantilla;
select APELLIDO, SALARIO
	, case 
		when SALARIO > 300000 then 'MUCHO'
		when SALARIO between 150000 and 300000 then 'MEDIO'
		else 'POCO'
	end as EVALUACION
from emp;
#Realizamos un select to select
select * from
(select APELLIDO, OFICIO, SALARIO as SUELDO from emp
union 
select APELLIDO, FUNCION, SALARIO from plantilla 
union
select APELLIDO, ESPECIALIDAD, SALARIO from doctor) consulta
where consulta.sueldo > 300000;
#Para poder realizar filtros sobre la consulta 
#de la paginacion debemos realizar un select
#to select de forma obligatoria
select * from 
(select row_number() over (order by apellido)
as POSICION, APELLIDO, OFICIO 
from emp) query
where query.POSICION = 5;
















	
	
	
	
	
	



