<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<script>
  $(document).ready(function () {
    $("#save-button").click(function (event) {
      event.preventDefault();
      const form = $("#usuario-form")[0];
      const data = new FormData(form);

      $("#save-button").prop("disabled", true);
      $.ajax({
        type: "POST",
        url: "usuario-controller",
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
    <div class="col-md-6">

      <%
        //Decidimos si estamos editando el perfil propio o registrando uno nuevo
        String action = null;
        if (usuarioLogueado == null) {
          action = "Registrarse";
        } else {
          action = "Editar";
        }

        String titulo = null;
        if (usuarioLogueado == null) {
          titulo = "Crea tu cuenta";
        } else {
          titulo = "Mi Perfil";
        }

        //Si estamos editando, usamos los datos del usuario de la sesión
        Usuario user = null;
        if (usuarioLogueado != null) {
          user = usuarioLogueado;
        } else {
          user = null;
        }
      %>

      <h2 class="mb-4"><%= titulo %></h2>
      <form id="usuario-form" method="post">
        <div class="mb-3">
          <label class="form-label">Nombre y Apellidos Completo</label>
          <input type="text" name="nombreCompleto" class="form-control"
                 value="<%= user != null ? user.getNombreCompleto() : "" %>" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Email</label>
          <input type="email" name="email" class="form-control" value="<%= user != null ? user.getEmail() : "" %>">
        </div>
        <div class="mb-3">
          <label class="form-label">Contraseña</label>
          <input type="password" name="contrasena" class="form-control"
                 value="<%= user != null ? user.getContrasena() : "" %>">
        </div>
        <div class="row">
          <div class="col-md-8 mb-3">
            <label class="form-label">Dirección</label>
            <input type="text" name="direccion" class="form-control"
                   value="<%= user != null ? user.getDireccion() : "" %>" required>
          </div>
          <div class="col-md-4 mb-3">
            <label class="form-label">Código Postal</label>
            <input type="number" name="cp" class="form-control"
                   value="<%= user != null ? user.getCodigoPostal() : "" %>" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Tipo de Usuario (Rol)</label>
            <select name="rol" class="form-select">
              <option value="USER">Usuario Normal</option>
              <option value="ADMIN">Administrador</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Fecha de Nacimiento</label>
            <input type="date" name="fechaNacimiento" class="form-control"
                   value="<%= user != null ? user.getFechaNacimiento() : "" %>">
          </div>
          <div class="mb-3">
            <label class="form-label">Saldo de la cuenta (€)</label>
            <input type="number" step="0.01" name="saldoCuenta" class="form-control"
                   value="<%= user != null ? user.getSaldoCuenta() : "0.0" %>">
          </div>
          <button id="save-button" class="btn btn-success w-100"><%= action %></button>

          <input type="hidden" name="id" value="<%= user != null ? user.getId() : "" %>">
          <input type="hidden" name="action" value="<%= action %>">

      </form>
      <div id="result" class="mt-3"></div>
    </div>
  </div>
</main>

<%@include file="includes/footer.jsp"%>