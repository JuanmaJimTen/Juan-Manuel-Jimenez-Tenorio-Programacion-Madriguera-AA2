package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.UsuarioDao;
import com.jtjuanma.madriguera.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String contrasena = request.getParameter("contrasena");

        try {
            BaseDatos.conectar();
            UsuarioDao usuarioDao = BaseDatos.jdbi.onDemand(UsuarioDao.class);
            //Buscamos al usuario que se quiere loguear
            Usuario usuario = usuarioDao.login(email, contrasena);

            if (usuario != null) {
                //Guardar objeto usuario en la sesión
                HttpSession session = request.getSession();
                session.setAttribute("usuarioLogueado", usuario);

                response.sendRedirect("index.jsp");
            } else{
                response.sendRedirect("login.jsp?error=1");
            }
        } catch (ClassNotFoundException cnfe) {
            cnfe.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
