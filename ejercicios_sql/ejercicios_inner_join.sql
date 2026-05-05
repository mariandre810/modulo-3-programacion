CREATE TABLE cliente(
    id_cliente NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER
);

CREATE TABLE producto(
    id_producto NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    producto VARCHAR2(50),
    id_cliente NUMBER,
    FOREIGN KEY(id_cliente) REFERENCES cliente (id_cliente)
);

INSERT INTO cliente(id_cliente,nombre,edad) 
VALUES(1,'kevin',26);

INSERT INTO cliente(id_cliente,nombre,edad) 
VALUES(2,'Yener',25);

INSERT INTO cliente(id_cliente,nombre,edad) 
VALUES(3,'Anderson',24);

SELECT * FROM cliente;

SELECT * FROM producto;

INSERT INTO producto(id_producto,nombre,producto,id_cliente)
Values(1,'josue','Azúcar',3);

INSERT INTO producto(id_producto,nombre,producto,id_cliente)
Values(2,'angelo','Frijol',2);

INSERT INTO producto(id_producto,nombre,producto,id_cliente)
Values(3,'Mainor','Leche',1);

SELECT c.nombre,p.producto
FROM cliente c
INNER JOIN producto p
ON c.id_cliente = p.id_cliente;


CREATE TABLE empleados(
    id_empleado NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad number
);

CREATE TABLE departamento(
    id_departamento NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    municipio VARCHAR2(50),
    id_empleado NUMBER,
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

SELECT * FROM empleados;

INSERT INTO empleados(id_empleado,nombre,edad)
VALUES(1,'Javier',14);

INSERT INTO empleados(id_empleado,nombre,edad)
VALUES(2,'Marcos',15);

INSERT INTO empleados(id_empleado,nombre,edad)
VALUES(3,'ximena',16);

SELECT * FROM departamento;

INSERT INTO departamento(id_departamento,nombre,municipio,id_empleado)
VALUES(1,'Santa Rosa','Jumaytepeque',3);

INSERT INTO departamento(id_departamento,nombre,municipio,id_empleado)
VALUES(2,'Jutiapa','Comapa',2);

INSERT INTO departamento(id_departamento,nombre,municipio,id_empleado)
VALUES(3,'Izabal','Los Amates',1);

SELECT e.nombre,d.nombre
FROM empleados e
INNER JOIN departamento d
ON e.id_empleado = d.id_empleado;


CREATE TABLE productos(
    id_productos NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    precio NUMBER
);

CREATE TABLE proveedores(
    id_proveedor NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    año NUMBER,
    id_productos NUMBER,
    FOREIGN KEY (id_productos) REFERENCES productos(id_productos)
);

SELECT * FROM productos;

INSERT INTO productos(id_productos,nombre,precio)
VALUES (1,'gomitas',5);

INSERT INTO productos(id_productos,nombre,precio)
VALUES (2,'frijoles',13);

INSERT INTO productos(id_productos,nombre,precio)
VALUES (3,'Arroz',7);

SELECT * FROM proveedores;

INSERT INTO proveedores(id_proveedor,nombre,año,id_productos)
VALUES(1,'Guandy',2026,3);

INSERT INTO proveedores(id_proveedor,nombre,año,id_productos)
VALUES(2,'suli',2026,2);

INSERT INTO proveedores(id_proveedor,nombre,año,id_productos)
VALUES(3,'suli',2026,1);

SELECT p.nombre,v.nombre
FROM productos p
INNER JOIN proveedores v
ON p.id_productos = v.id_productos;
