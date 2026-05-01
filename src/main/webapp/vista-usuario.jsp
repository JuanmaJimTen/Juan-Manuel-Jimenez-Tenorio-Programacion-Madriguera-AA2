<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">Ficha de Usuario</h3>
                </div>
                <div class="card-body">
                    <h2 class="display-6"><%= usuarioLogueado.getNombreCompleto() %></h2>
                    <hr>
                    <div class="row">
                        <div class="col-sm-4 fw-bold">Email:</div>
                        <div class="col-sm-8"><%= usuarioLogueado.getEmail() %></div>
                    </div>
                    <div class="row mt-2">
                        <div class="col-sm-4 fw-bold">Dirección:</div>
                        <div class="col-sm-8"><%= usuarioLogueado.getDireccion() %> (CP: <%= usuarioLogueado.getCodigoPostal() %>)</div>
                    </div>
                    <div class="row mt-2">
                        <div class="col-sm-4 fw-bold">Saldo actual:</div>
                        <div class="col-sm-8 text-success fw-bold"><%= usuarioLogueado.getSaldoCuenta() %> €</div>
                    </div>
                    <div class="row mt-2">
                        <div class="col-sm-4 fw-bold">Rol de Usuario:</div>
                        <div class="col-sm-8"><%= usuarioLogueado.getRol() %></div>
                    </div>
                    <div class="row mt-2">
                        <div class="col-sm-4 fw-bold">Fecha de Nacimiento:</div>
                        <div class="col-sm-8"><%= usuarioLogueado.getFechaNacimiento() %></div>
                    </div>
                    <div class="mt-4 d-flex gap-2">
                        <a href="editar-usuario.jsp" class="btn btn-warning">Editar mis datos</a>
                        <a href="borrar-usuario?id=<%= usuarioLogueado.getId() %>"
                           class="btn btn-danger"
                           onclick="return confirm('¿Estás seguro de que quieres eliminar tu cuenta?')">Eliminar cuenta</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<%@include file="includes/footer.jsp"%>