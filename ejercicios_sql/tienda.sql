CREATE TABLE tienda(
    id_tienda NUMBER,
    nombre VARCHAR2(50),
    precio NUMBER,
    fecha_de_vencimiento DATE
);

CREATE TABLE productos_vencidos(
    id_tienda NUMBER,
    nombre VARCHAR2(50),
    precio NUMBER,
    fecha_de_vencimiento DATE,
    fecha_de_registro DATE,
    mensaje VARCHAR2(50)
);


DROP TABLE tienda;
DROP TABLE productos_vencidos;

CREATE OR REPLACE TRIGGER trg_ingresar_producto
BEFORE INSERT
ON tienda
FOR EACH ROW
BEGIN
    
    ---validar si el producto esta vencido o no
    IF :NEW.fecha_de_vencimiento <  SYSDATE  THEN
     --empujar datos ala tabla de productos_vencidos
     INSERT INTO productos_vencidos
     (
                    id_tienda,
                    nombre,
                    precio,
                    fecha_de_vencimiento,
                    fecha_de_registro,
                    mensaje
     )
     
     VALUES (
            :NEW.id_tienda,
            :NEW.nombre,
            :NEW.precio,
            :NEW.fecha_de_vencimiento,
            SYSDATE,
            'El producto ya no es apto para la venta'
        );
    END IF;
END;

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (1,'Frijol',10, TO_DATE('01/02/2024' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (2, 'Yogurt' , 33 , TO_DATE('15/06/2023' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (3,'Azúcar',7, TO_DATE('20/02/2025' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (4,'Cereal',13.50, TO_DATE('17/02/2024' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (5,'Leche',10, TO_DATE('09/08/2024' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (6,'Mayonesa',8, TO_DATE('20/05/2025' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (7,'Arroz',12, TO_DATE('15/07/2023' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (8,'Uvas',20, TO_DATE('01/02/2026' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (9,'Tortrix',6, TO_DATE('07/03/2024' , 'DD/MM/YYYY'));

INSERT INTO tienda(id_tienda,nombre,precio,fecha_de_vencimiento) 
VALUES (10,'MOsh',9, TO_DATE('01/02/2024' , 'DD/MM/YYYY'));


SELECT * FROM tienda;
SELECT * FROM productos_vencidos;

COMMIT;