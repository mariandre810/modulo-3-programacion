    CREATE TABLE patojos(
    id_patojo NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER
);

SELECT * FROM patojos;
SELECT * FROM registro_patojo;

CREATE TABLE registro_patojo(
    mensaje VARCHAR2(50),
    fecha DATE
);

CREATE OR REPLACE TRIGGER trg_registro_patojos
AFTER INSERT 
ON patojos
FOR EACH ROW
BEGIN 
    INSERT INTO registro_patojo VALUES(
    'se inserto un dato',
    SYSDATE);
END; 

INSERT INTO patojos(id_patojo,nombre,edad)
VALUES(1,'maria',17);






CREATE OR REPLACE TRIGGER eliminar_registro_patojos
AFTER DELETE
ON patojos
FOR EACH ROW
BEGIN
    INSERT INTO registro_patojo VALUES(
    'se elimino un dato',
    SYSDATE);
END;

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (2,'Josue',18);

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (3,'Martha',18);

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (4,'Oswel',18);

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (5,'Stiven',18);

SELECT * FROM registro_patojo;





CREATE OR REPLACE TRIGGER actualizo_registro_patojos
AFTER UPDATE
ON patojos
FOR EACH ROW
BEGIN
    INSERT INTO registro_patojo VALUES(
    'se actualizó un dato',
    SYSDATE);
END;

SELECT * FROM patojos;
SELECT * FROM registro_patojo;


DELETE FROM  patojos
WHERE id_patojo = 4;

UPDATE patojos
SET nombre= 'Giancarlos'
WHERE id_patojo = 2;

CREATE OR REPLACE TRIGGER trg_validar_edad
BEFORE INSERT
ON patojos
FOR EACH ROW
BEGIN
    IF :NEW.edad IS NULL OR :NEW.edad < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'la edad debe ser mayor o igual a 0'
        );
    END IF;
END;

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (6,'Marcos',-17);

DROP TRIGGER trg_validar_edad;

COMMIT;
select * from patojos;

DROP TRIGGER trg_insertar_nombre;

CREATE OR REPLACE TRIGGER trg_insertar_nombre
BEFORE INSERT
ON patojos
FOR EACH ROW
BEGIN
    IF :NEW.nombre IS NULL THEN
    RAISE_APPLICATION_ERROR(
    -20001,
    'no puede ingresar un dato NULL'
        );
    END IF;
END;

SELECT * FROM patojos;

INSERT INTO patojos(id_patojo,nombre,edad) 
VALUES (7,NULL,25);

CREATE TABLE eliminar(
    mensaje VARCHAR2(50),
    fecha DATE,
    usuario VARCHAR2(50)
);

COMMIT;

CREATE OR REPLACE TRIGGER trg_mostrar_historial
BEFORE DELETE
ON patojos
FOR EACH ROW
BEGIN
    INSERT INTO eliminar 
    VALUES('se elimino el estudiante: ' || :OLD.nombre,
    SYSDATE,
    USER
    );
END;

DELETE FROM patojos
WHERE id_patojo = 2;

SELECT * FROM eliminar;
SELECT * FROM patojos;

COMMIT;