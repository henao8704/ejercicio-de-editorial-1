CREATE DATABASE tiendadevideohenao
USE tiendadevideohenao
CREATE TABLE pais(
Id INT IDENTITY not null,
Nombre VARCHAR(100) not null,
CodigoAlfa VARCHAR(5) not null,
Indicativo VARCHAR(5) null
)
CREATE UNIQUE INDEX ixpais_Nombre
	ON Pais(Nombre)
CREATE UNIQUE INDEX ixpais_CodigoAlfa
	ON pais(CodigoAlfa)