<%@ page import="com.jtjuanma.madriguera.model.Tienda" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.TiendaDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<script>
    $(document).ready(function () {
        $("#save-button").click(function (event) {
            event.preventDefault();
            const form = $("#tienda-form")[0];
            const data = new FormData(form);

            $("#save-button").prop("disabled", true);
            $.ajax({
                type: "POST",
                url: "editar-tienda",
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

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <%
                String id = request.getParameter("id");
                String action = "Registrar";
                Tienda tienda = null;

                if (id != null) {
                    action = "Editar";
                    try {
                        BaseDatos.conectar();
                        TiendaDao tiendaDao = jdbi.onDemand(TiendaDao.class);
                        tienda = tiendaDao.getByIdTienda(Integer.parseInt(id));
                    } catch (ClassNotFoundException cnfe) {
                        cnfe.printStackTrace();
                    }
                }
            %>

            <h2 class="mb-4"><%= action %> Tienda</h2>

            <form id="tienda-form" method="post">
                <div class="mb-3">
                    <label class="form-label">Ciudad</label>
                    <input type="text" name="ciudad" class="form-control"
                           value="<%= tienda != null ? tienda.getCiudad() : ""%>">
                </div>

                <div class="mb-3">
                    <label class="form-label">Dirección</label>
                    <input type="text" name="direccion" class="form-control"
                           value="<%= tienda != null ? tienda.getDireccion() : "" %>">
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Código Postal</label>
                        <input type="number" name="codigoPostal" class="form-control"
                               value="<%= tienda != null ? tienda.getCodigoPostal() : "" %>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Superficie (m²)</label>
                        <input type="number" step="0.01" name="superficieM2" class="form-control"
                               value="<%= tienda != null ? tienda.getSuperficieM2() : "" %>">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Fecha de Apertura</label>
                        <input type="date" name="fechaApertura" class="form-control"
                               value="<%= tienda != null ? tienda.getFechaApertura() : "" %>">
                    </div>
                    <div class="col-md-6 mb-3 pt-4">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="abiertoFindes" id="abiertoFindes"
                              <%= (tienda != null && tienda.isAbiertoFindes()) ? "checked" : "" %>>
                            <label class="form-check-label" for="abiertoFindes">¿Abre los fines de semana?</label>
                        </div>
                    </div>
                </div>

                <input type="hidden" name="id" value="<%= id != null ? id : ""%>">
                <input type="hidden" name="action" value="<%= action %>">

                <button id="save-button" class="btn btn-primary w-100"><%= action %> Tienda</button>
            </form>
            <div id="result" class="mt-3"></div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>