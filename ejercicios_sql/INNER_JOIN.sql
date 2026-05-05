CREATE TABLE clientes(
id_cliente number PRIMARY KEY,
nombre VARCHAR2(50)
);

CREATE TABLE pedidos(
id_pedido NUMBER PRIMARY KEY,
id_cliente NUMBER,
producto VARCHAR2(50),
FOREIGN KEY(id_cliente) REFERENCES clientes(id_cliente)
);

SELECT * FROM clientes;
SELECT * FROM pedidos;

INSERT INTO clientes(id_cliente,nombre)
VALUES(1,'Carlos');

INSERT INTO clientes(id_cliente,nombre)
VALUES(2,'David');

INSERT INTO clientes(id_cliente,nombre)
VALUES(3,'Angel');

INSERT INTO clientes(id_cliente,nombre)
VALUES(4,'Gladis');

INSERT INTO clientes(id_cliente,nombre)
VALUES(5,'Brandon');

INSERT INTO pedidos(id_pedido,id_cliente,producto)
VALUES(1,5,'computadora');

INSERT INTO pedidos(id_pedido,id_cliente,producto)
VALUES(2,4,'Bocina');

INSERT INTO pedidos(id_pedido,id_cliente,producto)
VALUES(3,3,'teclado');

INSERT INTO pedidos(id_pedido,id_cliente,producto)
VALUES(4,2,'USB');

INSERT INTO pedidos(id_pedido,id_cliente,producto)
VALUES(5,1,'CPU');

SELECT c.id_cliente,c.nombre,p.id_pedido,p.producto
FROM clientes c
INNER JOIN pedidos p
ON c.id_cliente = p.id_cliente;


CREATE TABLE profesor(
id_profesor NUMBER PRIMARY KEY,
nombre VARCHAR2(50),
edad NUMBER,
taller VARCHAR2(50)
);

CREATE TABLE estudiantes(
id_estudiante NUMBER PRIMARY KEY,
nombre VARCHAR2(50),
edad NUMBER,
id_profesor NUMBER,
FOREIGN KEY (id_profesor) REFERENCES profesor(id_profesor)
);

SELECT * FROM profesor;
SELECT * FROM estudiantes;

DROP TABLE profesor;

INSERT INTO estudiantes(id_profesor,nombre,edad,taller,herramienta)
VALUES(1,'Carlos',25,'Programación','Computadora');

INSERT INTO estudiantes(id_profesor,nombre,edad,taller,herramienta)
VALUES(2,'Melvin',26,'Motos','Aceite');

INSERT INTO estudiantes(id_profesor,nombre,edad,taller,herramienta)
VALUES(3,'Javier',25,'Carpinteria','Madera');

INSERT INTO estudiantes(id_profesor,nombre,edad,taller,herramienta)
VALUES(4,'Edgar',25,'Electricidad','Cables');

INSERT INTO estudiantes(id_profesor,nombre,edad,taller,herramienta)
VALUES(5,'Mich',25,'Torno','Metal');

ALTER TABLE profesor
ADD herramienta VARCHAR2(50);

TRUNCATE TABLE profesor;

INSERT INTO estudiantes(id_estudiante,nombre,edad,id_profesor)
VALUES(1,'Erneston',16,5);

INSERT INTO estudiantes(id_estudiante,nombre,edad,id_profesor)
VALUES(2,'Gerson',17,4);

INSERT INTO estudiantes(id_estudiante,nombre,edad,id_profesor)
VALUES(3,'Maynor',15,3);

INSERT INTO estudiantes(id_estudiante,nombre,edad,id_profesor)
VALUES(4,'Saúl',18,2);

INSERT INTO estudiantes(id_estudiante,nombre,edad,id_profesor)
VALUES(5,'Alex',19,1);

SELECT p.nombre,e.nombre,p.taller
FROM profesor p
INNER JOIN estudiantes e
ON p.id_profesor = e.id_profesor;

