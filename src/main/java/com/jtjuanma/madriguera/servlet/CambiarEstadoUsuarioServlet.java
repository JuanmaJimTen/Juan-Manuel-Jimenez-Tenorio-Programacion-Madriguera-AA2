package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.UsuarioDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/cambiar-estado-usuario")
public class CambiarEstadoUsuarioServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean nuevoEstado = Boolean.parseBoolean(request.getParameter("nuevoEstado"));

        try {
            BaseDatos.conectar();
            UsuarioDao usuarioDao = jdbi.onDemand(UsuarioDao.class);
            usuarioDao.setActivo(nuevoEstado, id);

            response.sendRedirect("listado-usuarios.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

}
