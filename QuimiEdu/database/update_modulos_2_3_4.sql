USE quimiedu;

UPDATE modulos
SET contenido_html = '<h2>Definición</h2><p>Es la rama de la química que permite calcular las cantidades de reactivos y productos en una reacción química utilizando relaciones de moles.</p><h2>Ejemplo</h2><p><strong>Reacción:</strong></p><p class="guided-reaction">2H₂ + O₂ → 2H₂O</p><p>Si tienes 4 moles de H₂:</p><ul><li>Relación: 2 mol H₂ → 2 mol H₂O</li><li>Entonces: 4 mol H₂ → 4 mol H₂O</li></ul><p><strong>Resultado:</strong> se producen 4 moles de agua.</p>'
WHERE id = 2;

UPDATE modulos
SET contenido_html = '<h2>Definición</h2><p>Son procesos donde una o más sustancias se transforman en otras mediante la reorganización de átomos, implicando cambios de energía.</p><h2>Tipos comunes</h2><ul><li><strong>Síntesis:</strong> A + B → AB</li><li><strong>Descomposición:</strong> AB → A + B</li><li><strong>Sustitución:</strong> A + BC → AC + B</li><li><strong>Combustión</strong></li></ul><h2>Ejemplo</h2><p>Combustión del metano:</p><p class="guided-reaction">CH₄ + 2O₂ → CO₂ + 2H₂O</p><p>Aquí se libera energía, por eso es una reacción exotérmica.</p>'
WHERE id = 3;

UPDATE modulos
SET contenido_html = '<h2>Definición</h2><p>Son mezclas homogéneas formadas por un soluto, que es lo que se disuelve, y un solvente, que es el medio que disuelve.</p><h2>Conceptos clave</h2><ul><li><strong>Concentración:</strong> cantidad de soluto en una solución.</li><li><strong>Solubilidad:</strong> máxima cantidad que se puede disolver.</li><li><strong>Dilución:</strong> reducir la concentración agregando solvente.</li></ul><h2>Ejemplo</h2><p>Si disuelves 10 g de sal en 100 mL de agua, tienes una solución salina.</p><p>Si agregas más agua, diluyes la solución.</p>'
WHERE id = 4;
