 drop table if exists alumnos;

 create table alumnos(
  apellido varchar(30),
  nombre varchar(30),
  documento char(8),
  domicilio varchar(30),
  fechaingreso date,
  fechanacimiento date
 );

 set datestyle to 'European';

 insert into alumnos values('Montoya','Fabricio','45964163','Cristiano 100','18-02-2006','15/02/2972');

 insert into alumnos values('Ovejero','Maria','15555555','Sucre 456','03-03-1991','15/02/2972');

 insert into alumnos values('Perez','Laura','26666666','Bulnes 345','03-03-91',null);

 select * from alumnos where fechanacimiento is null;

 select apellido,nombre,extract(year from fechanacimiento) from alumnos;
  