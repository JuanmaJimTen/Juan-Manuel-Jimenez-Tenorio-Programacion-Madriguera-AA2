<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="includes/header.jsp"%>


<main>
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-md-4">
        <h2 class="text-center">Iniciar Sesión</h2>
        <%
          if (request.getParameter("error") != null) {
        %>
        <div class="alert alert-danger">Email o contraseña incorrectos</div>
        <%
          }
        %>
        <form action="login" method="post">
          <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Contraseña</label>
            <input type="password" name="contrasena" class="form-control" required>
          </div>
          <button type="submit" class="btn btn-primary w-100">Iniciar Sesión</button>
        </form>
      </div>
    </div>
  </div>
</main>
<%@include file="includes/footer.jsp"%>>