        <%@ page import="java.util.List" %>
<%@ page import="com.jtjuanma.madriguera.model.Carrito" %>
        <%@ page import="com.jtjuanma.madriguera.model.Videojuego" %>
        <%@ page import="com.jtjuanma.madriguera.dao.VideojuegoDao" %>
        <%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
        <%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
        <%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<%
    List<Carrito> lista = (List<Carrito>) session.getAttribute("carrito");
%>

<main class="container py-5">
    <h2>Mi Carrito</h2>
    <table class="table table-striped">
        <thead class="table-dark">
            <tr>
                <th>Nombre</th>
                <th>Cantidad</th>
                <th>Precio</th>
                <th>Quitar Videojuego</th>
            </tr>
        </thead>
        <%
            Carrito carrito = null;
            int i = 0;
            float sumaTotal = 0;
            VideojuegoDao videojuegoDao = null;

            try {
                BaseDatos.conectar();
                videojuegoDao = jdbi.onDemand(VideojuegoDao.class);
            } catch (ClassNotFoundException cnfe) {
                cnfe.printStackTrace();
            }

            if (lista != null) {

                for (i = 0; i < lista.size(); i++) {
                    carrito = lista.get(i);

                    Videojuego videojuego = videojuegoDao.getByIdVideojuego(carrito.getIdProducto());
                    sumaTotal += carrito.getPrecioTotal();

        %>
        <tr>
            <td><%= videojuego.getNombre() %></td>
            <td><%= carrito.getCantidad() %></td>
            <td><%= carrito.getPrecioTotal() %></td>
            <td>
                <a href="carrito-controller?action=delete&item=<%=i%>" class="btn btn-danger">Quitar</a>
            </td>
        </tr>
        <% } }%>
    </table>

    <div class="d-flex justify-content-between">
        <h3>Total Compra: <span class="text-success"><%= sumaTotal %></span></h3>
        <a href="finalizar-compra" class="btn btn-success">Confirmar y Comprar</a>
    </div>
</main>

<%@include file="includes/footer.jsp"%>