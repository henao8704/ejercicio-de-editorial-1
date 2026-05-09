--creacion de la base de datos
CREATE DATABASE Editorial
--ir a la base de datos
USE Editorial 
CREATE TABLE Centroeditorial
(
	IdEditorial INT IDENTITY(1,1) NOT NULL,
	Nombre VARCHAR(100) NOT NULL,
	Ubicacion VARCHAR(100) NOT NULL
);
--creacion de los indices
GO
CREATE INDEX ixCentroeditorial_Nombre
ON Centroeditorial(Nombre);
GO
CREATE INDEX ixCentroeditorial_Ubicacion
ON Centroeditorial(Ubicacion);
--creacion de la tabla Publicacion
CREATE TABLE Publicacion(
IdPublicacion INT IDENTITY(1,1) NOT NULL,
Titulo VARCHAR(100) NOT NULL,
Año INT NOT NULL,
volumen INT NOT NULL,
IdEditorial INT NOT NULL,
IdTipo INT NOT NULL
);
GO
--creacion de los indices
CREATE INDEX ixPublicacion_IdTipo
ON Publicacion(IdTipo);
GO
--creacion de la tabla TipoPublicacion
CREATE TABLE TipoPublicacion(
IdTipo INT IDENTITY(1,1) NOT NULL,
Descripcion VARCHAR(255) NOT NULL
);
GO
--creacion de los tabla de Descriptor
CREATE TABLE Descriptor(
IdDescriptor INT IDENTITY(1,1) NOT NULL,
Termino VARCHAR(100) NOT NULL
);
GO
--creacion de los indices
CREATE INDEX ixDescriptor_Descriptor
ON Descriptor(Termino);
GO
--creacion de la tabla PublicacionDescriptor
CREATE TABLE PublicacionDescriptor(
IdPublicacion INT NOT NULL,
IdDescriptor INT NOT NULL
);
GO
--creacion de los indices
CREATE INDEX ixPublicacionDescriptor_IdPublicacion
ON PublicacionDescriptor(IdPublicacion);
GO
CREATE INDEX ixPublicacionDescriptor_IdDescriptor
ON PublicacionDescriptor(IdDescriptor);
GO
--creacion de tabla de autor
CREATE TABLE Autor(
IdAutor INT IDENTITY(1,1) NOT NULL,
Nombre VARCHAR(100) NOT NULL,
);
GO
--creacion de los indices
CREATE INDEX ixAutor_idAutor
ON Autor(IdAutor);
GO
--creacion de la tabla PublicacionAutor
CREATE TABLE PublicacionAutor(
IdPublicacion INT NOT NULL,
IdAutor INT NOT NULL
);
GO

