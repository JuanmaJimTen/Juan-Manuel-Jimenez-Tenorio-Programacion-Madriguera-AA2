package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.VideojuegoDao;
import com.jtjuanma.madriguera.model.Videojuego;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

import static com.jtjuanma.madriguera.dao.BaseDatos.jdbi;

@WebServlet("/editar-videojuego")
@MultipartConfig
public class EditarVideojuegoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getParameter("action");
        String id = request.getParameter("id");
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        float precio = Float.parseFloat(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        boolean novedad = request.getParameter("novedad") != null;

        String fechaStr = request.getParameter("fechaLanzamiento");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date fechaLanzamiento = null;

        try {
            fechaLanzamiento = sdf.parse(fechaStr);

            BaseDatos.conectar();
            VideojuegoDao videojuegoDao = jdbi.onDemand(VideojuegoDao.class);

            if (nombre.trim().isEmpty()) {
                enviarError(response, "El nombre no puede estar vacio");
                return;
            }
            if (precio <= 0) {
                enviarError(response, "El precio debe ser mayor a 0");
                return;
            }


            Part imagen = request.getPart("imagen");
            String imagenNombre = "no-imagen.png";

            if (imagen.getSize() > 0) {
                imagenNombre = imagen.getSubmittedFileName();
                String imagenRuta = "C:\\Users\\juanm\\Desktop\\DAM online San Valero\\1º Curso\\Programación\\apache-tomcat-11.0.18\\webapps\\madriguera-imagenes";
                InputStream inputStream = imagen.getInputStream();
                Files.copy(inputStream, Paths.get(imagenRuta + File.separator + imagenNombre));
            }

            if (action.equals("Registrar")) {
                if (videojuegoDao.getByNombreVideojuego(nombre) != null) {
                    enviarError(response, "Ya existe un videojuego con ese nombre");
                    return;
                }
                videojuegoDao.add(nombre, descripcion, precio, stock, fechaLanzamiento, novedad, imagenNombre);
                enviarExito(response, "Videojuego añadido correctamente");
            } else {
                if (imagen.getSize() == 0) {
                    Videojuego actual = videojuegoDao.getByIdVideojuego(Integer.parseInt(id));
                    imagenNombre = actual.getImagen();
                }
                videojuegoDao.modify(nombre, descripcion, precio, stock, fechaLanzamiento,
                        novedad, imagenNombre, Integer.parseInt(id));
                enviarExito(response, "Videojuego modificado correctamente");
            }
        } catch (Exception e) {
            e.printStackTrace();
            enviarError(response, "Error interno: " + e.getMessage());
        }
    }

    private void enviarExito(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-success'>" + message + "</div>");
    }

    private void enviarError(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-danger'>" + message + "</div>");
    }
}

