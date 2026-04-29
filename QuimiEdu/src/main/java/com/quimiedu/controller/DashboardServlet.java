package com.quimiedu.controller;

import com.quimiedu.dao.ModuloDAO;
import com.quimiedu.dao.ResultadoDAO;
import com.quimiedu.dao.UsuarioDAO;
import com.quimiedu.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private final ModuloDAO moduloDAO = new ModuloDAO();
    private final ResultadoDAO resultadoDAO = new ResultadoDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Usuario usuario = (Usuario) req.getSession().getAttribute("usuario");
        req.setAttribute("modulos", moduloDAO.listar());
        if ("estudiante".equals(usuario.getRolNombre())) {
            req.setAttribute("resultados", resultadoDAO.porUsuario(usuario.getId()));
        } else if ("docente".equals(usuario.getRolNombre())) {
            req.setAttribute("estadisticas", resultadoDAO.estadisticas());
        } else {
            req.setAttribute("usuarios", usuarioDAO.listar());
        }
        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
