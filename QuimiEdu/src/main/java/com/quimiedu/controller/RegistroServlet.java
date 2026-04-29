package com.quimiedu.controller;

import com.quimiedu.dao.UsuarioDAO;
import com.quimiedu.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class RegistroServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String nombre = req.getParameter("nombre");
        String usuario = req.getParameter("usuario");
        String password = req.getParameter("password");
        String confirmar = req.getParameter("confirmar");

        if (nombre == null || nombre.trim().isEmpty()
                || usuario == null || usuario.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {
            req.setAttribute("error", "Completa todos los campos.");
            req.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirmar)) {
            req.setAttribute("error", "Las contraseñas no coinciden.");
            req.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(req, resp);
            return;
        }

        if (usuarioDAO.existeUsuario(usuario)) {
            req.setAttribute("error", "Ese usuario ya existe. Elige otro nombre de usuario.");
            req.getRequestDispatcher("/WEB-INF/views/registro.jsp").forward(req, resp);
            return;
        }

        Usuario nuevo = new Usuario();
        nuevo.setNombre(nombre.trim());
        nuevo.setUsuario(usuario.trim());
        nuevo.setPassword(password);
        nuevo.setRolId(1);
        nuevo.setActivo(true);
        usuarioDAO.guardar(nuevo);

        req.setAttribute("success", "Registro exitoso. Ahora puedes iniciar sesión.");
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }
}
