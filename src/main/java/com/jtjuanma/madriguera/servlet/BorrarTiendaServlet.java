package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.TiendaDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/borrar-tienda")
public class BorrarTiendaServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {

            BaseDatos.conectar();
            TiendaDao tiendaDao = jdbi.onDemand(TiendaDao.class);
            tiendaDao.delete(id);
            response.sendRedirect("listado-tiendas.jsp");

        }catch (ClassNotFoundException cnfe){
            cnfe.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
