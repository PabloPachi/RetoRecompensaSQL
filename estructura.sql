
CREATE DATABASE PPCRetoRecompensa
GO
USE PPCRetoRecompensa
GO
CREATE TABLE Usuario
(
    Id int identity (1,1) not null primary key,
    Correo varchar (100) unique, 
    Pass varchar (250),
    Nombre varchar (50),
    Avatar varchar (250),
    Acumulado int
)
GO
CREATE TABLE Reto
(
    Id int not null primary key,
    Titulo varchar (100) unique, 
    Descripcion varchar (250),
    Puntos int,
    Tipo varchar (10)
)
CREATE TABLE RetoUsuario
(
    Id int identity (1,1) not null primary key,
    IdReto int,
    IdUsuario int,
    Estado bit, 
    Creacion datetime,
    Completado datetime,
    foreign key (IdUsuario) references Usuario(Id),
    foreign key (IdReto) references Reto(Id)
)
GO
CREATE TABLE Recompensa
(
    Id int not null primary key,
    Nombre varchar (100) unique, 
    Descripcion varchar (250),
    Puntos int
)
CREATE TABLE RecompensaUsuario
(
    Id int identity (1,1) not null primary key,
    IdRecompensa int,
    IdUsuario int,
    Registro datetime,
    foreign key (IdUsuario) references Usuario(Id),
    foreign key (IdRecompensa) references Recompensa(Id)
)
