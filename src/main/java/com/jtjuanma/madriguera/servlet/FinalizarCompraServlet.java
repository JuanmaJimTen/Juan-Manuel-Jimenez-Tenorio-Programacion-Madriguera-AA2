package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.CarritoDao;
import com.jtjuanma.madriguera.model.Carrito;
import com.jtjuanma.madriguera.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/finalizar-compra")
public class FinalizarCompraServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession sesion = request.getSession();

        Usuario usuario = (Usuario) sesion.getAttribute("usuarioLogueado");
        List<Carrito> carritoSession = (List<Carrito>) sesion.getAttribute("carrito");

        if (usuario == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if (carritoSession == null || carritoSession.isEmpty()) {
            response.sendRedirect("index.jsp");
            return;
        }

        try {
            BaseDatos.conectar();
            CarritoDao carritoDao = jdbi.onDemand(CarritoDao.class);

            String codigoFactura = "FAC-" + UUID.randomUUID().toString();

            for (Carrito item : carritoSession) {
                carritoDao.add(codigoFactura, usuario.getId(), item.getIdProducto(), item.getPrecioTotal(),
                        item.getCantidad(), new Date(), false);
            }

            sesion.removeAttribute("carrito");

            response.sendRedirect("index.jsp?compra=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
