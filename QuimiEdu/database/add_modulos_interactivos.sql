USE quimiedu;

INSERT INTO modulos(id, nombre, descripcion, contenido_html)
VALUES
(5, 'Tabla periódica incompleta', 'Juego de arrastrar elementos a huecos según su familia y color.',
'<h2>Objetivo</h2><p>Completa una tabla periódica simplificada arrastrando los elementos al lugar correcto. Los colores representan familias químicas y ayudan a reconocer patrones.</p><h2>Cómo jugar</h2><ul><li>Observa el color del hueco.</li><li>Arrastra una pieza de elemento.</li><li>Suéltala en el espacio correspondiente.</li></ul><p>Al completar la tabla, habrás relacionado elementos con su familia química.</p>'),
(6, 'Ahorcado químico', 'Juego de palabras con preguntas sobre fundamentos, estequiometría, reacciones y soluciones.',
'<h2>Objetivo</h2><p>Responde preguntas de todos los temas descubriendo la palabra clave antes de completar el ahorcado.</p><h2>Cómo jugar</h2><ul><li>Lee la pista química.</li><li>Selecciona letras en el teclado.</li><li>Completa la palabra antes de agotar los intentos.</li></ul><p>Este juego refuerza vocabulario esencial de química.</p>')
ON DUPLICATE KEY UPDATE
nombre = VALUES(nombre),
descripcion = VALUES(descripcion),
contenido_html = VALUES(contenido_html);
