<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>QuimiEdu - Login</title>
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/img/favicon.svg">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/styles.css" rel="stylesheet">
</head>
<body class="login-page">
<div class="chem-bg" aria-hidden="true">
    <span class="bubble b1"></span>
    <span class="bubble b2"></span>
    <span class="bubble b3"></span>
    <span class="formula f1">H2O</span>
    <span class="formula f2">CO2</span>
    <span class="formula f3">NaCl</span>
</div>
<div class="login-shell">
    <section class="login-visual">
        <div class="atom-scene" aria-hidden="true">
            <span class="nucleus">Q</span>
            <span class="orbit orbit-a"><i></i></span>
            <span class="orbit orbit-b"><i></i></span>
            <span class="orbit orbit-c"><i></i></span>
        </div>
        <div class="mini-periodic">
            <span>H</span><span>O</span><span>Na</span><span>Cl</span><span>C</span><span>N</span>
        </div>
    </section>
    <section class="login-panel">
        <div class="mb-4">
            <h1 class="mt-3">QuimiEdu</h1>
            <p class="text-secondary">Aprende química con módulos, simulaciones y evaluaciones con retroalimentación.</p>
        </div>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="mb-3">
                <label class="form-label">Usuario</label>
                <div class="input-shell">
                    <span>U</span>
                    <input class="form-control" name="usuario" required autofocus>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Contraseña</label>
                <div class="input-shell">
                    <span>*</span>
                    <input class="form-control" type="password" name="password" required>
                </div>
            </div>
            <button class="btn btn-primary w-100">Ingresar</button>
        </form>
        <div class="login-link">
            ¿No tienes cuenta?
            <a href="${pageContext.request.contextPath}/registro">Regístrate como estudiante</a>
        </div>
        <div class="small text-secondary mt-3">
            Demo: estudiante/1234, docente/1234, admin/1234
        </div>
    </section>
</div>
</body>
</html>
