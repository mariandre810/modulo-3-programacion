CREATE TABLE bancos(
    id_bancos NUMBER PRIMARY KEY,
    nombre_de_banco VARCHAR2(50),
    año NUMBER
);

CREATE TABLE cuentas(
    id_cuenta NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    numero_de_cuenta NUMBER,
    id_bancos NUMBER,
    FOREIGN KEY(id_bancos) REFERENCES bancos(id_bancos)
);

SELECT * FROM bancos;

INSERT INTO bancos(id_bancos,nombre_de_banco,año) 
VALUES (1,'banrural',2026);

INSERT INTO bancos(id_bancos,nombre_de_banco,año) 
VALUES (2,'BANTRAB',2026);

INSERT INTO bancos(id_bancos,nombre_de_banco,año) 
VALUES (3,'BAM',2026);

SELECT * FROM cuentas;

INSERT INTO cuentas(id_cuenta,nombre,numero_de_cuenta,id_bancos) 
VALUES (1,'Ramon',532417,1);

INSERT INTO cuentas(id_cuenta,nombre,numero_de_cuenta,id_bancos) 
VALUES (2,'Maria',532417,2);

INSERT INTO cuentas(id_cuenta,nombre,numero_de_cuenta,id_bancos) 
VALUES (3,'Jeyson',NULL,3);

SELECT b.nombre_de_banco,c.numero_de_cuenta
FROM cuentas c
RIGHT JOIN bancos b
ON c.id_bancos = b.id_bancos;

CREATE TABLE tiendas(
    id_tienda NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    año NUMBER
);

CREATE TABLE produc(
    id_produc NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    precio NUMBER,
    id_tienda NUMBER,
    FOREIGN KEY (id_tienda) REFERENCES tiendas(id_tienda)
);

SELECT * FROM tiendas;

INSERT INTO tiendas(id_tienda,nombre,año)
VALUES (1,'mey',2024);

INSERT INTO tiendas(id_tienda,nombre,año)
VALUES (2,'maynor',2024);

INSERT INTO tiendas(id_tienda,nombre,año)
VALUES (3,'mafer',2024);

SELECT * FROM produc;

INSERT INTO produc(id_produc,nombre,precio,id_tienda) 
VALUES (1,'sal',1,3);

INSERT INTO produc(id_produc,nombre,precio,id_tienda) 
VALUES (2,NULL,4,2);

INSERT INTO produc(id_produc,nombre,precio,id_tienda) 
VALUES (3,NULL,1,1);

SELECT t.nombre,p.nombre
FROM tiendas t
RIGHT JOIN produc p
ON t.id_tienda = p.id_produc;


CREATE TABLE medicos(
    id_medico NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
   edad NUMBER
);

CREATE TABLE pacientes(
    id_paciente NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER,
    id_medico NUMBER,
    FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

SELECT * FROM medicos;

INSERT INTO medicos(id_medico,nombre,edad)
VALUES (1,'mey',35);

INSERT INTO medicos(id_medico,nombre,edad)
VALUES (2,'maynor',36);

INSERT INTO medicos(id_medico,nombre,edad)
VALUES (3,'mafer',37);

SELECT * FROM pacientes;

INSERT INTO pacientes(id_paciente,nombre,edad,id_medico) 
VALUES (1,'simon',1,3);

INSERT INTO pacientes(id_paciente,nombre,edad,id_medico) 
VALUES (2,NULL,4,2);

INSERT INTO pacientes(id_paciente,nombre,edad,id_medico) 
VALUES (3,NULL,8,1);

SELECT m.nombre,p.nombre
FROM medicos m
RIGHT JOIN pacientes p
ON m.id_medico = p.id_paciente;


COMMIT;