<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="result-hero">
    <h1>Tu resultado en ¿Qué tanto sabes?</h1>
    <p>${modulo.nombre}: <strong>${calificacion}</strong> de aprendizaje | Respuestas correctas: ${correctas}/${total}</p>
</div>
<c:forEach var="item" items="${retroalimentacion}">
    <div class="question-card ${item.correcta ? 'ok' : 'bad'}">
        <h5>${item.pregunta.enunciado}</h5>
        <p>Tu respuesta: <strong>${empty item.respuesta ? 'Sin responder' : item.respuesta.texto}</strong></p>
        <p>${item.correcta ? 'Respuesta correcta.' : 'Respuesta incorrecta.'} ${item.pregunta.retroalimentacion}</p>
    </div>
</c:forEach>
<a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/dashboard">Volver a mi progreso</a>
<jsp:include page="../shared/footer.jsp"/>
