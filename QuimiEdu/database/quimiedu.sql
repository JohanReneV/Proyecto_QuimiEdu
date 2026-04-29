DROP DATABASE IF EXISTS quimiedu;
CREATE DATABASE quimiedu CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quimiedu;

CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    usuario VARCHAR(60) NOT NULL UNIQUE,
    password VARCHAR(120) NOT NULL,
    rol_id INT NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

CREATE TABLE modulos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    contenido_html TEXT NOT NULL
);

CREATE TABLE preguntas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    modulo_id INT NOT NULL,
    enunciado TEXT NOT NULL,
    retroalimentacion TEXT,
    FOREIGN KEY (modulo_id) REFERENCES modulos(id) ON DELETE CASCADE
);

CREATE TABLE respuestas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pregunta_id INT NOT NULL,
    texto VARCHAR(255) NOT NULL,
    correcta BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (pregunta_id) REFERENCES preguntas(id) ON DELETE CASCADE
);

CREATE TABLE evaluaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    modulo_id INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (modulo_id) REFERENCES modulos(id) ON DELETE CASCADE
);

CREATE TABLE resultados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    evaluacion_id INT NOT NULL,
    calificacion DECIMAL(4,2) NOT NULL,
    correctas INT NOT NULL,
    total INT NOT NULL,
    FOREIGN KEY (evaluacion_id) REFERENCES evaluaciones(id) ON DELETE CASCADE
);

INSERT INTO roles(nombre) VALUES ('estudiante'), ('docente'), ('admin');

INSERT INTO usuarios(nombre, usuario, password, rol_id) VALUES
('Ana Estudiante', 'estudiante', '1234', 1),
('Carlos Docente', 'docente', '1234', 2),
('Admin QuimiEdu', 'admin', '1234', 3);

INSERT INTO modulos(nombre, descripcion, contenido_html) VALUES
('Fundamentos Químicos', 'Conceptos base: átomo, tabla periódica, enlaces y propiedades.',
'<h2>Descripción</h2><p>Son las bases de la química. Incluyen el concepto de átomo, que es la unidad más pequeña de la materia; la tabla periódica, que organiza los elementos según sus propiedades; los enlaces químicos, que explican cómo se unen los átomos; y las propiedades de las sustancias.</p><h2>Ejemplo interactivo</h2><p>Imagina que tienes átomos como piezas de LEGO:</p><ul><li>2 átomos de hidrógeno (H)</li><li>1 átomo de oxígeno (O)</li></ul><h2>Pregunta al estudiante</h2><p><strong>¿Cómo los unirías para formar agua?</strong></p><h2>Respuesta guiada</h2><p class="guided-reaction">H + H + O → H₂O</p><p>Así entiende cómo los átomos se combinan para formar moléculas.</p>'),
('Estequiometría', 'Cálculo de cantidades en reacciones químicas usando moles y proporciones.',
'<h2>Mol</h2><p>El mol relaciona masa, partículas y cantidad de sustancia. Un mol contiene 6.022 x 10^23 entidades.</p><h2>Balanceo</h2><p>Una ecuación química debe conservar la cantidad de átomos de cada elemento.</p><h2>Relaciones molares</h2><p>Los coeficientes estequiométricos permiten calcular reactivos y productos.</p>'),
('Reacciones Químicas', 'Tipos de reacciones, energía, balanceo y evidencia experimental.',
'<h2>Transformaciones</h2><p>En una reacción se rompen y forman enlaces. Se identifican por cambios de color, gas, precipitado o temperatura.</p><h2>Tipos</h2><p>Síntesis, descomposición, desplazamiento, doble desplazamiento y combustión.</p><h2>Energía</h2><p>Las reacciones pueden ser exotérmicas o endotérmicas.</p>'),
('Soluciones', 'Mezclas homogéneas, concentración, solubilidad y diluciones.',
'<h2>Soluto y solvente</h2><p>Una solución contiene soluto disuelto en un solvente. El agua es un solvente común.</p><h2>Concentración</h2><p>Puede expresarse como molaridad, porcentaje masa/volumen o partes por millón.</p><h2>Dilución</h2><p>Al agregar solvente disminuye la concentración sin cambiar los moles de soluto.</p>'),
('Tabla periódica incompleta', 'Juego de arrastrar elementos a huecos según su familia y color.',
'<h2>Objetivo</h2><p>Completa una tabla periódica simplificada arrastrando los elementos al lugar correcto. Los colores representan familias químicas y ayudan a reconocer patrones.</p><h2>Cómo jugar</h2><ul><li>Observa el color del hueco.</li><li>Arrastra una pieza de elemento.</li><li>Suéltala en el espacio correspondiente.</li></ul><p>Al completar la tabla, habrás relacionado elementos con su familia química.</p>'),
('Ahorcado químico', 'Juego de palabras con preguntas sobre fundamentos, estequiometría, reacciones y soluciones.',
'<h2>Objetivo</h2><p>Responde preguntas de todos los temas descubriendo la palabra clave antes de completar el ahorcado.</p><h2>Cómo jugar</h2><ul><li>Lee la pista química.</li><li>Selecciona letras en el teclado.</li><li>Completa la palabra antes de agotar los intentos.</li></ul><p>Este juego refuerza vocabulario esencial de química.</p>');

INSERT INTO preguntas(modulo_id, enunciado, retroalimentacion) VALUES
(1, '¿Cuál partícula subatómica tiene carga negativa?', 'Los electrones tienen carga negativa y se ubican alrededor del núcleo.'),
(1, '¿Qué representa el número atómico?', 'El número atómico corresponde al número de protones.'),
(1, '¿Qué tipo de enlace comparte electrones?', 'El enlace covalente se forma por compartición de electrones.'),
(2, '¿Qué debe conservarse al balancear una ecuación química?', 'Se conserva la cantidad de átomos de cada elemento.'),
(2, '¿Cuántas partículas hay aproximadamente en un mol?', 'El número de Avogadro es 6.022 x 10^23.'),
(2, 'En 2H2 + O2 -> 2H2O, la relación H2:O2 es:', 'Los coeficientes indican una relación 2:1.'),
(3, 'Una reacción que libera calor se llama:', 'Las reacciones exotérmicas liberan energía al entorno.'),
(3, 'La formación de un precipitado indica:', 'Un precipitado evidencia una transformación química en solución.'),
(3, 'La combustión requiere generalmente:', 'La combustión suele involucrar oxígeno y libera energía.'),
(4, 'En una solución salina, la sal es el:', 'El soluto es la sustancia que se disuelve.'),
(4, 'La molaridad se expresa como:', 'La molaridad son moles de soluto por litro de solución.'),
(4, 'Al diluir una solución, la concentración:', 'La concentración disminuye al aumentar el volumen de solvente.');

INSERT INTO respuestas(pregunta_id, texto, correcta) VALUES
(1, 'Protón', FALSE), (1, 'Electrón', TRUE), (1, 'Neutrón', FALSE), (1, 'Núcleo', FALSE),
(2, 'Número de protones', TRUE), (2, 'Número de neutrones', FALSE), (2, 'Masa molecular', FALSE), (2, 'Volumen atómico', FALSE),
(3, 'Iónico', FALSE), (3, 'Covalente', TRUE), (3, 'Metálico', FALSE), (3, 'Nuclear', FALSE),
(4, 'La masa de los recipientes', FALSE), (4, 'Los átomos de cada elemento', TRUE), (4, 'El color', FALSE), (4, 'La temperatura', FALSE),
(5, '3.14 x 10^8', FALSE), (5, '6.022 x 10^23', TRUE), (5, '9.8', FALSE), (5, '1.66 x 10^-24', FALSE),
(6, '1:1', FALSE), (6, '2:1', TRUE), (6, '1:2', FALSE), (6, '4:1', FALSE),
(7, 'Endotérmica', FALSE), (7, 'Exotérmica', TRUE), (7, 'Neutra', FALSE), (7, 'Isotónica', FALSE),
(8, 'Cambio físico siempre reversible', FALSE), (8, 'Evidencia de reacción química', TRUE), (8, 'Ausencia de soluto', FALSE), (8, 'Evaporación total', FALSE),
(9, 'Oxígeno', TRUE), (9, 'Helio', FALSE), (9, 'Nitrógeno puro', FALSE), (9, 'Agua destilada únicamente', FALSE),
(10, 'Solvente', FALSE), (10, 'Soluto', TRUE), (10, 'Catalizador', FALSE), (10, 'Indicador', FALSE),
(11, 'Moles/Litro', TRUE), (11, 'Gramos/Segundo', FALSE), (11, 'Litros/Molécula', FALSE), (11, 'Newtons/Metro', FALSE),
(12, 'Aumenta', FALSE), (12, 'Disminuye', TRUE), (12, 'Siempre se duplica', FALSE), (12, 'Desaparece el soluto', FALSE);
