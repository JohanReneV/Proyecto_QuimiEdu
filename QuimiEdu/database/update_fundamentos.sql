USE quimiedu;

UPDATE modulos
SET contenido_html = '<h2>Descripción</h2><p>Son las bases de la química. Incluyen el concepto de átomo, que es la unidad más pequeña de la materia; la tabla periódica, que organiza los elementos según sus propiedades; los enlaces químicos, que explican cómo se unen los átomos; y las propiedades de las sustancias.</p><h2>Ejemplo interactivo</h2><p>Imagina que tienes átomos como piezas de LEGO:</p><ul><li>2 átomos de hidrógeno (H)</li><li>1 átomo de oxígeno (O)</li></ul><h2>Pregunta al estudiante</h2><p><strong>¿Cómo los unirías para formar agua?</strong></p><h2>Respuesta guiada</h2><p class="guided-reaction">H + H + O → H₂O</p><p>Así entiende cómo los átomos se combinan para formar moléculas.</p>'
WHERE id = 1;
