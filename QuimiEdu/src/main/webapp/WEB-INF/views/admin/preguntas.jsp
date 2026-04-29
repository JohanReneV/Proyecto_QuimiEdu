<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../shared/header.jsp"/>
<div class="page-title"><div><h1>Banco de preguntas</h1><p>CRUD de preguntas para evaluaciones aleatorias.</p></div></div>
<div class="row g-4">
    <div class="col-lg-5">
        <form class="form-panel" method="post" action="${pageContext.request.contextPath}/admin/preguntas">
            <h2>${empty edit ? 'Nueva pregunta' : 'Editar pregunta'}</h2>
            <input type="hidden" name="id" value="${edit.id}">
            <label class="form-label">Módulo</label>
            <select class="form-select mb-2" name="moduloId">
                <c:forEach var="m" items="${modulos}">
                    <option value="${m.id}" ${edit.moduloId == m.id ? 'selected' : ''}>${m.nombre}</option>
                </c:forEach>
            </select>
            <label class="form-label">Enunciado</label>
            <textarea class="form-control mb-2" name="enunciado" rows="3" required>${edit.enunciado}</textarea>
            <label class="form-label">Retroalimentación</label>
            <textarea class="form-control mb-2" name="retroalimentacion" rows="2">${edit.retroalimentacion}</textarea>
            <label class="form-label">Respuestas</label>
            <c:forEach var="i" begin="0" end="3">
                <div class="input-group mb-2">
                    <span class="input-group-text"><input type="radio" name="correcta" value="${i}" ${edit.respuestas[i].correcta ? 'checked' : ''} required></span>
                    <input class="form-control" name="respuesta" value="${edit.respuestas[i].texto}" placeholder="Opción ${i + 1}" required>
                </div>
            </c:forEach>
            <button class="btn btn-primary w-100">Guardar pregunta</button>
        </form>
    </div>
    <div class="col-lg-7">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead><tr><th>Módulo</th><th>Pregunta</th><th></th></tr></thead>
                <tbody>
                <c:forEach var="p" items="${preguntas}">
                    <tr>
                        <td>${p.moduloNombre}</td>
                        <td>${p.enunciado}</td>
                        <td class="text-end">
                            <a class="btn btn-sm btn-outline-secondary" href="${pageContext.request.contextPath}/admin/preguntas?accion=editar&id=${p.id}">Editar</a>
                            <a class="btn btn-sm btn-outline-danger" onclick="return confirm('¿Eliminar pregunta?')" href="${pageContext.request.contextPath}/admin/preguntas?accion=eliminar&id=${p.id}">Eliminar</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<jsp:include page="../shared/footer.jsp"/>
