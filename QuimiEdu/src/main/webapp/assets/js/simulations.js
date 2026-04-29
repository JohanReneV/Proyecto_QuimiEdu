function runSimulation() {
    const box = document.querySelector(".sim-box");
    const out = document.getElementById("sim-output");
    const stage = document.getElementById("sim-stage");
    const value = Number(document.getElementById("sim-range").value);
    if (!box || !out) return;

    const moduleId = Number(box.dataset.module);
    if (stage) {
        stage.classList.remove("active");
        void stage.offsetWidth;
        stage.classList.add("active");
        stage.style.setProperty("--speed", `${Math.max(0.8, 3 - value / 5)}s`);
    }

    const level = value <= 3 ? "baja" : value <= 7 ? "media" : "alta";
    const messages = {
        1: `Nivel ${level}: se representan ${value} electrones de valencia. Al acercarse a una capa completa, el átomo gana estabilidad.`,
        2: `Nivel ${level}: ${value} mol de reactivo generan ${(value * 0.5).toFixed(1)} mol de producto en una proporción 2:1.`,
        3: `Nivel ${level}: la reacción libera cerca de ${value * 12} kJ. Más concentración produce más choques efectivos.`,
        4: `Nivel ${level}: ${value} g de soluto en 100 mL equivalen a ${(value / 100).toFixed(2)} g/mL.`
    };
    const hints = {
        1: "Observa las partículas alrededor del núcleo.",
        2: "Compara el reactivo inicial con el producto formado.",
        3: "La velocidad visual aumenta como una reacción más energética.",
        4: "El líquido representa el cambio de concentración."
    };
    out.innerHTML = `<strong>Observación:</strong> ${messages[moduleId] || messages[1]}<br><span class="text-secondary">${hints[moduleId] || ""}</span>`;
}

document.addEventListener("DOMContentLoaded", () => {
    if (document.querySelector(".professor-panel")) {
        startProfessor();
    }
    const range = document.getElementById("sim-range");
    if (range) {
        range.addEventListener("input", runSimulation);
        runSimulation();
    }
    if (document.getElementById("atom-assembler")) {
        resetAssembler();
    }
    if (document.getElementById("stoich-equation")) {
        setupStoichSim();
    }
    if (document.getElementById("reaction-type")) {
        loadReactionSim();
    }
    if (document.getElementById("solution-beaker")) {
        updateSolutionSim();
    }
    if (document.getElementById("molecule-target")) {
        renderMoleculeGame();
    }
    if (document.querySelector(".periodic-gap-game")) {
        setupPeriodicGame();
    }
    if (document.querySelector(".hangman-game")) {
        setupHangman();
    }
});

const professorDefinitions = {
    1: "Son las bases de la química. Aquí aprendemos qué es un átomo, cómo se organizan los elementos en la tabla periódica y cómo los enlaces permiten formar moléculas nuevas.",
    2: "La estequiometría permite calcular cantidades de reactivos y productos usando relaciones de moles en una reacción química balanceada.",
    3: "Las reacciones químicas son procesos donde unas sustancias se transforman en otras al reorganizar sus átomos y cambiar la energía del sistema.",
    4: "Las soluciones son mezclas homogéneas formadas por un soluto y un solvente. Su concentración cambia cuando agregamos más soluto o más solvente.",
    5: "En este reto vas a completar una tabla periódica simplificada. Observa los colores: te ayudan a reconocer familias de elementos.",
    6: "En el ahorcado químico repasas vocabulario de todos los módulos. Lee la pista y descubre la palabra clave antes de agotar los intentos."
};

function startProfessor() {
    const panel = document.querySelector(".professor-panel");
    const message = document.getElementById("professor-message");
    if (!panel || !message) return;
    const moduleId = Number(panel.dataset.module);
    const text = professorDefinitions[moduleId] || "Bienvenido al módulo. Observa la explicación y prueba la simulación interactiva.";
    typeProfessorText(message, text);
}

function typeProfessorText(element, text) {
    element.textContent = "";
    let index = 0;
    const timer = setInterval(() => {
        element.textContent += text.charAt(index);
        index++;
        if (index >= text.length) clearInterval(timer);
    }, 22);
}

function setupStoichSim() {
    document.getElementById("stoich-equation").addEventListener("input", populateReactants);
    populateReactants();
    calculateStoich();
}

function parseEquation(raw) {
    const parts = raw.replace(/→/g, "->").split("->");
    if (parts.length !== 2) throw new Error("Usa una flecha -> entre reactivos y productos.");
    return {
        reactants: parseSide(parts[0]),
        products: parseSide(parts[1])
    };
}

function parseSide(side) {
    return side.split("+").map((piece) => {
        const text = piece.trim();
        const match = text.match(/^(\d*)\s*([A-Za-z0-9]+)$/);
        if (!match) throw new Error("Revisa el formato de la ecuación.");
        return { coefficient: Number(match[1] || 1), formula: match[2] };
    });
}

function populateReactants() {
    const select = document.getElementById("stoich-reactant");
    if (!select) return;
    const previous = select.value;
    try {
        const equation = parseEquation(document.getElementById("stoich-equation").value);
        select.innerHTML = equation.reactants.map((r) => `<option value="${r.formula}">${r.formula}</option>`).join("");
        if ([...select.options].some((o) => o.value === previous)) select.value = previous;
    } catch (error) {
        select.innerHTML = "";
    }
}

function calculateStoich() {
    const feedback = document.getElementById("stoich-feedback");
    const table = document.getElementById("stoich-table");
    const bars = document.getElementById("stoich-bars");
    try {
        const equation = parseEquation(document.getElementById("stoich-equation").value);
        const selected = document.getElementById("stoich-reactant").value;
        const moles = Number(document.getElementById("stoich-moles").value);
        const base = equation.reactants.find((r) => r.formula === selected);
        if (!base || !Number.isFinite(moles) || moles <= 0) throw new Error("Selecciona un reactivo y una cantidad mayor que 0.");
        const factor = moles / base.coefficient;
        const rows = [...equation.reactants, ...equation.products].map((item) => ({
            ...item,
            moles: item.coefficient * factor
        }));
        table.innerHTML = rows.map((r) => `<tr><td>${r.formula}</td><td>${r.coefficient}</td><td>${r.moles.toFixed(2)}</td></tr>`).join("");
        renderBars(bars, rows);
        feedback.className = "sim-feedback good";
        feedback.textContent = `Relación aplicada: ${base.coefficient} mol ${base.formula} equivale al factor ${factor.toFixed(2)}.`;
    } catch (error) {
        table.innerHTML = "";
        bars.innerHTML = "";
        feedback.className = "sim-feedback bad";
        feedback.textContent = error.message;
    }
}

function renderBars(container, rows) {
    const max = Math.max(...rows.map((r) => r.moles), 1);
    container.innerHTML = rows.map((r) => {
        const width = Math.max(6, (r.moles / max) * 100);
        return `<div class="bar-row"><span>${r.formula}</span><div class="bar-track"><div class="bar-fill" style="width:${width}%"></div></div><span>${r.moles.toFixed(1)} mol</span></div>`;
    }).join("");
}

const reactionData = {
    sintesis: { label: "A + B → AB", expected: [1, 1, 1], energy: "absorbe" },
    descomposicion: { label: "AB → A + B", expected: [1, 1, 1], energy: "absorbe" },
    combustion: { label: "CH4 + 2O2 → CO2 + 2H2O", expected: [1, 2, 2], energy: "libera" }
};

function loadReactionSim() {
    const type = document.getElementById("reaction-type").value;
    const data = reactionData[type];
    const stage = document.getElementById("reaction-stage");
    const energy = document.getElementById("energy-fill");
    stage.innerHTML = `<div class="molecule-dot dot-a">A</div><div class="molecule-dot dot-b">B</div><div class="reaction-arrow">→</div><div class="molecule-dot dot-c">${type === "combustion" ? "🔥" : "AB"}</div>`;
    document.getElementById("coef-a").value = data.expected[0];
    document.getElementById("coef-b").value = type === "sintesis" ? 1 : 1;
    document.getElementById("coef-c").value = 1;
    energy.style.width = data.energy === "libera" ? "82%" : "42%";
    energy.style.background = data.energy === "libera" ? "linear-gradient(90deg, #ff922b, #ff4d4f)" : "linear-gradient(90deg, #4dabf7, #748ffc)";
    document.getElementById("reaction-feedback").textContent = `${data.label}. Energía: ${data.energy === "libera" ? "exotérmica" : "endotérmica"}.`;
}

function checkReactionBalance() {
    const type = document.getElementById("reaction-type").value;
    const expected = reactionData[type].expected;
    const actual = [
        Number(document.getElementById("coef-a").value),
        Number(document.getElementById("coef-b").value),
        Number(document.getElementById("coef-c").value)
    ];
    const feedback = document.getElementById("reaction-feedback");
    const ok = actual.every((value, index) => value === expected[index]);
    feedback.className = ok ? "sim-feedback good" : "sim-feedback bad";
    feedback.textContent = ok ? "Correcto: la ecuación está balanceada." : `Incorrecto: prueba con ${expected.join(", ")}.`;
}

function updateSolutionSim() {
    const grams = Number(document.getElementById("solute-grams").value);
    const ml = Number(document.getElementById("solvent-ml").value);
    const solute = document.getElementById("solute").value;
    const concentration = ml === 0 ? 0 : grams / (ml / 1000);
    const saturationLimit = solute === "sal" ? 360 : 2000;
    const saturated = concentration > saturationLimit;
    document.getElementById("solute-value").textContent = grams;
    document.getElementById("solvent-value").textContent = ml;
    const liquid = document.querySelector("#solution-beaker span");
    liquid.style.height = `${Math.min(92, 18 + ml / 6)}%`;
    liquid.style.background = saturated ? "rgba(246, 183, 60, .42)" : "rgba(22, 161, 122, .32)";
    const beaker = document.getElementById("solution-beaker");
    beaker.querySelectorAll(".beaker-particle").forEach((p) => p.remove());
    const count = Math.min(34, Math.round(grams / 3));
    for (let i = 0; i < count; i++) {
        const p = document.createElement("i");
        p.className = "beaker-particle";
        p.style.left = `${10 + (i * 23) % 78}%`;
        p.style.bottom = `${8 + (i * 17) % Math.min(80, 18 + ml / 6)}%`;
        p.style.animationDelay = `${(i % 7) * .18}s`;
        beaker.appendChild(p);
    }
    const feedback = document.getElementById("solution-feedback");
    feedback.className = saturated ? "sim-feedback bad" : "sim-feedback good";
    feedback.textContent = `Concentración: ${concentration.toFixed(1)} g/L. ${saturated ? "Indicador de saturación: ya no todo se disuelve." : "La solución sigue disolviendo el soluto."}`;
    renderBars(document.getElementById("solution-bars"), [
        { formula: "Soluto", moles: grams, coefficient: 1 },
        { formula: "Solvente", moles: ml, coefficient: 1 },
        { formula: "g/L", moles: concentration, coefficient: 1 }
    ]);
}

let assemblerAtoms = [];
let assemblerBonds = 0;
let assemblerId = 0;

function resetAssembler() {
    const zone = document.getElementById("assembly-zone");
    const status = document.getElementById("assembler-status");
    if (!zone || !status) return;
    zone.querySelectorAll(".atom-block, .bond-line").forEach((node) => node.remove());
    zone.classList.remove("has-oxygen");
    status.className = "assembler-topbar";
    status.textContent = "Arrastra los átomos y únelos.";
    assemblerAtoms = [];
    assemblerBonds = 0;
    assemblerId = 0;
}

function spawnAssemblerAtom(symbol) {
    const zone = document.getElementById("assembly-zone");
    const status = document.getElementById("assembler-status");
    if (!zone) return;

    if (symbol === "H" && assemblerBonds >= 2) {
        status.textContent = "¡Capa llena!";
        status.className = "assembler-topbar";
        pulseRejectedHydrogen(zone);
        return;
    }

    if (symbol === "O" && assemblerAtoms.some((atom) => atom.symbol === "O")) {
        status.textContent = "Ya tienes un oxígeno en la zona.";
        return;
    }

    const atom = document.createElement("div");
    atom.className = `atom-block atom-${symbol.toLowerCase()}`;
    atom.textContent = symbol;
    atom.dataset.symbol = symbol;
    atom.dataset.id = String(++assemblerId);

    const pos = initialAssemblerPosition(symbol, zone);
    atom.style.left = `${pos.x}px`;
    atom.style.top = `${pos.y}px`;
    zone.appendChild(atom);
    assemblerAtoms.push({ id: atom.dataset.id, symbol, element: atom, locked: symbol === "O" });

    if (symbol === "O") {
        zone.classList.add("has-oxygen");
        status.textContent = "Oxígeno listo: tiene 2 salientes disponibles.";
    } else {
        status.textContent = "Arrastra el átomo hacia un saliente del oxígeno.";
        makeAssemblerDraggable(atom);
    }
}

function initialAssemblerPosition(symbol, zone) {
    const width = zone.clientWidth;
    const height = zone.clientHeight;
    if (symbol === "O") return { x: width / 2 - 47, y: height / 2 - 47 };
    if (symbol === "H") return { x: 42 + (assemblerId % 3) * 34, y: height - 128 };
    return { x: width - 150, y: height - 128 };
}

function makeAssemblerDraggable(atom) {
    atom.addEventListener("pointerdown", (event) => {
        if (atom.classList.contains("locked")) return;
        atom.setPointerCapture(event.pointerId);
        atom.classList.add("dragging");
        const rect = atom.getBoundingClientRect();
        const shiftX = event.clientX - rect.left;
        const shiftY = event.clientY - rect.top;

        const move = (moveEvent) => {
            const zone = document.getElementById("assembly-zone");
            const zoneRect = zone.getBoundingClientRect();
            let x = moveEvent.clientX - zoneRect.left - shiftX;
            let y = moveEvent.clientY - zoneRect.top - shiftY;
            x = Math.max(8, Math.min(x, zone.clientWidth - atom.offsetWidth - 8));
            y = Math.max(8, Math.min(y, zone.clientHeight - atom.offsetHeight - 8));
            atom.style.left = `${x}px`;
            atom.style.top = `${y}px`;
        };

        const up = (upEvent) => {
            atom.releasePointerCapture(upEvent.pointerId);
            atom.classList.remove("dragging");
            atom.removeEventListener("pointermove", move);
            atom.removeEventListener("pointerup", up);
            trySnapAssemblerAtom(atom);
        };

        atom.addEventListener("pointermove", move);
        atom.addEventListener("pointerup", up);
    });
}

function trySnapAssemblerAtom(atom) {
    const zone = document.getElementById("assembly-zone");
    const oxygen = zone.querySelector(".atom-block.atom-o");
    const status = document.getElementById("assembler-status");
    if (!oxygen || atom.dataset.symbol !== "H") {
        status.textContent = "Primero coloca un oxígeno en la zona.";
        rejectAtom(atom);
        return;
    }

    if (assemblerBonds >= 2) {
        status.textContent = "¡Capa llena!";
        rejectAtom(atom);
        return;
    }

    const distance = centerDistance(atom, oxygen);
    if (distance > 190) {
        status.textContent = "Acerca el hidrógeno a un saliente del oxígeno.";
        return;
    }

    assemblerBonds += 1;
    const slot = assemblerBonds === 1 ? "left" : "right";
    snapHydrogen(atom, oxygen, slot);
    createBondLine(zone, oxygen, slot);
    playClickSound();

    if (assemblerBonds === 2) {
        oxygen.classList.add("stable");
        zone.querySelectorAll(".atom-h").forEach((h) => h.classList.add("stable"));
        status.textContent = "H₂O - Estable";
        status.className = "assembler-topbar assembler-flash";
    } else {
        status.textContent = "Clic: enlace formado. Falta un hidrógeno.";
    }
}

function snapHydrogen(atom, oxygen, slot) {
    const ox = oxygen.offsetLeft;
    const oy = oxygen.offsetTop;
    const x = slot === "left" ? ox - 108 : ox + 108;
    const y = slot === "left" ? oy - 52 : oy + 52;
    atom.style.left = `${x}px`;
    atom.style.top = `${y}px`;
    atom.classList.add("locked");
}

function createBondLine(zone, oxygen, slot) {
    const line = document.createElement("div");
    line.className = `bond-line ${slot}`;
    line.style.left = `${oxygen.offsetLeft + (slot === "left" ? -42 : 62)}px`;
    line.style.top = `${oxygen.offsetTop + (slot === "left" ? 22 : 66)}px`;
    zone.appendChild(line);
}

function centerDistance(a, b) {
    const ax = a.offsetLeft + a.offsetWidth / 2;
    const ay = a.offsetTop + a.offsetHeight / 2;
    const bx = b.offsetLeft + b.offsetWidth / 2;
    const by = b.offsetTop + b.offsetHeight / 2;
    return Math.hypot(ax - bx, ay - by);
}

function rejectAtom(atom) {
    atom.classList.remove("bounce");
    void atom.offsetWidth;
    atom.classList.add("bounce");
}

function pulseRejectedHydrogen(zone) {
    const atom = document.createElement("div");
    atom.className = "atom-block atom-h bounce";
    atom.textContent = "H";
    atom.style.left = `${zone.clientWidth - 130}px`;
    atom.style.top = `${zone.clientHeight - 128}px`;
    zone.appendChild(atom);
    setTimeout(() => atom.remove(), 620);
}

function playClickSound() {
    const AudioContext = window.AudioContext || window.webkitAudioContext;
    if (!AudioContext) return;
    const ctx = new AudioContext();
    const oscillator = ctx.createOscillator();
    const gain = ctx.createGain();
    oscillator.type = "sine";
    oscillator.frequency.value = 660;
    gain.gain.setValueAtTime(0.0001, ctx.currentTime);
    gain.gain.exponentialRampToValueAtTime(0.12, ctx.currentTime + 0.01);
    gain.gain.exponentialRampToValueAtTime(0.0001, ctx.currentTime + 0.12);
    oscillator.connect(gain);
    gain.connect(ctx.destination);
    oscillator.start();
    oscillator.stop(ctx.currentTime + 0.13);
}

const moleculeChallenges = [
    {
        formula: "H2O",
        atoms: ["H", "H", "O"],
        info: "El agua está formada por dos átomos de hidrógeno y uno de oxígeno. Es esencial para los seres vivos."
    },
    {
        formula: "CO2",
        atoms: ["C", "O", "O"],
        info: "El dióxido de carbono contiene un átomo de carbono y dos de oxígeno. Participa en la fotosíntesis."
    },
    {
        formula: "NH3",
        atoms: ["N", "H", "H", "H"],
        info: "El amoníaco combina nitrógeno e hidrógeno. Se usa en fertilizantes y productos de limpieza."
    },
    {
        formula: "CH4",
        atoms: ["C", "H", "H", "H", "H"],
        info: "El metano tiene un átomo de carbono unido a cuatro hidrógenos. Es un gas combustible."
    }
];

let moleculeIndex = 0;
let selectedAtoms = [];
let moleculeScore = 0;

function renderMoleculeGame() {
    const target = document.getElementById("molecule-target");
    const current = document.getElementById("current-molecule");
    const feedback = document.getElementById("molecule-feedback");
    const challenge = moleculeChallenges[moleculeIndex];
    target.textContent = challenge.formula;
    current.textContent = selectedAtoms.length ? selectedAtoms.join("") : "-";
    feedback.className = "feedback-card";
    feedback.innerHTML = "<strong>Retroalimentación</strong><p>Construye la molécula indicada para ver información química básica.</p>";
}

function addAtom(atom) {
    selectedAtoms.push(atom);
    document.getElementById("current-molecule").textContent = selectedAtoms.join("");
}

function clearMolecule() {
    selectedAtoms = [];
    document.getElementById("current-molecule").textContent = "-";
    const feedback = document.getElementById("molecule-feedback");
    feedback.className = "feedback-card";
    feedback.innerHTML = "<strong>Retroalimentación</strong><p>Selecciona los átomos necesarios y valida tu respuesta.</p>";
}

function nextMolecule() {
    moleculeIndex = (moleculeIndex + 1) % moleculeChallenges.length;
    selectedAtoms = [];
    renderMoleculeGame();
}

function validateMolecule() {
    const challenge = moleculeChallenges[moleculeIndex];
    const feedback = document.getElementById("molecule-feedback");
    const expected = normalizeAtoms(challenge.atoms);
    const actual = normalizeAtoms(selectedAtoms);

    if (actual === expected) {
        moleculeScore += 10;
        document.getElementById("molecule-score").textContent = moleculeScore;
        feedback.className = "feedback-card correct";
        feedback.innerHTML = `<strong>¡Bien hecho!</strong><p>Formaste ${challenge.formula} correctamente.</p><p>${challenge.info}</p>`;
    } else {
        feedback.className = "feedback-card wrong";
        feedback.innerHTML = `<strong>Intenta de nuevo</strong><p>La combinación ${selectedAtoms.join("") || "-"} no corresponde a ${challenge.formula}.</p>`;
    }
}

function normalizeAtoms(atoms) {
    const order = { C: 1, H: 2, N: 3, O: 4 };
    return atoms.slice().sort((a, b) => order[a] - order[b] || a.localeCompare(b)).join("");
}

let draggedPeriodicPiece = null;
const periodicHoles = ["H", "C", "O", "Na", "Cl", "Fe", "Au", "U"];
const periodicElements = [
    ["H","Hidrógeno",1,1,"blue"],["He","Helio",18,1,"purple"],
    ["Li","Litio",1,2,"yellow"],["Be","Berilio",2,2,"yellow"],["B","Boro",13,2,"gray"],["C","Carbono",14,2,"blue"],["N","Nitrógeno",15,2,"blue"],["O","Oxígeno",16,2,"blue"],["F","Flúor",17,2,"green"],["Ne","Neón",18,2,"purple"],
    ["Na","Sodio",1,3,"yellow"],["Mg","Magnesio",2,3,"yellow"],["Al","Aluminio",13,3,"gray"],["Si","Silicio",14,3,"gray"],["P","Fósforo",15,3,"blue"],["S","Azufre",16,3,"blue"],["Cl","Cloro",17,3,"green"],["Ar","Argón",18,3,"purple"],
    ["K","Potasio",1,4,"yellow"],["Ca","Calcio",2,4,"yellow"],["Sc","Escandio",3,4,"red"],["Ti","Titanio",4,4,"red"],["V","Vanadio",5,4,"red"],["Cr","Cromo",6,4,"red"],["Mn","Manganeso",7,4,"red"],["Fe","Hierro",8,4,"red"],["Co","Cobalto",9,4,"red"],["Ni","Níquel",10,4,"red"],["Cu","Cobre",11,4,"red"],["Zn","Zinc",12,4,"red"],["Ga","Galio",13,4,"gray"],["Ge","Germanio",14,4,"gray"],["As","Arsénico",15,4,"gray"],["Se","Selenio",16,4,"blue"],["Br","Bromo",17,4,"green"],["Kr","Kriptón",18,4,"purple"],
    ["Rb","Rubidio",1,5,"yellow"],["Sr","Estroncio",2,5,"yellow"],["Y","Itrio",3,5,"red"],["Zr","Circonio",4,5,"red"],["Nb","Niobio",5,5,"red"],["Mo","Molibdeno",6,5,"red"],["Tc","Tecnecio",7,5,"red"],["Ru","Rutenio",8,5,"red"],["Rh","Rodio",9,5,"red"],["Pd","Paladio",10,5,"red"],["Ag","Plata",11,5,"red"],["Cd","Cadmio",12,5,"red"],["In","Indio",13,5,"gray"],["Sn","Estaño",14,5,"gray"],["Sb","Antimonio",15,5,"gray"],["Te","Telurio",16,5,"gray"],["I","Yodo",17,5,"green"],["Xe","Xenón",18,5,"purple"],
    ["Cs","Cesio",1,6,"yellow"],["Ba","Bario",2,6,"yellow"],["La-Lu","Lantánidos",3,6,"gray"],["Hf","Hafnio",4,6,"red"],["Ta","Tantalio",5,6,"red"],["W","Wolframio",6,6,"red"],["Re","Renio",7,6,"red"],["Os","Osmio",8,6,"red"],["Ir","Iridio",9,6,"red"],["Pt","Platino",10,6,"red"],["Au","Oro",11,6,"red"],["Hg","Mercurio",12,6,"red"],["Tl","Talio",13,6,"gray"],["Pb","Plomo",14,6,"gray"],["Bi","Bismuto",15,6,"gray"],["Po","Polonio",16,6,"gray"],["At","Astato",17,6,"green"],["Rn","Radón",18,6,"purple"],
    ["Fr","Francio",1,7,"yellow"],["Ra","Radio",2,7,"yellow"],["Ac-Lr","Actínidos",3,7,"gray"],["Rf","Rutherfordio",4,7,"red"],["Db","Dubnio",5,7,"red"],["Sg","Seaborgio",6,7,"red"],["Bh","Bohrio",7,7,"red"],["Hs","Hassio",8,7,"red"],["Mt","Meitnerio",9,7,"red"],["Ds","Darmstadtio",10,7,"red"],["Rg","Roentgenio",11,7,"red"],["Cn","Copernicio",12,7,"red"],["Nh","Nihonio",13,7,"gray"],["Fl","Flerovio",14,7,"gray"],["Mc","Moscovio",15,7,"gray"],["Lv","Livermorio",16,7,"gray"],["Ts","Teneso",17,7,"green"],["Og","Oganesón",18,7,"purple"],
    ["La","Lantano",4,9,"gray"],["Ce","Cerio",5,9,"gray"],["Pr","Praseodimio",6,9,"gray"],["Nd","Neodimio",7,9,"gray"],["Pm","Prometio",8,9,"gray"],["Sm","Samario",9,9,"gray"],["Eu","Europio",10,9,"gray"],["Gd","Gadolinio",11,9,"gray"],["Tb","Terbio",12,9,"gray"],["Dy","Disprosio",13,9,"gray"],["Ho","Holmio",14,9,"gray"],["Er","Erbio",15,9,"gray"],["Tm","Tulio",16,9,"gray"],["Yb","Iterbio",17,9,"gray"],["Lu","Lutecio",18,9,"gray"],
    ["Ac","Actinio",4,10,"gray"],["Th","Torio",5,10,"gray"],["Pa","Protactinio",6,10,"gray"],["U","Uranio",7,10,"gray"],["Np","Neptunio",8,10,"gray"],["Pu","Plutonio",9,10,"gray"],["Am","Americio",10,10,"gray"],["Cm","Curio",11,10,"gray"],["Bk","Berkelio",12,10,"gray"],["Cf","Californio",13,10,"gray"],["Es","Einstenio",14,10,"gray"],["Fm","Fermio",15,10,"gray"],["Md","Mendelevio",16,10,"gray"],["No","Nobelio",17,10,"gray"],["Lr","Lawrencio",18,10,"gray"]
];

function setupPeriodicGame() {
    renderPeriodicGame();
    document.querySelectorAll(".periodic-piece").forEach((piece) => {
        piece.addEventListener("dragstart", () => {
            draggedPeriodicPiece = piece;
        });
    });

    document.querySelectorAll(".periodic-slot").forEach((slot) => {
        slot.addEventListener("dragover", (event) => {
            event.preventDefault();
            slot.classList.add("drag-over");
        });
        slot.addEventListener("dragleave", () => slot.classList.remove("drag-over"));
        slot.addEventListener("drop", (event) => {
            event.preventDefault();
            slot.classList.remove("drag-over");
            placePeriodicPiece(slot);
        });
    });
}

function renderPeriodicGame() {
    const table = document.getElementById("periodic-table-full");
    const pieces = document.getElementById("periodic-pieces");
    if (!table || !pieces) return;
    table.innerHTML = periodicElements.map(([symbol, name, col, row, color]) => {
        const isHole = periodicHoles.includes(symbol);
        const common = `style="grid-column:${col};grid-row:${row}" data-element="${symbol}" data-family="${color}"`;
        if (isHole) return `<div class="periodic-slot slot-${color}" ${common}><strong>?</strong><span>${familyLabel(color)}</span></div>`;
        return `<div class="periodic-cell cell-${color}" ${common}><strong>${symbol}</strong><span>${name}</span></div>`;
    }).join("");
    pieces.innerHTML = periodicHoles.map((symbol) => {
        const element = periodicElements.find((item) => item[0] === symbol);
        return `<button class="periodic-piece piece-${element[4]}" draggable="true" data-element="${symbol}" data-family="${element[4]}">${symbol}<span>${element[1]}</span></button>`;
    }).join("");
}

function placePeriodicPiece(slot) {
    const feedback = document.getElementById("periodic-feedback");
    if (!draggedPeriodicPiece || slot.classList.contains("filled")) return;
    const sameElement = draggedPeriodicPiece.dataset.element === slot.dataset.element;
    const sameFamily = draggedPeriodicPiece.dataset.family === slot.dataset.family;

    if (sameElement && sameFamily) {
        slot.classList.add("filled");
        slot.querySelector("strong").textContent = draggedPeriodicPiece.dataset.element;
        slot.querySelector("span").textContent = familyLabel(slot.dataset.family);
        draggedPeriodicPiece.classList.add("used");
        feedback.className = "scenario-feedback good";
        feedback.textContent = "Correcto: el color y el elemento coinciden.";
        if (document.querySelectorAll(".periodic-slot.filled").length === document.querySelectorAll(".periodic-slot").length) {
            feedback.textContent = "Tabla completa: identificaste los elementos por familia y color.";
        }
    } else if (sameFamily) {
        feedback.className = "scenario-feedback bad";
        feedback.textContent = "El color ayuda, pero ese no es el hueco exacto del elemento.";
    } else {
        feedback.className = "scenario-feedback bad";
        feedback.textContent = "Revisa el color de la familia antes de soltar la pieza.";
    }
}

function familyLabel(family) {
    if (family === "yellow") return "Metal";
    if (family === "green") return "Halógeno";
    if (family === "red") return "Transición";
    if (family === "purple") return "Gas noble";
    if (family === "gray") return "Metal/Metaloide";
    return "No metal";
}

function resetPeriodicGame() {
    renderPeriodicGame();
    setupPeriodicGame();
    draggedPeriodicPiece = null;
    const feedback = document.getElementById("periodic-feedback");
    feedback.className = "scenario-feedback";
    feedback.textContent = "Completa los huecos para activar la tabla.";
}

function resetPeriodicGameOld() {
    document.querySelectorAll(".periodic-slot").forEach((slot) => {
        slot.classList.remove("filled", "drag-over");
        slot.querySelector("strong").textContent = "?";
        slot.querySelector("span").textContent = familyLabel(slot.dataset.family);
    });
    document.querySelectorAll(".periodic-piece").forEach((piece) => piece.classList.remove("used"));
    const feedback = document.getElementById("periodic-feedback");
    feedback.className = "scenario-feedback";
    feedback.textContent = "Completa los huecos para activar la tabla.";
}

const hangmanQuestions = [
    { question: "Unidad más pequeña de la materia.", answer: "ATOMO" },
    { question: "Partícula con carga negativa.", answer: "ELECTRON" },
    { question: "Unidad usada en estequiometría.", answer: "MOL" },
    { question: "Sustancia que se disuelve en una solución.", answer: "SOLUTO" },
    { question: "Medio que disuelve al soluto.", answer: "SOLVENTE" },
    { question: "Reacción que libera energía.", answer: "EXOTERMICA" },
    { question: "Proceso de reducir concentración agregando solvente.", answer: "DILUCION" },
    { question: "Unión entre átomos para formar sustancias.", answer: "ENLACE" }
];

let hangmanIndex = 0;
let hangmanAnswer = "";
let hangmanGuesses = [];
let hangmanMistakes = 0;

function setupHangman() {
    renderKeyboard();
    loadHangmanQuestion();
}

function loadHangmanQuestion() {
    const item = hangmanQuestions[hangmanIndex];
    hangmanAnswer = item.answer;
    hangmanGuesses = [];
    hangmanMistakes = 0;
    document.getElementById("hangman-question").textContent = item.question;
    document.getElementById("hangman-feedback").className = "scenario-feedback";
    document.getElementById("hangman-feedback").textContent = "Elige una letra para comenzar.";
    document.getElementById("hangman-visual").className = "hangman-visual";
    renderKeyboard();
    renderHangmanWord();
}

function renderKeyboard() {
    const letters = "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ".split("");
    const keyboard = document.getElementById("hangman-keyboard");
    if (!keyboard) return;
    keyboard.innerHTML = letters.map((letter) => `<button type="button" onclick="guessHangmanLetter('${letter}')">${letter}</button>`).join("");
}

function renderHangmanWord() {
    const word = document.getElementById("hangman-word");
    word.innerHTML = hangmanAnswer.split("").map((letter) => {
        const visible = hangmanGuesses.includes(letter);
        return `<span class="hangman-letter">${visible ? letter : ""}</span>`;
    }).join("");
}

function guessHangmanLetter(letter) {
    if (hangmanGuesses.includes(letter) || hangmanMistakes >= 6) return;
    hangmanGuesses.push(letter);
    const button = [...document.querySelectorAll("#hangman-keyboard button")].find((btn) => btn.textContent === letter);
    if (button) button.classList.add("used");

    const feedback = document.getElementById("hangman-feedback");
    if (!hangmanAnswer.includes(letter)) {
        hangmanMistakes += 1;
        document.getElementById("hangman-visual").className = `hangman-visual mistakes-${hangmanMistakes}`;
        feedback.className = "scenario-feedback bad";
        feedback.textContent = `Letra incorrecta. Intentos fallidos: ${hangmanMistakes}/6.`;
    } else {
        feedback.className = "scenario-feedback good";
        feedback.textContent = "Bien: esa letra pertenece a la palabra.";
    }
    renderHangmanWord();
    const completed = hangmanAnswer.split("").every((l) => hangmanGuesses.includes(l));
    if (completed) {
        feedback.className = "scenario-feedback good";
        feedback.textContent = `Correcto: ${hangmanAnswer}.`;
    } else if (hangmanMistakes >= 6) {
        feedback.className = "scenario-feedback bad";
        feedback.textContent = `Fin del intento. La palabra era ${hangmanAnswer}.`;
    }
}

function nextHangmanQuestion() {
    hangmanIndex = (hangmanIndex + 1) % hangmanQuestions.length;
    loadHangmanQuestion();
}
