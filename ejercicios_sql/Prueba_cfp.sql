CREATE TABLE administracion (
    id_administracion NUMBER , PRIMARY KEY,
    nombre VARCHAR2(50),
    edad NUMBER , 
    fecha_de_cumpleaños DATE ,
    salario NUMBER ,
    ocupacion VARCHAR2(100)
);

CREATE TABLE profesores (
    id_profesores NUMBER , PRIMARY KEY ,
    nombre_completo VARCHAR2(50),
    edad NUMBER,
    fecha_de_cumpleaños DATE ,
    salario NUMBER ,
    talleres VARCHAR2(50),
    id_administracion NUMBER , FOREIGN KEY (id_administracion) REFERENCES administracion (id_administracion)
);

CREATE TABLE talleres (
    id_taller NUMBER ,
    nombre_taller VARCHAR2(50),
    duracion VARCHAR2(50),
    horas NUMBER ,
    id_profesores NUMBER , FOREIGN KEY (id_profesores) REFERENCES profesores (id_profesores)
);

CREATE TABLE alumnos_Salesianos (
    id_alumnos NUMBER ,
    nombre_alumno VARCHAR2(50), PRIMARY KEY ,
    edad NUMBER , 
    fecha_de_cumpleaños DATE ,
    direccion VARCHAR2(50),
    numero_telefonico NUMBER ,
    taller VARCHAR2(50),
    becado VARCHAR2(50),
    mensualidad VARCHAR2(50) ,
    id_profesores NUMBER , FOREIGN KEY (id_profesores) REFERENCES profesores (id_profesores)
);

COMMIT;