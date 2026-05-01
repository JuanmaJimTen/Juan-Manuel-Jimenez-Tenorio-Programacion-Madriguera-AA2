<%@ page import="com.jtjuanma.madriguera.model.Videojuego" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.VideojuegoDao" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<script>
    $(document).ready(function () {
        $("#save-button").click(function (event) {
            event.preventDefault();
            const form = $("#videojuego-form")[0];
            const data = new FormData(form);

            $("#save-button").prop("disabled", true);
            $.ajax({
                type: "POST",
                enctype: "multipart/form-data",
                url: "editar-videojuego",
                data: data,
                processData: false,
                contentType: false,
                success: function (data) {
                    $("#result").html(data);
                    $("#save-button").prop("disabled", false);
                },
                error: function (error) {
                    $("#result").html(error.responseText);
                    $("#save-button").prop("disabled", false);
                }
            });
        });
    });
</script>

<%
    String id = request.getParameter("id");
    String action = "Registrar";
    Videojuego videojuego = null;

    if (id!= null) {
        action="Editar";
        try {
            BaseDatos.conectar();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
        VideojuegoDao videojuegoDao = BaseDatos.jdbi.onDemand(VideojuegoDao.class);
        videojuego = videojuegoDao.getByIdVideojuego(Integer.parseInt(id));
    }
%>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <h2 class="mb-4"><%= action %> Videojuego</h2>

            <form id="videojuego-form" action="nuevo-videojuego" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label class="form-label">Nombre</label>
                    <input type="text" name="nombre" class="form-control"
                           value="<%= videojuego != null ? videojuego.getNombre() : "" %>">
                </div>
                <div class="mb-3">
                    <label class="form-label">Descripción</label>
                    <textarea name="descripcion"
                              class="form-control"><%=videojuego != null ? videojuego.getDescripcion() : "" %></textarea>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Precio</label>
                        <input type="number" step="0.01" name="precio" class="form-control"
                               value="<%= videojuego != null ? videojuego.getPrecio() : "" %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Stock</label>
                        <input type="number" name="stock" class="form-control"
                               value="<%= videojuego != null ? videojuego.getStock() : "" %>">
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label">Imagen del juego</label>
                    <input type="file" name="imagen" class="form-control" accept="image/*">
                    <% if (videojuego != null) { %>
                        <small class="text-muted">Imagen actual: <%= videojuego.getImagen() %></small>
                    <% } %>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Fecha de Lanzamiento</label>
                        <input type="date" name="fechaLanzamiento" class="form-control"
                               value="<%= videojuego != null ? videojuego.getFechaLanzamiento() : "" %>">
                    </div>
                    <div class="col-md-6 mb-3 pt-4">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="novedad" id="novedad"
                                <%= (videojuego != null && videojuego.isNovedad()) ? "checked" : "" %>>
                            <label class="form-check-label" for="novedad">¿Es novedad?</label>
                        </div>
                    </div>
                </div>

                <input type="hidden" name="id" value="<%= id %>">
                <input type="hidden" name="action" value="<%= action %>">

                <button id="save-button" class="btn btn-primary w-100"><%= action %> Videojuego</button>
            </form>
            <div id="result" class="mt-3"></div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>