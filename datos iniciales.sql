USE PPCRetoRecompensa
GO
insert into Reto (Id, Titulo, Descripcion, Puntos, Tipo)
VALUES
(1,'Push','Debe presionar un botón',1,'simple'),
(2,'Input','Debe ingresar una palabra',1,'simple'),
(3,'Select','Debe seleccionar una opción',1,'simple'),
(4,'Push Input','Debe presionar un botón e ingresar una palabra',4,'doble'),
(5,'Push Select','Debe presionar un botón y seleccionar una opción',4,'doble'),
(6,'Input Select','Debe ingresar una palabra y seleccionar una opción',4,'doble'),
(7,'Push Input Select (extra)','Debe presionar un botón, ingresar una palabra y seleccionar una opción',16,'triple')
GO
insert into Recompensa (Id, Nombre, Descripcion, Puntos)
VALUES
(1,'Compromiso','Debe completar todos los retos simples',3),
(2,'Cumplimiento','Debe completar todos los retos simples y todos los retos dobles',12),
(3,'Excelencia','Debe completar además el reto extra',16)
GO
