package com.quimiedu.controller;

import com.quimiedu.dao.ModuloDAO;
import com.quimiedu.dao.PreguntaDAO;
import com.quimiedu.model.Pregunta;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/preguntas")
public class AdminPreguntaServlet extends HttpServlet {
    private final PreguntaDAO preguntaDAO = new PreguntaDAO();
    private final ModuloDAO moduloDAO = new ModuloDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accion = req.getParameter("accion");
        if ("editar".equals(accion)) {
            Pregunta p = preguntaDAO.buscar(Integer.parseInt(req.getParameter("id")));
            p.setRespuestas(preguntaDAO.respuestas(p.getId()));
            req.setAttribute("edit", p);
        }
        if ("eliminar".equals(accion)) {
            preguntaDAO.eliminar(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/admin/preguntas");
            return;
        }
        req.setAttribute("modulos", moduloDAO.listar());
        req.setAttribute("preguntas", preguntaDAO.listar());
        req.getRequestDispatcher("/WEB-INF/views/admin/preguntas.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Pregunta p = new Pregunta();
        String id = req.getParameter("id");
        if (id != null && !id.trim().isEmpty()) p.setId(Integer.parseInt(id));
        p.setModuloId(Integer.parseInt(req.getParameter("moduloId")));
        p.setEnunciado(req.getParameter("enunciado"));
        p.setRetroalimentacion(req.getParameter("retroalimentacion"));
        String[] respuestas = req.getParameterValues("respuesta");
        int correcta = Integer.parseInt(req.getParameter("correcta"));
        if (p.getId() > 0) preguntaDAO.actualizarConRespuestas(p, respuestas, correcta);
        else preguntaDAO.guardarConRespuestas(p, respuestas, correcta);
        resp.sendRedirect(req.getContextPath() + "/admin/preguntas");
    }
}
