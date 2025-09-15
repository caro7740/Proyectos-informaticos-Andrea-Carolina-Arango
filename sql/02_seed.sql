-- seed.sql (MySQL 8.0+)

-- Selecciono la base de datos donde voy a trabajar
USE proyectos;

--limpieza de tablas (Proyectos o docentes existentes) esto por que ya habia ejecutado antes otros datos
DELETE FROM proyecto;
DELETE FROM docente;

-- Comfirmo los cambios para asegurar la limpieza
COMMIT;

-- inserto docentes
CALL sp_docente_crear('CC3001','Ana Pérez','MSc. Sistemas',1,'Calle 10 #1-10','Planta');
CALL sp_docente_crear('CC3002','Luis Gómez','Ing. Sistemas',4,'Cra 11 #2-11','Cátedra');
CALL sp_docente_crear('CC3003','Carla Ríos','PhD. Computación',7,'Calle 12 #3-12','Planta');
CALL sp_docente_crear('CC3004','Juan Toro','MSc. Datos',10,'Cra 13 #4-13','Cátedra');
CALL sp_docente_crear('CC3005','Marta López','Lic. Matemáticas',13,'Calle 14 #5-14','Planta');
CALL sp_docente_crear('CC3006','Pedro Ramírez','MSc. Software',16,'Cra 15 #6-15','Cátedra');
CALL sp_docente_crear('CC3007','Lucía Hernández','PhD. Educación',19,'Calle 16 #7-16','Planta');
CALL sp_docente_crear('CC3008','Sergio Martínez','Esp. Analítica',22,'Cra 17 #8-17','Cátedra');
CALL sp_docente_crear('CC3009','Elena Vargas','MSc. Estadística',25,'Calle 18 #9-18','Planta');
CALL sp_docente_crear('CC3010','Andrés Castro','Ing. Electrónica',3,'Cra 19 #10-19','Cátedra');
CALL sp_docente_crear('CC3011','Paula Suárez','MSc. Sistemas',6,'Calle 20 #1-20','Planta');
CALL sp_docente_crear('CC3012','Diego Moreno','Ing. Sistemas',9,'Cra 21 #2-21','Cátedra');
CALL sp_docente_crear('CC3013','Sofía Santos','PhD. Computación',12,'Calle 22 #3-22','Planta');
CALL sp_docente_crear('CC3014','Javier León','MSc. Datos',15,'Cra 23 #4-23','Cátedra');
CALL sp_docente_crear('CC3015','Valeria Rodríguez','Lic. Matemáticas',18,'Calle 24 #5-24','Planta');
CALL sp_docente_crear('CC3016','Camilo Salazar','MSc. Software',21,'Cra 25 #6-25','Cátedra');
CALL sp_docente_crear('CC3017','Daniela Acosta','PhD. Educación',24,'Calle 26 #7-26','Planta');
CALL sp_docente_crear('CC3018','Héctor Rojas','Esp. Analítica',2,'Cra 27 #8-27','Cátedra');
CALL sp_docente_crear('CC3019','Nadia Navarro','MSc. Estadística',5,'Calle 28 #9-28','Planta');
CALL sp_docente_crear('CC3020','Felipe Campos','Ing. Electrónica',8,'Cra 29 #10-29','Cátedra');

-- Asigno id de docentes
SET @id_ana     := (SELECT docente_id FROM docente WHERE numero_documento='CC3001');
SET @id_luis    := (SELECT docente_id FROM docente WHERE numero_documento='CC3002');
SET @id_carla   := (SELECT docente_id FROM docente WHERE numero_documento='CC3003');
SET @id_juan    := (SELECT docente_id FROM docente WHERE numero_documento='CC3004');
SET @id_marta   := (SELECT docente_id FROM docente WHERE numero_documento='CC3005');
SET @id_pedro   := (SELECT docente_id FROM docente WHERE numero_documento='CC3006');
SET @id_lucia   := (SELECT docente_id FROM docente WHERE numero_documento='CC3007');
SET @id_sergio  := (SELECT docente_id FROM docente WHERE numero_documento='CC3008');
SET @id_elena   := (SELECT docente_id FROM docente WHERE numero_documento='CC3009');
SET @id_andres  := (SELECT docente_id FROM docente WHERE numero_documento='CC3010');
SET @id_paula   := (SELECT docente_id FROM docente WHERE numero_documento='CC3011');
SET @id_diego   := (SELECT docente_id FROM docente WHERE numero_documento='CC3012');
SET @id_sofia   := (SELECT docente_id FROM docente WHERE numero_documento='CC3013');
SET @id_javier  := (SELECT docente_id FROM docente WHERE numero_documento='CC3014');
SET @id_valeria := (SELECT docente_id FROM docente WHERE numero_documento='CC3015');
SET @id_camilo  := (SELECT docente_id FROM docente WHERE numero_documento='CC3016');
SET @id_daniela := (SELECT docente_id FROM docente WHERE numero_documento='CC3017');
SET @id_hector  := (SELECT docente_id FROM docente WHERE numero_documento='CC3018');
SET @id_nadia   := (SELECT docente_id FROM docente WHERE numero_documento='CC3019');
SET @id_felipe  := (SELECT docente_id FROM docente WHERE numero_documento='CC3020');

-- inserto proyectos
CALL sp_proyecto_crear('Proyecto Académico 01','Innovación educativa','2023-01-29','2023-08-17',32000.00,120,@id_ana);
CALL sp_proyecto_crear('Proyecto Académico 02','Plataforma web universitaria','2023-02-12',NULL,35500.00,130,@id_luis);
CALL sp_proyecto_crear('Proyecto Académico 03','Laboratorio de IA','2023-02-26','2023-09-14',39000.00,140,@id_carla);
CALL sp_proyecto_crear('Proyecto Académico 04','Sistema de datos','2023-03-12',NULL,42500.00,150,@id_juan);
CALL sp_proyecto_crear('Proyecto Académico 05','Métodos de enseñanza','2023-03-26','2023-10-12',46000.00,160,@id_marta);
CALL sp_proyecto_crear('Proyecto Académico 06','App de movilidad','2023-04-09',NULL,49500.00,170,@id_pedro);
CALL sp_proyecto_crear('Proyecto Académico 07','Programa docente','2023-04-23','2023-11-09',53000.00,180,@id_lucia);
CALL sp_proyecto_crear('Proyecto Académico 08','Analítica de datos','2023-05-07',NULL,56500.00,190,@id_sergio);
CALL sp_proyecto_crear('Proyecto Académico 09','Estadística aplicada','2023-05-21','2023-12-07',60000.00,200,@id_elena);
CALL sp_proyecto_crear('Proyecto Académico 10','Robótica educativa','2023-06-04',NULL,63500.00,210,@id_andres);
CALL sp_proyecto_crear('Proyecto Académico 11','Cloud computing','2023-06-18','2024-01-04',67000.00,220,@id_paula);
CALL sp_proyecto_crear('Proyecto Académico 12','Desarrollo web','2023-07-02',NULL,70500.00,230,@id_diego);
CALL sp_proyecto_crear('Proyecto Académico 13','Computación avanzada','2023-07-16','2024-02-01',74000.00,240,@id_sofia);
CALL sp_proyecto_crear('Proyecto Académico 14','Big Data','2023-07-30',NULL,77500.00,250,@id_javier);
CALL sp_proyecto_crear('Proyecto Académico 15','Matemáticas aplicadas','2023-08-13','2024-02-29',81000.00,260,@id_valeria);
CALL sp_proyecto_crear('Proyecto Académico 16','Ingeniería de software','2023-08-27',NULL,84500.00,270,@id_camilo);
CALL sp_proyecto_crear('Proyecto Académico 17','Didáctica de la educación','2023-09-10','2024-03-28',88000.00,280,@id_daniela);
CALL sp_proyecto_crear('Proyecto Académico 18','Minería de datos','2023-09-24',NULL,91500.00,290,@id_hector);
CALL sp_proyecto_crear('Proyecto Académico 19','Modelos estadísticos','2023-10-08','2024-04-26',95000.00,300,@id_nadia);
CALL sp_proyecto_crear('Proyecto Académico 20','Electrónica aplicada','2023-10-22',NULL,98500.00,310,@id_felipe);

-- updates de docentes
CALL sp_docente_actualizar(@id_luis,'CC3002','Luis A. Gómez','MSc. Sistemas',5,'Cra 11 #2-11','Cátedra');
CALL sp_docente_actualizar(@id_carla,'CC3003','Carla M. Ríos','PhD. Computación',8,'Calle 12 #3-12','Planta');

-- elimino docentes con proyectos
DELETE FROM proyecto WHERE docente_id_jefe = @id_andres;
CALL sp_docente_eliminar(@id_andres);

DELETE FROM proyecto WHERE docente_id_jefe = @id_valeria;
CALL sp_docente_eliminar(@id_valeria);