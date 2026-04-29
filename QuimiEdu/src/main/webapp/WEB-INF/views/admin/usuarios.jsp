<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title"><div><h1>Usuarios</h1><p>CRUD de cuentas y roles del sistema.</p></div></div>
<div class="row g-4">
    <div class="col-lg-4">
        <form class="form-panel" method="post" action="${pageContext.request.contextPath}/admin/usuarios">
            <h2>${empty edit ? 'Nuevo usuario' : 'Editar usuario'}</h2>
            <input type="hidden" name="id" value="${edit.id}">
            <label class="form-label">Nombre</label>
            <input class="form-control mb-2" name="nombre" value="${edit.nombre}" required>
            <label class="form-label">Usuario</label>
            <input class="form-control mb-2" name="usuario" value="${edit.usuario}" required>
            <label class="form-label">Contraseña</label>
            <input class="form-control mb-2" name="password" value="${edit.password}" required>
            <label class="form-label">Rol</label>
            <select class="form-select mb-2" name="rolId">
                <option value="1" ${edit.rolId == 1 ? 'selected' : ''}>estudiante</option>
                <option value="2" ${edit.rolId == 2 ? 'selected' : ''}>docente</option>
                <option value="3" ${edit.rolId == 3 ? 'selected' : ''}>admin</option>
            </select>
            <label class="form-check mb-3">
                <input class="form-check-input" type="checkbox" name="activo" ${empty edit || edit.activo ? 'checked' : ''}> Activo
            </label>
            <button class="btn btn-primary w-100">Guardar</button>
        </form>
    </div>
    <div class="col-lg-8">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead><tr><th>Nombre</th><th>Usuario</th><th>Rol</th><th>Activo</th><th></th></tr></thead>
                <tbody>
                <c:forEach var="u" items="${usuarios}">
                    <tr>
                        <td>${u.nombre}</td><td>${u.usuario}</td><td>${u.rolNombre}</td><td>${u.activo ? 'Sí' : 'No'}</td>
                        <td class="text-end">
                            <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/admin/usuarios?accion=editar&id=${u.id}">Editar</a>
                            <a class="btn btn-sm btn-outline-danger" onclick="return confirm('¿Eliminar usuario?')" href="${pageContext.request.contextPath}/admin/usuarios?accion=eliminar&id=${u.id}">Eliminar</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<jsp:include page="../shared/footer.jsp"/>
