package com.quimiedu.controller;

import com.quimiedu.dao.UsuarioDAO;
import com.quimiedu.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/usuarios")
public class AdminUsuarioServlet extends HttpServlet {
    private final UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion");
        if ("editar".equals(accion)) req.setAttribute("edit", dao.buscar(Integer.parseInt(req.getParameter("id"))));
        if ("eliminar".equals(accion)) {
            dao.eliminar(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/admin/usuarios");
            return;
        }
        req.setAttribute("usuarios", dao.listar());
        req.getRequestDispatcher("/WEB-INF/views/admin/usuarios.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Usuario u = new Usuario();
        String id = req.getParameter("id");
        if (id != null && !id.trim().isEmpty()) u.setId(Integer.parseInt(id));
        u.setNombre(req.getParameter("nombre"));
        u.setUsuario(req.getParameter("usuario"));
        u.setPassword(req.getParameter("password"));
        u.setRolId(Integer.parseInt(req.getParameter("rolId")));
        u.setActivo(req.getParameter("activo") != null);
        if (u.getId() > 0) dao.actualizar(u); else dao.guardar(u);
        resp.sendRedirect(req.getContextPath() + "/admin/usuarios");
    }
}
