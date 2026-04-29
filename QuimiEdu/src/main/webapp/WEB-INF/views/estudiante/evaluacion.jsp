<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title">
    <div>
        <h1>¿Qué tanto sabes?</h1>
        <p>${modulo.nombre}: responde preguntas cortas sobre el tema y recibe retroalimentación inmediata.</p>
    </div>
</div>
<section class="knowledge-intro">
    <strong>Reto de aprendizaje</strong>
    <p>Lee cada pregunta, elige la respuesta que consideres correcta y descubre qué conceptos dominas mejor.</p>
</section>
<form method="post" action="${pageContext.request.contextPath}/evaluacion">
    <input type="hidden" name="moduloId" value="${modulo.id}">
    <c:forEach var="p" items="${preguntas}" varStatus="s">
        <div class="question-card">
            <input type="hidden" name="preguntaId" value="${p.id}">
            <h5><span class="question-number">${s.count}</span> ${p.enunciado}</h5>
            <c:forEach var="r" items="${p.respuestas}">
                <label class="answer-option">
                    <input class="form-check-input me-2" type="radio" name="respuesta_${p.id}" value="${r.id}" required>
                    ${r.texto}
                </label>
            </c:forEach>
        </div>
    </c:forEach>
    <button class="btn btn-primary">Comprobar cuánto sé</button>
</form>
<jsp:include page="../shared/footer.jsp"/>
