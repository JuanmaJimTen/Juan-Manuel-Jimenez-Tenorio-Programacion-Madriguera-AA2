<%@ page import="com.jtjuanma.madriguera.model.Tienda" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.TiendaDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Tienda tienda = null;

    try {
        BaseDatos.conectar();
        TiendaDao tiendaDao = jdbi.onDemand(TiendaDao.class);
        tienda = tiendaDao.getByIdTienda(id);
    } catch (ClassNotFoundException cnfe) {
        cnfe.printStackTrace();
    }
%>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-lg border-0">
                <div class="card-header bg-dark text-white p-4">
                    <h1 class="display-5 mb-0">Tienda de <%= tienda.getCiudad() %></h1>
                </div>

                <div class="card-body p-5">
                    <div class="row mb-4">
                        <div class="col-sm-4 text-muted fw-bold">Dirección:</div>
                        <div class="col-sm-8 fs-5"><%= tienda.getDireccion() %></div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-sm-4 text-muted fw-bold">Código Postal:</div>
                        <div class="col-sm-8 fs-5"><%= tienda.getCodigoPostal()%></div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-sm-4 text-muted fw-bold">Fecha de apertura:</div>
                        <div class="col-sm-8 fs-5"><%= tienda.getFechaApertura() %></div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-sm-4 text-muted fw-bold">Superficie:</div>
                        <div class="col-sm-8 fs-5"><%= tienda.getSuperficieM2() %> m2</div>
                    </div>

                    <div class="col-sm-8 fs-5">
                        <%
                            if (tienda.isAbiertoFindes()) {
                        %>
                        <span class="badge text-bg-success">¡Abierto los findes!</span>
                        <%
                            }
                        %>
                    </div>

                    <div class="d-flex gap-3 mt-4">
                        <a href="listado-tiendas.jsp" class="btn btn-outline-secondary px-4">
                            Volver al listado
                        </a>

                        <% if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) { %>
                        <a href="editar-tienda.jsp?id=<%= tienda.getId() %>" class="btn btn-warning px-4">
                            Editar Tienda
                        </a>
                        <a href="borrar-tienda?id=<%= tienda.getId() %>"
                           class="btn btn-danger px-4"
                           onclick="return confirm('¿Estás seguro de que quieres eliminar esta tienda?')">
                            Eliminar Tienda
                        </a>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>