CREATE TABLE customs(
    id_customs NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER
);

CREATE TABLE carro(
    id_carro NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    año NUMBER,
    id_customs NUMBER,
    FOREIGN KEY (id_customs) REFERENCES customs(id_customs)
);

SELECT * FROM customs;

INSERT INTO customs(id_customs,nombre,edad)
VALUES (1,'Jorge',17);

INSERT INTO customs(id_customs,nombre,edad)
VALUES (2,'Dadiv',18);

INSERT INTO customs(id_customs,nombre,edad)
VALUES (3,NULL,19);

SELECT * FROM carro;

INSERT INTO carro(id_carro,nombre,año,id_customs) 
VALUES (1,'Ford',2026,1);

INSERT INTO carro(id_carro,nombre,año,id_customs) 
VALUES (2,'BMW',2026,2);

INSERT INTO carro(id_carro,nombre,año,id_customs) 
VALUES (3,NULL,2026,3);

SELECT c.nombre,r.nombre
FROM customs c
FULL OUTER JOIN carro r
ON c.id_customs = r.id_customs;


COMMIT;