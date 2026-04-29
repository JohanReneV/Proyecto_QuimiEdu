<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="table-responsive">
    <table class="table table-striped align-middle">
        <thead><tr><th>Módulo</th><th>Promedio</th><th>Mínimo</th><th>Máximo</th><th>Aprobación</th></tr></thead>
        <tbody>
        <c:forEach var="e" items="${estadisticas}">
            <tr><td>${e.modulo}</td><td>${e.promedio}</td><td>${e.minimo}</td><td>${e.maximo}</td><td>${e.aprobacion}%</td></tr>
        </c:forEach>
        <c:if test="${empty estadisticas}">
            <tr><td colspan="5" class="text-secondary">No hay resultados para calcular estadísticas.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
