<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>QuimiEdu</title>
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/img/favicon.svg">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/styles.css" rel="stylesheet">
</head>
<body>
<div class="global-chem-bg" aria-hidden="true">
    <span class="float-formula gf1">H2O</span>
    <span class="float-formula gf2">CO2</span>
    <span class="float-formula gf3">NaCl</span>
    <span class="float-bubble gb1"></span>
    <span class="float-bubble gb2"></span>
</div>
<nav class="navbar navbar-expand-lg navbar-dark app-navbar">
    <div class="container-fluid app-nav">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/dashboard">
            <span class="brand-mark">Q</span> QuimiEdu
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button>
        <div class="collapse navbar-collapse" id="nav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                <c:if test="${sessionScope.usuario.rolNombre == 'estudiante'}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/modulos">Módulos</a></li>
                </c:if>
                <c:if test="${sessionScope.usuario.rolNombre == 'docente' || sessionScope.usuario.rolNombre == 'admin'}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/docente/resultados">Resultados</a></li>
                </c:if>
                <c:if test="${sessionScope.usuario.rolNombre == 'admin'}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/usuarios">Usuarios</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/preguntas">Preguntas</a></li>
                </c:if>
            </ul>
            <span class="navbar-text me-3">${sessionScope.usuario.nombre} (${sessionScope.usuario.rolNombre})</span>
            <a class="btn btn-light" href="${pageContext.request.contextPath}/logout">Salir</a>
        </div>
    </div>
</nav>
<main class="app-main py-4">
