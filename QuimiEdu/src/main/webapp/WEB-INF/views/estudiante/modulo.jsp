<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title">
    <div>
        <h1>${modulo.nombre}</h1>
        <p>${modulo.descripcion}</p>
    </div>
    <c:if test="${modulo.id <= 4}">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/evaluacion?moduloId=${modulo.id}">¿Qué tanto sabes?</a>
    </c:if>
</div>
<c:if test="${modulo.id <= 4}">
<div class="learning-layout">
    <div>
        <section class="professor-panel" data-module="${modulo.id}">
            <div class="professor-character" aria-hidden="true">
                <span class="prof-head">
                    <i class="eye left"></i>
                    <i class="eye right"></i>
                    <i class="smile"></i>
                </span>
                <span class="prof-body"></span>
                <span class="prof-arm"></span>
                <span class="prof-pointer"></span>
            </div>
            <div class="speech-bubble">
                <span class="teacher-label">Profesor QuimiEdu</span>
                <p id="professor-message">Preparando explicación...</p>
            </div>
        </section>
        <article class="content-panel">${modulo.contenidoHtml}</article>
    </div>
    <div>
        <section class="simulation-panel module-${modulo.id}">
            <c:choose>
                <c:when test="${modulo.id == 1}">
                    <div class="atom-assembler" id="atom-assembler">
                        <div class="assembler-topbar" id="assembler-status">Arrastra los átomos y únelos.</div>
                        <div class="assembly-zone" id="assembly-zone">
                            <span class="zone-label">Zona de Ensamble</span>
                            <div class="bond-guide bond-left"></div>
                            <div class="bond-guide bond-right"></div>
                        </div>
                        <div class="periodic-dock">
                            <button class="periodic-atom atom-h" type="button" onclick="spawnAssemblerAtom('H')"><strong>H</strong><span>Hidrógeno</span></button>
                            <button class="periodic-atom atom-o" type="button" onclick="spawnAssemblerAtom('O')"><strong>O</strong><span>Oxígeno</span></button>
                            <button class="periodic-atom atom-c" type="button" onclick="spawnAssemblerAtom('C')"><strong>C</strong><span>Carbono</span></button>
                        </div>
                        <button class="btn btn-outline-secondary assembler-reset" type="button" onclick="resetAssembler()">Reiniciar</button>
                    </div>
                </c:when>
                <c:when test="${modulo.id == 2}">
                    <div class="stoich-sim edu-sim">
                        <h2>Calculadora Estequiométrica</h2>
                        <label class="form-label">Reacción balanceada</label>
                        <input class="form-control" id="stoich-equation" value="2H2 + O2 -> 2H2O">
                        <div class="sim-row">
                            <div>
                                <label class="form-label">Reactivo base</label>
                                <select class="form-select" id="stoich-reactant"></select>
                            </div>
                            <div>
                                <label class="form-label">Cantidad en moles</label>
                                <input class="form-control" id="stoich-moles" type="number" min="0" step="0.1" value="4">
                            </div>
                        </div>
                        <button class="btn btn-primary" type="button" onclick="calculateStoich()">Calcular productos</button>
                        <div id="stoich-feedback" class="sim-feedback">Ingresa una ecuación con flecha -> y coeficientes.</div>
                        <table class="table sim-table">
                            <thead><tr><th>Sustancia</th><th>Coeficiente</th><th>Moles calculados</th></tr></thead>
                            <tbody id="stoich-table"></tbody>
                        </table>
                        <div id="stoich-bars" class="bar-chart"></div>
                    </div>
                </c:when>
                <c:when test="${modulo.id == 3}">
                    <div class="reaction-sim edu-sim">
                        <h2>Laboratorio de Reacciones</h2>
                        <label class="form-label">Tipo de reacción</label>
                        <select class="form-select" id="reaction-type" onchange="loadReactionSim()">
                            <option value="sintesis">Síntesis</option>
                            <option value="descomposicion">Descomposición</option>
                            <option value="combustion">Combustión</option>
                        </select>
                        <div class="reaction-stage" id="reaction-stage"></div>
                        <div class="sim-row">
                            <div>
                                <label class="form-label">Coeficiente 1</label>
                                <input class="form-control" id="coef-a" type="number" min="1" value="1">
                            </div>
                            <div>
                                <label class="form-label">Coeficiente 2</label>
                                <input class="form-control" id="coef-b" type="number" min="1" value="1">
                            </div>
                            <div>
                                <label class="form-label">Producto</label>
                                <input class="form-control" id="coef-c" type="number" min="1" value="1">
                            </div>
                        </div>
                        <button class="btn btn-primary" type="button" onclick="checkReactionBalance()">Validar balanceo</button>
                        <div class="energy-meter"><span id="energy-fill"></span></div>
                        <div id="reaction-feedback" class="sim-feedback">Ajusta coeficientes y observa la energía.</div>
                    </div>
                </c:when>
                <c:when test="${modulo.id == 4}">
                    <div class="solution-sim edu-sim">
                        <h2>Mezclador de Soluciones</h2>
                        <div class="sim-row">
                            <div>
                                <label class="form-label">Soluto</label>
                                <select class="form-select" id="solute" onchange="updateSolutionSim()">
                                    <option value="sal">Sal</option>
                                    <option value="azucar">Azúcar</option>
                                </select>
                            </div>
                            <div>
                                <label class="form-label">Solvente</label>
                                <select class="form-select" id="solvent" onchange="updateSolutionSim()">
                                    <option value="agua">Agua</option>
                                </select>
                            </div>
                        </div>
                        <label class="form-label">Soluto: <strong id="solute-value">10</strong> g</label>
                        <input class="form-range" id="solute-grams" type="range" min="0" max="80" value="10" oninput="updateSolutionSim()">
                        <label class="form-label">Solvente: <strong id="solvent-value">100</strong> mL</label>
                        <input class="form-range" id="solvent-ml" type="range" min="50" max="500" value="100" oninput="updateSolutionSim()">
                        <div class="beaker-sim" id="solution-beaker"><span></span></div>
                        <div id="solution-feedback" class="sim-feedback"></div>
                        <div id="solution-bars" class="bar-chart"></div>
                    </div>
                </c:when>
                <c:otherwise>
                    <h2>Simulación básica</h2>
                    <div class="sim-box" data-module="${modulo.id}">
                        <div id="sim-stage" class="sim-stage" aria-hidden="true">
                            <span class="particle p1"></span>
                            <span class="particle p2"></span>
                            <span class="particle p3"></span>
                            <span class="particle p4"></span>
                            <span class="beaker-liquid"></span>
                        </div>
                        <div id="sim-output" class="sim-output">Ajusta los controles para observar el comportamiento químico.</div>
                        <label class="form-label" for="sim-range">Intensidad experimental</label>
                        <input id="sim-range" class="form-range" type="range" min="1" max="10" value="5">
                        <button class="btn btn-outline-primary" type="button" onclick="runSimulation()">Simular reacción</button>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </div>
</div>
</c:if>
<c:if test="${modulo.id == 5}">
    <section class="periodic-gap-game learning-scenario">
        <div class="scenario-heading">
            <span>Escenario interactivo</span>
            <h2>Tabla periódica incompleta</h2>
            <p>Arrastra los elementos faltantes al hueco correcto de la tabla periódica.</p>
        </div>
        <div class="periodic-game-board">
            <div class="full-periodic-table" id="periodic-table-full"></div>
            <div class="periodic-pieces" id="periodic-pieces"></div>
        </div>
        <div class="scenario-feedback" id="periodic-feedback">Completa los huecos para activar la tabla.</div>
        <button class="btn btn-outline-primary" type="button" onclick="resetPeriodicGame()">Reiniciar tabla</button>
    </section>
</c:if>

<c:if test="${modulo.id == 6}">
    <section class="hangman-game learning-scenario">
        <div class="scenario-heading">
            <span>Escenario interactivo</span>
            <h2>Ahorcado químico</h2>
            <p>Responde preguntas de todos los módulos descubriendo la palabra clave.</p>
        </div>
        <div class="hangman-board">
            <div class="hangman-visual" id="hangman-visual">
                <span class="gallows base"></span>
                <span class="gallows post"></span>
                <span class="gallows beam"></span>
                <span class="gallows rope"></span>
                <span class="man head"></span>
                <span class="man body"></span>
                <span class="man arm left"></span>
                <span class="man arm right"></span>
                <span class="man leg left"></span>
                <span class="man leg right"></span>
            </div>
            <div class="hangman-play">
                <div class="hangman-question" id="hangman-question"></div>
                <div class="hangman-word" id="hangman-word"></div>
                <div class="hangman-keyboard" id="hangman-keyboard"></div>
                <div class="scenario-feedback" id="hangman-feedback">Elige una letra para comenzar.</div>
                <button class="btn btn-outline-primary" type="button" onclick="nextHangmanQuestion()">Nueva pregunta</button>
            </div>
        </div>
    </section>
</c:if>
<jsp:include page="../shared/footer.jsp"/>
