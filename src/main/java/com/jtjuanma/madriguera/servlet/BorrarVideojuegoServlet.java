package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.VideojuegoDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/borrar-videojuego")
public class BorrarVideojuegoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            BaseDatos.conectar();
            VideojuegoDao videojuegoDao = jdbi.onDemand(VideojuegoDao.class);
            videojuegoDao.delete(id);

            response.sendRedirect("/madriguera");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
