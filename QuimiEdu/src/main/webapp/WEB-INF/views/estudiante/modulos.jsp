<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title"><div><h1>Módulos de química</h1><p>Selecciona un tema para estudiar, simular y evaluar.</p></div></div>
<div class="module-grid module-grid-wide">
    <c:forEach var="m" items="${modulos}">
        <div class="module-card module-${m.id}">
            <div class="module-figure large" aria-hidden="true">
                <c:choose>
                    <c:when test="${m.id == 1}"><span class="atom-mini"><i></i><b></b></span></c:when>
                    <c:when test="${m.id == 2}"><span class="balance-mini"><i></i><b></b></span></c:when>
                    <c:when test="${m.id == 3}"><span class="reaction-mini"><i></i><b></b><em></em></span></c:when>
                    <c:otherwise><span class="flask-mini"><i></i><b></b></span></c:otherwise>
                </c:choose>
            </div>
            <h4>${m.nombre}</h4>
            <p>${m.descripcion}</p>
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/modulos?id=${m.id}">Entrar</a>
        </div>
    </c:forEach>
</div>
<jsp:include page="../shared/footer.jsp"/>
