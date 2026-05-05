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
    direccion VARCHAR2(100),
    FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);



//seleccione tabla carreras y estudiantes
SELECT * FROM carreras;
SELECT * FROM estudiantes;

// ingrese datos de carreras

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

//ingrese datos de estudiantes

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(1,'mariandre',19,95,9,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(2,'Marlon',18,78,5,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(3,'Marielos',22,93,6,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(4,'Angel',15,95,2,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(5,'Maritza',19,88,4,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(6,'Marcos',16,99,8,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(7,'Paula',17,82,11,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(8,'Saúl',21,100,12,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(9,'Mayerly',19,95,10,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(10,'Fabio',18,76,3,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(11,'Daniela',15,95,7,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(12,'Mario',15,70,6,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(13,'Nataly',17,96,11,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(14,'Raúl',20,95,8,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(15,'Marcela',18,75,1,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(16,'Maynor',16,86,2,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(17,'Mabel',21,88,3,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(18,'Gerson',18,78,4,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(19,'Jenifer',16,100,5,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(20,'David',18,83,6,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(21,'Majo',20,79,7,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(22,'Anderson',19,89,8,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(23,'Cindy',15,92,9,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(24,'José',16,70,10,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(25,'Mercy',19,86,11,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(26,'Maycol',25,86,12,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(27,'Debora',26,96,1,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(28,'Carlos',27,90,2,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(29,'Sofia',19,95,8,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,dirreccion)
VALUES(30,'Robit',17,100,6,'zona 8, cfp');

INSERT INTO estudiantes(id_estudiantes,nombre,edad,nota,id_carrera,direccion)
VALUES(31,'Anderson',22,50,6,'zona7 Guatemala');

SELECT * FROM estudiantes;
//vamos alterar una tabla 
ALTER TABLE estudiantes
ADD direccion VARCHAR2(100);
 


 