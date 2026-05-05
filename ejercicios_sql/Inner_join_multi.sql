CREATE TABLE profesor (
    id_profesor NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER ,
    taller VARCHAR2(50),
    herramienta VARCHAR2(50),
    id_encargado NUMBER , FOREIGN KEY (id_encargado) REFERENCES encargado (id_encargado)
);

CREATE TABLE estudiante (
    id_estudiante NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER ,
    id_profesor NUMBER , FOREIGN KEY (id_profesor) REFERENCES profesor (id_profesor)
);

CREATE TABLE encargado (
    id_encargado NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER
);

//ver mis tablas
SELECT * FROM encargado;
SELECT * FROM estudiante;
SELECT * FROM profesor;

INSERT INTO profesor (id_profesor , nombre , edad , taller , herramienta , id_encargado)
VALUES (1, 'Carlos' , 18 , 'Programación' , 'Computadora' , 1);

INSERT INTO profesor (id_profesor , nombre , edad , taller , herramienta , id_encargado)
VALUES (2, 'Melvin' , 19 , 'Mecánica de Motos' , 'Aceite' , 2);

INSERT INTO profesor (id_profesor , nombre , edad , taller , herramienta , id_encargado)
VALUES (3, 'Joel' , 20 , 'Soldadura Industrial' , 'Barreno' , 3);

INSERT INTO profesor (id_profesor , nombre , edad , taller , herramienta , id_encargado)
VALUES (4, 'Javier' , NULL ,  'Carpinterìa' , 'Martillo' , 4);

INSERT INTO profesor (id_profesor , nombre , edad , taller , herramienta , id_encargado)
VALUES (5, 'Patzan' , 30 ,  'Electricidad ' , ' Cables ' , NULL);


INSERT INTO estudiante (id_estudiante , nombre , edad , id_profesor)
VALUES (1 , 'Dadiv' , 18 , 1);

INSERT INTO estudiante (id_estudiante , nombre , edad , id_profesor)
VALUES (2 , 'Alejandro' , 19 , 2);

INSERT INTO estudiante (id_estudiante , nombre , edad , id_profesor)
VALUES (3 , 'Jefferson' , 20 , 3);

INSERT INTO estudiante (id_estudiante , nombre , edad , id_profesor)
VALUES (4 , 'Jose' , 22 , 1);

INSERT INTO estudiante (id_estudiante , nombre , edad , id_profesor)
VALUES (5 , 'JorgeNitales' , 25 , NULL);


SELECT * FROM estudiante;

INSERT INTO encargado (id_encargado , nombre , edad)
VALUES (1 , 'Jesús' , 30);

INSERT INTO encargado (id_encargado , nombre , edad)
VALUES (2 , 'José' , 31);

INSERT INTO encargado (id_encargado , nombre , edad)
VALUES (3 , 'María' , 32);

SELECT * FROM encargado;

SELECT 
e.nombre,
p.nombre
FROM profesor p
RIGHT JOIN estudiante e
ON e.id_estudiante = p.id_profesor;



