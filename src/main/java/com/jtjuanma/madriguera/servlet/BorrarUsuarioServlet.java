package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.UsuarioDao;
import com.jtjuanma.madriguera.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/borrar-usuario")
public class BorrarUsuarioServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            BaseDatos.conectar();
            UsuarioDao usuarioDao = jdbi.onDemand(UsuarioDao.class);
            usuarioDao.delete(id);

            //Se cierra sesión si se borra un usuario a sí mismo
            Usuario logueado = (Usuario) request.getSession().getAttribute("usuarioLogueado");

            if (logueado != null && logueado.getId() == id) {
                request.getSession().invalidate();
                response.sendRedirect("/madriguera");
                return;
            }
            //Si es ADMIN borrando a otro se queda en la lista
            response.sendRedirect("listado-usuarios.jsp");

        } catch (ClassNotFoundException cnfe) {
            cnfe.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
