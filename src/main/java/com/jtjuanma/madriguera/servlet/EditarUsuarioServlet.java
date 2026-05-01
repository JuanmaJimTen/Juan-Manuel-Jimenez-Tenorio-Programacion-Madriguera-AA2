package com.jtjuanma.madriguera.servlet;

import com.jtjuanma.madriguera.dao.BaseDatos;
import com.jtjuanma.madriguera.dao.UsuarioDao;
import com.jtjuanma.madriguera.model.Usuario;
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

@WebServlet("/usuario-controller")
@MultipartConfig
public class EditarUsuarioServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");
        String nombreCompleto = request.getParameter("nombreCompleto");
        String email = request.getParameter("email");
        String contrasena = request.getParameter("contrasena");
        float saldoCuenta = Float.parseFloat(request.getParameter("saldoCuenta"));
        String direccion = request.getParameter("direccion");
        int cp = Integer.parseInt(request.getParameter("cp"));
        String rol = request.getParameter("rol"); //ADMIN o USER
        String fechaStr = request.getParameter("fechaNacimiento");

        //Nos aseguramos de que la fecha esté bien y se parsea a Date
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date fechaNacimiento = null;
        try {
            fechaNacimiento = sdf.parse(fechaStr);

            BaseDatos.conectar();
            UsuarioDao usuarioDao = jdbi.onDemand(UsuarioDao.class);

            //Validación de campos

            if (email == null || email.trim().isEmpty()) {
                enviarError(response, "El email es obligatorio");
                return;
            }
            if (contrasena == null || contrasena.length() < 4) {
                enviarError(response, "La contraseña debe tener al menos 4 caracteres");
                return;
            }

            if (action.equals("Registrarse")) {
                //Registro
                usuarioDao.add(nombreCompleto, email, contrasena, true, rol, saldoCuenta, cp, direccion, fechaNacimiento);

                //Hacemos que el usuario se quede logueado con su cuenta
                Usuario registrado = usuarioDao.login(email, contrasena);
                request.getSession().setAttribute("usuarioLogueado", registrado);

                enviarExito(response, "¡Bienvenido! Registro completado. Ya puedes acceder a toda la tienda.");
            } else {
                //Edición
                int id = Integer.parseInt(idStr);

                Usuario actual = usuarioDao.getByIdUsuario(id);
                usuarioDao.modify(nombreCompleto, email, contrasena, true, rol, saldoCuenta,  cp, direccion,
                        fechaNacimiento, id);

                //Actualizamos el objeto para que se vean los cambios en el header
                Usuario actualizado = usuarioDao.getByIdUsuario(id);
                request.getSession().setAttribute("usuarioLogueado", actualizado);

                enviarExito(response, "Perfil actualizado correctamente");
            }

        } catch (Exception e) {
            e.printStackTrace();
            enviarError(response, "Error en el servidor: " + e.getMessage());
        }
    }

    private void enviarExito(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-success'>" + message + "</div>");
    }

    private void enviarError(HttpServletResponse response, String message) throws IOException {
        response.getWriter().println("<div class='alert alert-danger'>" + message + "</div>");
    }
}
