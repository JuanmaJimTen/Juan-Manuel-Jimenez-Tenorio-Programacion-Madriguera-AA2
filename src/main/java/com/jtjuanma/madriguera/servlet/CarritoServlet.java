package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.model.Carrito;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet("/carrito-controller")
public class CarritoServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        List<Carrito> carritoSession = (List<Carrito>) session.getAttribute("carrito");
        if (carritoSession == null) {
            carritoSession = new ArrayList<>();
            session.setAttribute("carrito", carritoSession);
        }

        if (action.equals("add")) {
            int idProducto = Integer.parseInt(request.getParameter("idProducto"));
            float precioUnitario = Float.parseFloat(request.getParameter("precioTotal"));

            boolean existe = false;
            for (Carrito carrito : carritoSession) {

                if (carrito.getIdProducto() == idProducto) {
                    int nuevaCantidad = carrito.getCantidad() +1;
                    carrito.setCantidad(nuevaCantidad);
                    carrito.setPrecioTotal(precioUnitario *  nuevaCantidad);

                    existe = true;
                    break;
                }
            }

            if (!existe) {
                Carrito nuevo = new Carrito(0, null, 0, idProducto, precioUnitario,
                        1, new Date(), false);
                carritoSession.add(nuevo);
            }

        } else if (action.equals("delete")) {
            int indice = Integer.parseInt(request.getParameter("item"));
            carritoSession.remove(indice);
        }

        response.sendRedirect("carrito.jsp");
    }
}
