/* ============================
   BASE DE DATOS RECLUTAMIENTO
   ============================ */
DROP DATABASE IF EXISTS reclutamiento;
CREATE DATABASE reclutamiento;
USE reclutamiento;

/* ============================
   TABLA colaborador
   ============================ */
CREATE TABLE colaborador (
  id_col INT PRIMARY KEY,
  nom_col VARCHAR(100),
  lugar_res VARCHAR(100),
  emp_ant VARCHAR(100)
);

/* ============================
   TABLA fecha_de_ingreso
   ============================ */
CREATE TABLE fecha_de_ingreso (
  id_ing INT PRIMARY KEY,
  id_col INT,
  fec_ing DATE,
  seniority VARCHAR(50),
  FOREIGN KEY (id_col) REFERENCES colaborador(id_col)
);

/* ============================
   TABLA asignacion_area
   ============================ */
CREATE TABLE asignacion_area (
  id_asig INT PRIMARY KEY,
  id_col INT,
  area VARCHAR(50),
  lider VARCHAR(50),
  FOREIGN KEY (id_col) REFERENCES colaborador(id_col)
);

/* ============================
   TABLA modalidad_trabajo
   ============================ */
CREATE TABLE modalidad_trabajo (
  id_mod INT PRIMARY KEY,
  id_col INT,
  modalidad VARCHAR(30),
  FOREIGN KEY (id_col) REFERENCES colaborador(id_col)
);

/* ============================
   TABLA evaluacion_ingreso
   ============================ */
CREATE TABLE evaluacion_ingreso (
  id_eval INT PRIMARY KEY,
  id_col INT,
  resultado VARCHAR(30),
  observaciones VARCHAR(255),
  FOREIGN KEY (id_col) REFERENCES colaborador(id_col)
);

/* ============================
   TABLA historial_reclutamiento
   ============================ */
CREATE TABLE historial_reclutamiento (
  id_hist INT PRIMARY KEY,
  id_col INT,
  fuente VARCHAR(50),
  FOREIGN KEY (id_col) REFERENCES colaborador(id_col)
);

/* ============================
   INSERT 100 COLABORADORES
   ============================ */
INSERT INTO colaborador (id_col, nom_col, lugar_res, emp_ant) VALUES
(1,'Juan Pérez','Buenos Aires','Globant'),
(2,'María Gómez','Córdoba','Accenture'),
(3,'Lucas Fernández','Rosario','Mercado Libre'),
(4,'Ana Torres','La Plata','IBM'),
(5,'Sofía Ruiz','Mendoza','EY'),
(6,'Carlos Díaz','Salta','Deloitte'),
(7,'Laura López','Neuquén','Globant'),
(8,'Martín Suárez','Mar del Plata','Accenture'),
(9,'Valentina Castro','San Juan','IBM'),
(10,'Diego Romero','Tucumán','Mercado Libre'),
(11,'Camila Rojas','Buenos Aires','EY'),
(12,'Nicolás Herrera','Córdoba','Globant'),
(13,'Florencia Molina','Rosario','Accenture'),
(14,'Pablo Giménez','Santa Fe','IBM'),
(15,'Julieta Navarro','Mendoza','Deloitte'),
(16,'Sebastián Vega','Buenos Aires','Globant'),
(17,'Agustina Paz','Córdoba','Mercado Libre'),
(18,'Franco Medina','La Plata','Accenture'),
(19,'Carolina Soto','Salta','IBM'),
(20,'Tomás Acuña','Neuquén','EY'),
(21,'Lucía Campos','Buenos Aires','Globant'),
(22,'Matías Peralta','Córdoba','Accenture'),
(23,'Paula Benítez','Rosario','Mercado Libre'),
(24,'Ignacio Funes','Mendoza','IBM'),
(25,'Natalia Crespo','La Plata','Deloitte'),
(26,'Bruno Rinaldi','Buenos Aires','Globant'),
(27,'Micaela Ortiz','Córdoba','Accenture'),
(28,'Federico Luna','Rosario','IBM'),
(29,'Rocío Vera','Salta','EY'),
(30,'Joaquín Paredes','Neuquén','Mercado Libre'),
(31,'Noelia Cabrera','Buenos Aires','Globant'),
(32,'Ezequiel Ramos','Córdoba','Accenture'),
(33,'Milagros Ibarra','Rosario','IBM'),
(34,'Hernán Quiroga','Mendoza','EY'),
(35,'Abril Sosa','La Plata','Deloitte'),
(36,'Leandro Muñoz','Buenos Aires','Globant'),
(37,'Belén Correa','Córdoba','Mercado Libre'),
(38,'Gonzalo Ferrer','Rosario','Accenture'),
(39,'Cecilia Álvarez','Salta','IBM'),
(40,'Ramiro Bustos','Neuquén','EY'),
(41,'Daniela Rey','Buenos Aires','Globant'),
(42,'Iván Toledo','Córdoba','Accenture'),
(43,'Melina Costa','Rosario','Mercado Libre'),
(44,'Facundo Arias','Mendoza','IBM'),
(45,'Victoria Núñez','La Plata','Deloitte'),
(46,'Marcos Ledesma','Buenos Aires','Globant'),
(47,'Josefina Gil','Córdoba','Accenture'),
(48,'Alan Ponce','Rosario','IBM'),
(49,'Candela Prieto','Salta','EY'),
(50,'Emiliano Ríos','Neuquén','Mercado Libre'),
(51,'Ailén Bravo','Buenos Aires','Globant'),
(52,'Santiago Robles','Córdoba','Accenture'),
(53,'Rafael Méndez','Rosario','IBM'),
(54,'Lourdes Silva','Mendoza','EY'),
(55,'Kevin Ocampo','La Plata','Deloitte'),
(56,'Romina Escobar','Buenos Aires','Globant'),
(57,'Cristian Valdez','Córdoba','Mercado Libre'),
(58,'Tamara Puga','Rosario','Accenture'),
(59,'Esteban Lucero','Salta','IBM'),
(60,'Mariana Godoy','Neuquén','EY'),
(61,'Agustín Moya','Buenos Aires','Globant'),
(62,'Pilar Farías','Córdoba','Accenture'),
(63,'Guido Santillán','Rosario','Mercado Libre'),
(64,'Lorena Vázquez','Mendoza','IBM'),
(65,'Matías Andrada','La Plata','Deloitte'),
(66,'Natalia Roldán','Buenos Aires','Globant'),
(67,'Oscar Benegas','Córdoba','Accenture'),
(68,'Vanesa Bianchi','Rosario','IBM'),
(69,'Sergio Falcón','Salta','EY'),
(70,'María Solis','Neuquén','Mercado Libre'),
(71,'Federica Núñez','Buenos Aires','Globant'),
(72,'Hugo Villalba','Córdoba','Accenture'),
(73,'Paola Ricci','Rosario','IBM'),
(74,'Ricardo Amaya','Mendoza','EY'),
(75,'Carla Pereyra','La Plata','Deloitte'),
(76,'Adrián Tapia','Buenos Aires','Globant'),
(77,'Cintia Olmos','Córdoba','Mercado Libre'),
(78,'Rodrigo Lamas','Rosario','Accenture'),
(79,'Silvina Rocha','Salta','IBM'),
(80,'Pablo Molina','Neuquén','EY'),
(81,'Natalia Iriarte','Buenos Aires','Globant'),
(82,'Leonardo Rivas','Córdoba','Accenture'),
(83,'Malena Duarte','Rosario','IBM'),
(84,'Andrés Cordero','Mendoza','EY'),
(85,'Jimena Arce','La Plata','Deloitte'),
(86,'Fernando Maidana','Buenos Aires','Globant'),
(87,'Daniela Ponce','Córdoba','Mercado Libre'),
(88,'Mauricio Kahn','Rosario','Accenture'),
(89,'Verónica Ratti','Salta','IBM'),
(90,'Juan Cruz Paz','Neuquén','EY'),
(91,'Florencia Gentile','Buenos Aires','Globant'),
(92,'Bruno Calvo','Córdoba','Accenture'),
(93,'Ariana Lescano','Rosario','IBM'),
(94,'Gustavo Peñalva','Mendoza','EY'),
(95,'Camila Monti','La Plata','Deloitte'),
(96,'Matías Figueroa','Buenos Aires','Globant'),
(97,'Sabrina Loyola','Córdoba','Mercado Libre'),
(98,'Néstor Ibáñez','Rosario','Accenture'),
(99,'Lorena Sampayo','Salta','IBM'),
(100,'Julián Ferreyra','Neuquén','EY');

/* ============================
   INSERTS AUTOMÁTICOS RELACIONADOS
   ============================ */

/* tabla: fecha_de_ingreso */
INSERT INTO fecha_de_ingreso (id_ing, id_col, fec_ing, seniority)
SELECT id_col, id_col,
       DATE_ADD('2022-01-01', INTERVAL id_col DAY),
       CASE
         WHEN id_col % 3 = 0 THEN 'Senior'
         WHEN id_col % 3 = 1 THEN 'Junior'
         ELSE 'Semi Senior'
       END
FROM colaborador;

/* tabla: asignacion_area */
INSERT INTO asignacion_area (id_asig, id_col, area, lider)
SELECT id_col, id_col,
       CASE
         WHEN id_col % 4 = 0 THEN 'IT'
         WHEN id_col % 4 = 1 THEN 'RRHH'
         WHEN id_col % 4 = 2 THEN 'Finanzas'
         ELSE 'Marketing'
       END,
       CASE
         WHEN id_col % 5 = 0 THEN 'Ana Pérez'
         WHEN id_col % 5 = 1 THEN 'Carlos Gómez'
         WHEN id_col % 5 = 2 THEN 'Lucía Fernández'
         WHEN id_col % 5 = 3 THEN 'Martín López'
         ELSE 'Sofía Torres'
       END
FROM colaborador;

/* tabla: modalidad_trabajo */
INSERT INTO modalidad_trabajo (id_mod, id_col, modalidad)
SELECT id_col, id_col,
       CASE
         WHEN id_col % 3 = 0 THEN 'Remoto'
         WHEN id_col % 3 = 1 THEN 'Híbrido'
         ELSE 'Presencial'
       END
FROM colaborador;

/* tabla: evaluacion_ingreso */
INSERT INTO evaluacion_ingreso (id_eval, id_col, resultado, observaciones)
SELECT id_col, id_col,
       CASE
         WHEN id_col % 4 = 0 THEN 'Observado'
         ELSE 'Aprobado'
       END,
       'Evaluación inicial satisfactoria'
FROM colaborador;

/* tabla: historial_reclutamiento */
INSERT INTO historial_reclutamiento (id_hist, id_col, fuente)
SELECT id_col, id_col,
       CASE
         WHEN id_col % 4 = 0 THEN 'LinkedIn'
         WHEN id_col % 4 = 1 THEN 'Referido'
         WHEN id_col % 4 = 2 THEN 'Consultora'
         ELSE 'Búsqueda interna'
       END
FROM colaborador;

/* ============================
   VISTAS
   ============================ */
CREATE OR REPLACE VIEW vista_colaboradores_completa AS
SELECT 
    c.nom_col,
    c.id_col,
    f.fec_ing AS fecha_ingreso,
    f.seniority,
    a.area,
    a.lider,
    m.modalidad,
    e.resultado,
    e.observaciones,
    h.fuente
FROM colaborador c
JOIN fecha_de_ingreso f ON c.id_col = f.id_col
JOIN asignacion_area a ON c.id_col = a.id_col
JOIN modalidad_trabajo m ON c.id_col = m.id_col
JOIN evaluacion_ingreso e ON c.id_col = e.id_col
JOIN historial_reclutamiento h ON c.id_col = h.id_col;

CREATE OR REPLACE VIEW vista_cantidad_por_area AS
SELECT area, COUNT(*) AS cantidad
FROM asignacion_area
GROUP BY area;

/* ============================
   FUNCIONES
   ============================ */
DELIMITER //
CREATE FUNCTION calcular_antiguedad(fecha DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, fecha, CURDATE());
END //
DELIMITER ;

/* ============================
   STORED PROCEDURES
   ============================ */
DELIMITER //
CREATE PROCEDURE insertar_colaborador(
    IN p_id INT,
    IN p_nombre VARCHAR(100),
    IN p_lugar VARCHAR(100),
    IN p_emp_ant VARCHAR(100)
)
BEGIN
    INSERT INTO colaborador (id_col, nom_col, lugar_res, emp_ant)
    VALUES (p_id, p_nombre, p_lugar, p_emp_ant);
END //
CREATE PROCEDURE colaboradores_por_area(IN p_area VARCHAR(50))
BEGIN
    SELECT c.nom_col, a.area, a.lider
    FROM colaborador c
    JOIN asignacion_area a ON c.id_col = a.id_col
    WHERE a.area = p_area;
END //
DELIMITER ;

/* ============================
   TRIGGERS
   ============================ */
DELIMITER //
CREATE TRIGGER validar_fecha_ingreso
BEFORE INSERT ON fecha_de_ingreso
FOR EACH ROW
BEGIN
    IF NEW.fec_ing > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La fecha de ingreso no puede ser futura';
    END IF;
END //
CREATE TABLE IF NOT EXISTS auditoria_colaborador (
    id_aud INT AUTO_INCREMENT PRIMARY KEY,
    id_col INT,
    fecha DATETIME,
    accion VARCHAR(50)
);
CREATE TRIGGER auditoria_insert_colaborador
AFTER INSERT ON colaborador
FOR EACH ROW
BEGIN
    INSERT INTO auditoria_colaborador(id_col, fecha, accion)
    VALUES (NEW.id_col, NOW(), 'Nuevo colaborador insertado');
END //
DELIMITER ;

/* ============================
   EJEMPLO DE USO DE FUNCION
   ============================ */
SELECT 
    c.nom_col AS nombre_colaborador,
    f.fec_ing AS fecha_ingreso,
    calcular_antiguedad(f.fec_ing) AS antiguedad_en_años,
    a.area,
    a.lider,
    m.modalidad
FROM colaborador c
JOIN fecha_de_ingreso f ON c.id_col = f.id_col
JOIN asignacion_area a ON c.id_col = a.id_col
JOIN modalidad_trabajo m ON c.id_col = m.id_col
ORDER BY antiguedad_en_años DESC;