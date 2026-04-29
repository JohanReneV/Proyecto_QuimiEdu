package com.quimiedu.controller;

import com.quimiedu.dao.ModuloDAO;
import com.quimiedu.dao.PreguntaDAO;
import com.quimiedu.dao.ResultadoDAO;
import com.quimiedu.model.Pregunta;
import com.quimiedu.model.Respuesta;
import com.quimiedu.model.Usuario;
import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/evaluacion")
public class EvaluacionServlet extends HttpServlet {
    private final PreguntaDAO preguntaDAO = new PreguntaDAO();
    private final ModuloDAO moduloDAO = new ModuloDAO();
    private final ResultadoDAO resultadoDAO = new ResultadoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int moduloId = Integer.parseInt(req.getParameter("moduloId"));
        req.setAttribute("modulo", moduloDAO.buscar(moduloId));
        req.setAttribute("preguntas", preguntaDAO.aleatoriasPorModulo(moduloId, 5));
        req.getRequestDispatcher("/WEB-INF/views/estudiante/evaluacion.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Usuario usuario = (Usuario) req.getSession().getAttribute("usuario");
        int moduloId = Integer.parseInt(req.getParameter("moduloId"));
        String[] preguntaIds = req.getParameterValues("preguntaId");
        int correctas = 0;
        List<Map<String, Object>> retro = new ArrayList<>();

        if (preguntaIds != null) {
            for (String preguntaId : preguntaIds) {
                String respuestaId = req.getParameter("respuesta_" + preguntaId);
                Respuesta respuesta = respuestaId == null ? null : preguntaDAO.buscarRespuesta(Integer.parseInt(respuestaId));
                Pregunta pregunta = preguntaDAO.buscar(Integer.parseInt(preguntaId));
                boolean ok = respuesta != null && respuesta.isCorrecta();
                if (ok) correctas++;
                Map<String, Object> item = new HashMap<>();
                item.put("pregunta", pregunta);
                item.put("respuesta", respuesta);
                item.put("correcta", ok);
                retro.add(item);
            }
        }
        int total = preguntaIds == null ? 0 : preguntaIds.length;
        double calificacion = total == 0 ? 0 : (correctas * 5.0 / total);
        resultadoDAO.guardarResultado(usuario.getId(), moduloId, calificacion, correctas, total);
        req.setAttribute("modulo", moduloDAO.buscar(moduloId));
        req.setAttribute("retroalimentacion", retro);
        req.setAttribute("calificacion", calificacion);
        req.setAttribute("correctas", correctas);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/WEB-INF/views/estudiante/resultado.jsp").forward(req, resp);
    }
}
