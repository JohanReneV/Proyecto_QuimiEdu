package com.quimiedu.controller;

import com.quimiedu.dao.ResultadoDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/docente/resultados")
public class DocenteServlet extends HttpServlet {
    private final ResultadoDAO resultadoDAO = new ResultadoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("resultados", resultadoDAO.todos());
        req.setAttribute("estadisticas", resultadoDAO.estadisticas());
        req.getRequestDispatcher("/WEB-INF/views/docente/resultados.jsp").forward(req, resp);
    }
}
