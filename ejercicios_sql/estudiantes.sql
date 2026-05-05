// Aqui va mi tabla de carreras
CREATE TABLE carreras(
    id_carrera NUMBER PRIMARY KEY,
    nombre_carrera VARCHAR2(50)
);

// borre tablas
DROP TABLE carreras;
DROP TABLE estudiantes;
//cree tabla de estudiantes
CREATE TABLE estudiantes(
    id_estudiantes NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER,
    nota NUMBER,
    id_carrera NUMBER,
    FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);
//seleccione tabla carreras y estudiantes
SELECT * FROM carreras;
SELECT * FROM estudiantes;
DROP TABLE estudiantes;

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(1,'Electricidad');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(2,'Soldadura');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(3,'Torno y FRESADORA');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(4,'Motos');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(5,'Paneles Solares');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(6,'Inglés');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(7,'computación');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(8,'Operador y Reparador de computacion');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(9,'Programación');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(10,'Tabla Yeso');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(11,'Carpinteria');

INSERT INTO carreras (id_carrera,nombre_carrera)
VALUES(12,'Música');

//borrar tabla estudiantes sin su estructura
TRUNCATE TABLE estudiantes;

//ingrese datos de estudiantes

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(1,'mariandre',19,95,9,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(2,'Marlon',18,78,5,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(3,'Marielos',22,93,6,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(4,'Angel',15,95,2,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(5,'Maritza',19,88,4,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(6,'Marcos',16,99,8,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(7,'Paula',17,82,11,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(8,'Saúl',21,100,12,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(9,'Mayerly',19,95,10,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(10,'Fabio',18,76,3,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(11,'Daniela',15,95,7,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(12,'Mario',15,70,6,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(13,'Nataly',17,96,11,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(14,'Raúl',20,95,8,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(15,'Marcela',18,75,1,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(16,'Maynor',16,86,2,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(17,'Mabel',21,88,3,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(18,'Gerson',18,78,4,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(19,'Jenifer',16,100,5,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(20,'David',18,83,6,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(21,'Majo',20,79,7,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(22,'Anderson',19,89,8,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(23,'Cindy',15,92,9,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(24,'José',16,70,10,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(25,'Mercy',19,86,11,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(26,'Maycol',25,86,12,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(27,'Debora',26,96,1,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(28,'Carlos',27,90,2,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(29,'Sofia',19,95,8,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(30,'Robit',17,100,6,'cfp, zona 8');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(31,'Anderson',22,50,6,'zona7 Guatemala');


SELECT * FROM estudiantes;

//vamos alterar una tabla 
ALTER TABLE estudiantes
ADD direccion VARCHAR2(100);

//consultas agregadas
SELECT COUNT(*)
FROM estudiantes;

//agrupar segun su carrera
SELECT id_carrera, COUNT(*)
FROM estudiantes
GROUP BY id_carrera;

//conteo de estudiantes pero con una edad a 18
SELECT COUNT(*)
FROM estudiantes
WHERE edad = 18;

//suma de nota de todos los estudiantes suma
SELECT SUM(nota)
FROM estudiantes;

//promedio de nota de todos los estudiantes
SELECT AVG(nota)
FROM estudiantes;

//ordenar en forma ASC de menor a mayor en su promedio
SELECT id_carrera, AVG(nota)
FROM estudiantes
GROUP BY id_carrera
ORDER BY id_carrera ASC;

//minimo notas en general
SELECT MIN(nota)
FROM estudiantes;
//maximo notas en general
SELECT MAX(nota)
FROM estudiantes;

//minimo de la nota 
SELECT id_carrera ,  MIN(nota)
FROM estudiantes
GROUP BY id_carrera
ORDER BY id_carrera ASC;

//maximo de nota ASC 
SELECT id_carrera ,  MAX(nota)
FROM estudiantes
GROUP BY id_carrera
ORDER BY id_carrera ASC;

//and operador logico 
 SELECT edad , nombre
 FROM estudiantes
 WHERE edad > 18 AND id_carrera = 11;
 
 //Or operador logico
 SELECT edad , nombre
 FROM estudiantes
 WHERE edad > 18 OR id_carrera = 11;
 
 //NOT operador lógico
 SELECT nombre,edad
 FROM estudiantes
 WHERE NOT id_carrera = 7;
 
 //IN operador logico
 SELECT nombre,edad
 FROM estudiantes
 WHERE id_carrera IN(1,2,3,4,5);
 
 //BETWEEN operador lógico
 SELECT nombre,edad
 FROM estudiantes
 WHERE edad BETWEEN 18 AND 20;
 
 //LIKE
     SELECT nombre 
     FROM estudiantes
     WHERE nombre LIKE  'M%';
     
//AS columna operador logico 
SELECT nombre AS patojos
FROM estudiantes;