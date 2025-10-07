USE musicjac;

CREATE TABLE USUARIOS (
    id_usuario INT PRIMARY KEY,
    Nombre VARCHAR(255),
    Email VARCHAR(255),
    pais VARCHAR(255),
    sexo VARCHAR(255),
    fecha_registro DATE
);

CREATE TABLE ARTISTAS (
    id_artista INT PRIMARY KEY,
    nombre_artista VARCHAR(255),
    id_genero INT,
    FOREIGN KEY (id_genero) REFERENCES GENERO(id_genero)
);

CREATE TABLE GENERO (
    id_genero INT PRIMARY KEY,
    nombre_genero VARCHAR(255)
);

CREATE TABLE ESCUCHA (
    id_escucha INT PRIMARY KEY,
    id_usuario INT,
    id_artista INT,
    id_genero INT,
    minutos INT,
    fecha_escucha DATE,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
    FOREIGN KEY (id_artista) REFERENCES ARTISTAS(id_artista),
    FOREIGN KEY (id_genero) REFERENCES GENERO(id_genero)
);

CREATE TABLE BENEFICIO (
    id_beneficio INT PRIMARY KEY,
    tipo_beneficio VARCHAR(255),
    descripcion TEXT
);

CREATE TABLE USUARIO_BENEFICIO (
    id_usuario INT,
    id_beneficio INT,
    fecha_asignacion DATE,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
    FOREIGN KEY (id_beneficio) REFERENCES BENEFICIO(id_beneficio)
);

CREATE TABLE SEGUIR (
    id_seguir INT PRIMARY KEY,
    id_usuario INT,
    id_artista INT,
    renovar_seguir BOOLEAN,
    clave VARCHAR(255),
    anulado BOOLEAN,
    FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario),
    FOREIGN KEY (id_artista) REFERENCES ARTISTAS(id_artista)
);
