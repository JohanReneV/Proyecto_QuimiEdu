package com.quimiedu.filter;

import com.quimiedu.model.Usuario;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter(urlPatterns = {"/dashboard", "/modulos", "/evaluacion", "/resultado", "/docente/*", "/admin/*"})
public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        Usuario usuario = (Usuario) req.getSession().getAttribute("usuario");
        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String uri = req.getRequestURI();
        String rol = usuario.getRolNombre();
        if (uri.contains("/admin/") && !"admin".equals(rol)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if (uri.contains("/docente/") && !("docente".equals(rol) || "admin".equals(rol))) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if ((uri.endsWith("/modulos") || uri.endsWith("/evaluacion")) && !"estudiante".equals(rol)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        chain.doFilter(request, response);
    }
}
