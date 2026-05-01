<%@ page import="com.jtjuanma.madriguera.model.Videojuego" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.VideojuegoDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Videojuego videojuego = null;

    try {
        BaseDatos.conectar();
        VideojuegoDao videojuegoDao = jdbi.onDemand(VideojuegoDao.class);
        videojuego = videojuegoDao.getByIdVideojuego(id);
    } catch (ClassNotFoundException cnfe) {
        cnfe.printStackTrace();
    }
%>

<main>
    <div class="container py-5">
        <div class="row">
            <div class="col-md-6 mb-4">
                <img width="600" height="400" alt="<%= videojuego.getNombre() %>" src="../madriguera-imagenes/<%=videojuego.getImagen()%>"
                     class="img-fluid rounded shadow" alt="<%= videojuego.getNombre() %>"/>

            </div>

            <div class="col-md-6">
                <h1 class="dispplay-4 fw-bold"><%= videojuego.getNombre() %></h1>
                <p class="text-muted small">Fecha de lanzamiento: <%=videojuego.getFechaLanzamiento()%></p>
                <%
                    if (videojuego.isNovedad()) {
                %>
                <span class="badge bg-primary mt-2 p-2">¡¡Nuevo!!</span>
                <%
                    }
                %>
                <h3 class="text-primary my-4"><%= videojuego.getPrecio() %> €</h3>

                <div class="mb-4">
                    <label class="fw-bold">Descripción</label>
                    <p><%= videojuego.getDescripcion() %></p>
                </div>

                <%
                    if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
                %>

                <div class="alert alert-info py-2">
                    <strong>Stock en almacén:</strong> <%= videojuego.getStock() %> unidades
                </div>

                <%
                    }
                %>

                <div class="d-grid gap-2 d-md-flex justify-content-md-start mt-4">
                    <%
                        if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("USER")) {
                    %>
                    <a href="carrito.jsp?add=<%= videojuego.getId() %>" class="btn btn-success btn-lg px-4 me-md-2">
                        <i class="bi bi-cart-plus"></i> Enviar al carrito
                    </a>
                    <%
                        }
                    %>

                    <%
                        if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
                    %>
                    <a href="editar-videojuego.jsp?id=<%= videojuego.getId() %>" class="btn btn-warning px-4">Editar</a>
                    <a href="borrar-videojuego?id=<%= videojuego.getId() %>"
                       class="btn btn-danger px-4"
                       onclick="return confirm('¿Estás seguro de eliminar este videojuego?')">Eliminar</a>
                    <%
                        }
                    %>

                    <a href="index.jsp" class="btn btn-outline-secondary px-4">Volver al catálogo</a>
                </div>

            </div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>