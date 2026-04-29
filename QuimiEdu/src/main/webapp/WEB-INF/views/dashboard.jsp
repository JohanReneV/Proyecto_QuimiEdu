<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="shared/header.jsp"/>
<div class="page-title">
    <div>
        <h1>Dashboard</h1>
        <p>Resumen principal de QuimiEdu según tu rol.</p>
    </div>
</div>

<c:if test="${sessionScope.usuario.rolNombre == 'estudiante'}">
    <div class="module-grid">
        <c:forEach var="m" items="${modulos}">
            <div class="module-card module-${m.id}">
                <div class="module-figure" aria-hidden="true">
                    <c:choose>
                        <c:when test="${m.id == 1}"><span class="atom-mini"><i></i><b></b></span></c:when>
                        <c:when test="${m.id == 2}"><span class="balance-mini"><i></i><b></b></span></c:when>
                        <c:when test="${m.id == 3}"><span class="reaction-mini"><i></i><b></b><em></em></span></c:when>
                        <c:otherwise><span class="flask-mini"><i></i><b></b></span></c:otherwise>
                    </c:choose>
                </div>
                <h5>${m.nombre}</h5>
                <p>${m.descripcion}</p>
                    <a class="btn btn-outline-primary btn-sm" href="${pageContext.request.contextPath}/modulos?id=${m.id}">Estudiar y jugar</a>
            </div>
        </c:forEach>
    </div>
    <h2 class="section-title">Mi progreso</h2>
    <jsp:include page="estudiante/progreso.jsp"/>
</c:if>

<c:if test="${sessionScope.usuario.rolNombre == 'docente'}">
    <h2 class="section-title">Estadísticas por módulo</h2>
    <jsp:include page="docente/estadisticas.jsp"/>
</c:if>

<c:if test="${sessionScope.usuario.rolNombre == 'admin'}">
    <div class="row g-3">
        <div class="col-md-6">
            <a class="admin-tile tile-users" href="${pageContext.request.contextPath}/admin/usuarios">
                <strong>CRUD de usuarios</strong><span>Gestiona estudiantes, docentes y administradores.</span>
            </a>
        </div>
        <div class="col-md-6">
            <a class="admin-tile tile-questions" href="${pageContext.request.contextPath}/admin/preguntas">
                <strong>Banco de preguntas</strong><span>Administra preguntas y respuestas por módulo.</span>
            </a>
        </div>
    </div>
</c:if>
<jsp:include page="shared/footer.jsp"/>
