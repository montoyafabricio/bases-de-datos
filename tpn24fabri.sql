drop table if exists visitas;

 create table visitas (
  numero serial,
  nombre varchar(30) default 'Anonimo',
  mail varchar(50),
  pais varchar (20),
  fecha timestamp,
  primary key(numero)
);

 insert into visitas (nombre,mail,pais,fecha)
  values ('Ana','Ana@hotmail.com','Argentina','2006-10-10 13:00');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Gustavo Gil','Gustavogil33@hotmail.com','Peru','2006-10-10 21:30');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Lore','lorepacheco@hotmail.com','Argentina','2006-10-11 19:45');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Lisandro Martinez','Licha33@hotmail.com','Mexico','2006-10-12 08:15');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Fabiola Martinez','MartinezFabiola@hotmail.com','Mexico','2006-09-12 20:45');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Juancito','JuanJosePerez@hotmail.com','Argentina','2006-09-12 16:20');
 insert into visitas (nombre,mail,pais,fecha)
  values ('Juancito','JuanJosePerez@hotmail.com','Argentina','2006-09-15 16:25');

 select * from visitas
  order by fecha desc;

 select nombre,pais,extract(month from fecha)
  from visitas
  order by pais,extract(month from fecha) desc;

 select nombre,mail,
  extract(month from fecha) as mes,
  extract(day from fecha) as dia,
  extract(hour from fecha) as hora
  from visitas
  order by 3,4,5;

 select mail, pais
  from visitas
  where extract(month from fecha)=10
  order by 2;
