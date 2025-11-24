/* 
DML - Data Manipulation Language
  - SELECT
  - INSERT
  - UPDATE
  - DELETE

Sintaxis del comando SELECT
  SELECT columna1, columna2, ...
  FROM nombre_tabla
  WHERE condición; -- (opcional)

*/

SELECT * FROM empleados; -- Selecciona todas las columnas de la tabla empleados
SELECT nombre, salario FROM empleados; -- Selecciona solo las columnas nombre y salario de la tabla empleados
SELECT nombre AS NombreEmpleado, salario AS SalarioEmpleado FROM empleados; -- Selecciona columnas con alias
SELECT * FROM empleados WHERE salario > 50000; -- Selecciona empleados con salario mayor a 50000

/* 
Sintaxis del comando INSERT
  INSERT INTO nombre_tabla (columna1, columna2, ...)
  VALUES (valor1, valor2, ...);
*/

INSERT INTO empleados (nombre, salario, departamento) VALUES ('Juan Perez', 60000, 'Ventas'); -- Inserta un nuevo empleado

/* 
Sintaxis del comando UPDATE
  UPDATE nombre_tabla
  SET columna1 = valor1, columna2 = valor2, ...
  WHERE condición;
*/

UPDATE empleados SET salario = 65000 WHERE nombre = 'Juan Perez'; -- Actualiza el salario de Juan Perez
UPDATE empleados SET departamento = 'Marketing', nombre = 'Juan M. Perez O.' WHERE nombre = 'Juan Perez'; -- Actualiza el departamento de Juan Perez

/* 
Sintaxis del comando DELETE
  DELETE FROM nombre_tabla
  WHERE condición;
*/
DELETE FROM empleados WHERE nombre = 'Juan M. Perez O.'; -- Elimina al empleado Juan M. Perez O.
DELETE FROM empleados WHERE salario < 30000; -- Elimina empleados con salario menor a 30000

/* 
DDL - Data Definition Language
  - CREATE
  - ALTER
  - DROP

*/
-- Sintaxis del comando CREATE TABLE
/*
  CREATE TABLE nombre_tabla (
    columna1 tipo_dato restricciones,
    columna2 tipo_dato restricciones,
    ...
  );
*/

CREATE DATABASE empresa; -- Crea la base de datos empresa

CREATE TABLE empleados (
  id INT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  salario DECIMAL(10, 2),
  departamento VARCHAR(50)
); -- Crea la tabla empleados

-- Sintaxis del comando ALTER TABLE
/*
  ALTER TABLE nombre_tabla
  ADD columna tipo_dato restricciones; -- Para agregar una columna
*/

ALTER TABLE empleados ADD fecha_contratacion DATE; -- Agrega la columna fecha_contratacion a la tabla empleados

-- Sintaxis del comando DROP TABLE
/*
  DROP TABLE nombre_tabla;
*/  
DROP TABLE empleados; -- Elimina la tabla empleados
DROP DATABASE empresa; -- Elimina la base de datos empresa