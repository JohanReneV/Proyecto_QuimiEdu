<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="table-responsive">
    <table class="table table-hover align-middle">
        <thead><tr><th>Módulo</th><th>Porcentaje de aprendizaje</th><th>Correctas</th><th>Fecha</th></tr></thead>
        <tbody>
        <c:forEach var="r" items="${resultados}">
            <tr>
                <td>${r.modulo}</td>
                <td><span class="badge text-bg-${r.calificacion >= 3 ? 'success' : 'warning'}">${r.calificacion}</span></td>
                <td>${r.correctas}/${r.total}</td>
                <td>${r.fecha}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty resultados}">
            <tr><td colspan="4" class="text-secondary">Aún no hay evaluaciones registradas.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
