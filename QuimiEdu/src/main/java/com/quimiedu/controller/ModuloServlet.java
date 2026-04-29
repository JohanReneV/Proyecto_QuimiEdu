package com.quimiedu.controller;

import com.quimiedu.dao.ModuloDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/modulos")
public class ModuloServlet extends HttpServlet {
    private final ModuloDAO moduloDAO = new ModuloDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id != null) {
            req.setAttribute("modulo", moduloDAO.buscar(Integer.parseInt(id)));
            req.getRequestDispatcher("/WEB-INF/views/estudiante/modulo.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("modulos", moduloDAO.listar());
        req.getRequestDispatcher("/WEB-INF/views/estudiante/modulos.jsp").forward(req, resp);
    }
}
