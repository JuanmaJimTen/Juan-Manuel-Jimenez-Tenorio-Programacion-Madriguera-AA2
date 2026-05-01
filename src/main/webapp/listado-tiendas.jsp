<%@ page import="java.util.List" %>
<%@ page import="com.jtjuanma.madriguera.model.Tienda" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.TiendaDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<%
    String buscarCiudad = request.getParameter("buscarCiudad");
    String buscarDireccion = request.getParameter("buscarDireccion");
    List<Tienda> todasTiendas = new ArrayList<>();

    try{
        BaseDatos.conectar();
        TiendaDao tiendaDao = jdbi.onDemand(TiendaDao.class);

        if (buscarCiudad != null && buscarDireccion != null) {
            todasTiendas.addAll(tiendaDao.getByCiudadYDireccion("%" + buscarCiudad + "%", "%" + buscarDireccion + "%"));
        } else {
            todasTiendas.addAll(tiendaDao.getAllTiendas());
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<main class="container py-5">
    <div class="d-flex justify-content-between">
        <h2>Nuestras Tiendas</h2>
        <%
            if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
        %>
        <a href="editar-tienda.jsp" class="btn btn-primary">Añadir Nueva Tienda</a>
        <%
            }
        %>
    </div>

    <form class="row g-3 mb-5 p-3" method="get">
        <div class="col-md-5">
            <input type="text" name="buscarCiudad" class="form-control" placeholder="Nombre de la Ciudad">
        </div>
        <div class="col-md-4">
            <input type="text" name="buscarDireccion" class="form-control" placeholder="Dirección...">
        </div>
        <div class="col-md-3">
            <button type="submit" class="btn btn-dark w-100">Filtrar Tiendas</button>
        </div>
    </form>

    <div class="row row-cols-1 row-cols-md-3">
        <%
            for (Tienda tienda : todasTiendas) {
        %>
        <div class="col">
            <div class="card h-100 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title fw-bold"><%= tienda.getCiudad() %></h5>
                    <p class="card-text text-muted">
                        <i><%= tienda.getDireccion() %> (<%= tienda.getCodigoPostal() %>)</i>
                    </p>
                    <div class="d-flex justify-content-between">
                        <a href="vista-tienda.jsp?id=<%= tienda.getId() %>" class="btn btn-sm btn-outline-primary">Ver detalles</a>

                        <% if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) { %>
                            <div class="btn-group">
                                <a href="editar-tienda.jsp?id=<%= tienda.getId() %>" class="btn btn-sm btn-warning">Editar</a>
                                <a href="borrar-tienda?id=<%= tienda.getId() %>"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('¿Estás seguro de eliminar esta tienda?')">Eliminar</a>
                            </div>
                        <% } %>
                    </div>
                  </div>
              </div>
            </div>
      <% } %>
    </div>
</main>

<%@include file="includes/footer.jsp"%>