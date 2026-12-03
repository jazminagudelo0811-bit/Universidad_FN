# Normalización de Base de Datos: Universidad (1FN a 4FN)

## Estructura 

* `script_universidad.sql`: Script DDL que crea la base de datos `universidad`, sus 6 tablas normalizadas, claves primarias (`PK`) y claves foráneas (`FK`).
* `diagrama_uml_universidad.mwb`: Modelo Entidad-Relación trabajado en MySQL Workbench.
* `README.md`: Explicación de lo realizado en cada bloque y en cada forma normal.


## Qué se Hizo en Cada Bloque del Script y Forma Normal

### Bloque de Creación de la Base de Datos (`universidad`)
* Se eliminó previamente la base de datos si existía y se creó `universidad` configurada con codificación `utf8mb4` y cotejamiento `utf8mb4_unicode_ci` para soportar caracteres especiales y tildes sin errores.
* Se seleccionó la base de datos con `USE universidad` para crear todas las tablas dentro de ella.

### 1. Primera Forma Normal (1FN) — Atomicidad y Clave Primaria
* Se separaron los nombres completos en campos atómicos (`nombre` y `apellido`) para estudiantes y profesores.
* Se definieron identificadores únicos y claves primarias para evitar registros repetidos y dar identidad clara a cada fila.

### 2. Segunda Forma Normal (2FN) — Eliminación de Dependencias Parciales
* Se extrajeron las entidades independientes en tablas propias (`estudiantes`, `cursos` y `profesores`), asegurando que cada atributo descriptivo dependa por completo de su respectiva clave primaria.

### 3. Tercera Forma Normal (3FN) — Eliminación de Dependencias Transitivas
* **Bloque `departamentos`:** Se creó la tabla catálogo con `departamento_id` (clave primaria autoincremental) y `nombre_departamento` (`NOT NULL UNIQUE`) para no repetir el nombre del departamento en múltiples registros.
* **Bloque `profesores`:** Se añadió `departamento_id` como clave foránea hacia `departamentos` con `ON UPDATE CASCADE` y `ON DELETE RESTRICT`, eliminando la dependencia transitiva y evitando anomalías al actualizar o borrar departamentos.

### 4. Cuarta Forma Normal (4FN) — Eliminación de Dependencias Multivaluadas
* **Bloque `inscripciones`:** Se creó esta tabla asociativa con clave primaria compuesta (`estudiante_id`, `curso_id`) y `fecha_inscripcion`, enlazada a `estudiantes` y `cursos` con actualizaciones y eliminaciones en cascada para registrar qué estudiantes cursan cada materia.
* **Bloque `curso_profesor`:** Se creó esta segunda tabla asociativa con clave primaria compuesta (`curso_id`, `profesor_id`), enlazada a `cursos` y `profesores` en cascada para registrar qué profesores dictan cada curso sin mezclar ni duplicar combinaciones con los estudiantes inscritos.
