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