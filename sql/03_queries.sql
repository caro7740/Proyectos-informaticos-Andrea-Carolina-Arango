-- queries.sql (MySQL 8.0+)

-- Selecciono la base de datos sobre la que voy a trabajar
USE proyectos;

--Proyectos y su docente jefe 
SELECT p.proyecto_id, p.nombre AS proyecto, d.nombres AS docente_jefe
FROM proyecto p
JOIN docente d ON d.docente_id = p.docente_id_jefe;

--Promedio de presupuesto por docente (UDF)
SELECT d.docente_id, d.nombres, fn_promedio_presupuesto_por_docente(d.docente_id) AS promedio_presupuesto
FROM docente d;

--Verificar trigger UPDATE
SELECT * FROM copia_actualizados_docente ORDER BY auditoria_id DESC LIMIT 10;

--Verificar trigger DELETE
SELECT * FROM copia_eliminados_docente ORDER BY auditoria_id DESC LIMIT 10;

--Validar CHECKs de la tabla proyecto
SELECT proyecto_id, nombre, fecha_inicial, fecha_final, presupuesto, horas
FROM proyecto
WHERE (fecha_final IS NULL OR fecha_final >= fecha_inicial)
  AND presupuesto >= 0 AND horas >= 0;