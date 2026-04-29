<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title"><div><h1>Resultados de estudiantes</h1><p>Consulta evaluaciones y estadísticas de rendimiento.</p></div></div>
<jsp:include page="estadisticas.jsp"/>
<h2 class="section-title">Detalle de evaluaciones</h2>
<div class="table-responsive">
    <table class="table table-hover">
        <thead><tr><th>Estudiante</th><th>Módulo</th><th>Porcentaje de aprendizaje</th><th>Correctas</th><th>Fecha</th></tr></thead>
        <tbody>
        <c:forEach var="r" items="${resultados}">
            <tr><td>${r.estudiante}</td><td>${r.modulo}</td><td>${r.calificacion}</td><td>${r.correctas}/${r.total}</td><td>${r.fecha}</td></tr>
        </c:forEach>
        </tbody>
    </table>
</div>
<jsp:include page="../shared/footer.jsp"/>
