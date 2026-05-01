package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.TiendaDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/editar-tienda")
@MultipartConfig
public class EditarTiendaServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");
        String ciudad = request.getParameter("ciudad");
        String direccion = request.getParameter("direccion");
        String cpStr = request.getParameter("codigoPostal");
        String superficieStr = request.getParameter("superficieM2");
        boolean abiertoFindes = request.getParameter("abiertoFindes") != null;
        String fechaStr = request.getParameter("fechaApertura");

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date fechaApertura = null;

        try {
            if (ciudad ==null ||  ciudad.trim().isEmpty()) {
                enviarError(response, "La ciudad es obligatoria");
                return;
            }

            if (direccion ==null || direccion.trim().isEmpty()) {
                enviarError(response, "La direccion es obligatoria");
                return;
            }

            if (cpStr == null || cpStr.trim().isEmpty()) {
                enviarError(response, "El código postal es obligatorio");
                return;

            } else if (superficieStr == null || superficieStr.trim().isEmpty()) {
                enviarError(response, "La superficie es obligatoria");
                return;
            }

            int cp = Integer.parseInt(cpStr);
            fechaApertura = sdf.parse(fechaStr);
            float superficieM2 = Float.parseFloat(superficieStr);

            BaseDatos.conectar();
            TiendaDao tiendaDao = jdbi.onDemand(TiendaDao.class);

            if (action.equals("Registrar")) {

                tiendaDao.add(ciudad, cp, direccion, abiertoFindes, fechaApertura, superficieM2);
                enviarExito(response, "Tienda registrada con éxito");
            } else {

                int id = Integer.parseInt(idStr);
                tiendaDao.modify(ciudad, cp, direccion, abiertoFindes, fechaApertura, superficieM2, id);
                enviarExito(response, "Tienda modificada  correctamente");
            }

        } catch (Exception e) {
            e.printStackTrace();
            enviarError(response, "Error en el servidor" + e.getMessage());
        }
    }

    private void enviarExito(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-success'>" + message + "</div>");
    }

    private void enviarError(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-danger'>" + message + "</div>");
    }
}
