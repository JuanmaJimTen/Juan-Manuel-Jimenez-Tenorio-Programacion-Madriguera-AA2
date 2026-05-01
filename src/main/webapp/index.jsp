<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.model.Videojuego" %>
<%@ page import="com.jtjuanma.madriguera.dao.VideojuegoDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="includes/header.jsp"%>
<main>
    <section class="py-5 text-center container">
        <div class="row py-lg-5">
            <div class="col-lg-6 col-md-8 mx-auto">
                <h1 class="fw-light">La Madriguera</h1>
                <p class="lead text-body-primary">
                    Bienvenid@s a La Madriguera, esperamos que nuestros videojuegos os gusten
                </p>
                <%
                    if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
                %>
                <p>
                    <a href="editar-videojuego.jsp" class="btn btn-primary my-2">Nuevo Videojuego</a>
                </p>
                <%
                    }
                %>
                <%
                    if (request.getParameter("registro") !=null && request.getParameter("registro").equals("success")) {
                %>
                <div class="alert alert-success">¡Registro completado con éxito!</div>
                <%
                    }
                %>
                <%
                    if ("success".equals(request.getParameter("compra"))) {
                %>
                <div class="alert alert-success">
                    ¡Compra realizada con éxito! Tu pedido se está procesando.
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </section>
    <div class="album py-5 bg-body-tertiary">
        <div class="container">
            <div class="container mb-4">
                <form class="row g-3 bg-light p-3" method="get" action="index.jsp">
                    <div class="col-md-5">
                        <input type="text" name="buscarNombre" class="form-control" placeholder="Nombre del juego...">
                    </div>
                    <div class="col-md-4">
                        <input type="number" step="0.01" name="precioMax" class="form-control"
                               placeholder="Precio máximo (€)" required>
                    </div>
                    <div class="col-md-3">
                        <button type="submit" class="btn btn-primary w-100">Filtrar Catálogo</button>
                    </div>
                </form>
            </div>
            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">
                <%
                    String buscarNombre = request.getParameter("buscarNombre");
                    String precioMaxStr = request.getParameter("precioMax");
                    List<Videojuego> todosVideojuegos = new ArrayList<>();

                    try {
                        BaseDatos.conectar();
                        VideojuegoDao videojuegoDao = jdbi.onDemand(VideojuegoDao.class);

                        if (buscarNombre != null && precioMaxStr != null && !precioMaxStr.isEmpty()) {
                            float precioMax = Float.parseFloat(precioMaxStr);
                            todosVideojuegos.addAll(videojuegoDao.getByNombreYPrecio("%" + buscarNombre + "%", precioMax));
                        } else {
                            todosVideojuegos.addAll(videojuegoDao.getAllVideojuegos());
                        }
                    } catch (ClassNotFoundException cnfe) {
                        cnfe.printStackTrace();
                    }

                    for (Videojuego videojuego : todosVideojuegos) {
                %>
                <div class="col">
                    <div class="card shadow-sm">
                        <a href="vista-videojuego.jsp?id=<%= videojuego.getId() %>">
                            <img src="../madriguera-imagenes/<%= videojuego.getImagen() %>" width="420" height="250">
                        </a>
                        <div class="card-body">
                            <p class="card-text">
                                <%= videojuego.getNombre() %>
                            </p>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="btn-group">
                                    <%
                                        if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
                                    %>
                                    <a href="editar-videojuego.jsp?id=<%= videojuego.getId() %>"
                                       type="button" class="btn btn-sm btn-outline-warning">
                                        Editar
                                    </a>
                                    <a href="borrar-videojuego?id=<%= videojuego.getId() %>"
                                       type="button" class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('¿Estás seguro de eliminar este videojuego?')">
                                        Eliminar
                                    </a>
                                    <%
                                        } if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("USER")) {
                                    %>
                                    <a href="carrito-controller?action=add&idProducto=<%= videojuego.getId() %>&precioTotal=<%= videojuego.getPrecio() %>"
                                       type="button" class="btn btn-sm btn-outline-success">
                                        Enviar al carrito
                                    </a>
                                    <%
                                        }
                                    %>
                                </div>
                                <small class="text-body-secondary"><%= videojuego.getPrecio() %> €</small>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        </div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>