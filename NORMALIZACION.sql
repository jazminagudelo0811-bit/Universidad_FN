DROP DATABASE IF EXISTS universidad;
CREATE DATABASE universidad
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE universidad;

-- 1. Tabla Departamentos (Elimina dependencia transitiva en 3FN)
CREATE TABLE departamentos (
    departamento_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 2. Tabla Estudiantes (Atributos atómicos en 1FN y entidad propia en 2FN)
CREATE TABLE estudiantes (
    estudiante_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 3. Tabla Cursos (Entidad independiente en 2FN)
CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- 4. Tabla Profesores (Entidad independiente en 2FN + FK departamento en 3FN)
CREATE TABLE profesores (
    profesor_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    departamento_id INT NOT NULL,
    CONSTRAINT fk_profesor_departamento
        FOREIGN KEY (departamento_id)
        REFERENCES departamentos(departamento_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Tabla Inscripciones (Relación independiente Estudiante - Curso en 4FN)
CREATE TABLE inscripciones (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    fecha_inscripcion DATE NOT NULL DEFAULT (CURRENT_DATE),
    PRIMARY KEY (estudiante_id, curso_id),
    CONSTRAINT fk_inscripcion_estudiante
        FOREIGN KEY (estudiante_id)
        REFERENCES estudiantes(estudiante_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_inscripcion_curso
        FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Tabla Curso_Profesor (Relación independiente Curso - Profesor en 4FN)
CREATE TABLE curso_profesor (
    curso_id INT NOT NULL,
    profesor_id INT NOT NULL,
    PRIMARY KEY (curso_id, profesor_id),
    CONSTRAINT fk_cp_curso
        FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_cp_profesor
        FOREIGN KEY (profesor_id)
        REFERENCES profesores(profesor_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;