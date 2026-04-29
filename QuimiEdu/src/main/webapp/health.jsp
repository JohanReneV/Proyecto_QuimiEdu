<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>QuimiEdu OK</title>
    <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/assets/img/favicon.svg">
</head>
<body>
    <h1>QuimiEdu desplegado correctamente</h1>
    <p>Si ves esta página, Tomcat sí cargó la aplicación.</p>
    <p><a href="<%= request.getContextPath() %>/login">Ir al login</a></p>
</body>
</html>
