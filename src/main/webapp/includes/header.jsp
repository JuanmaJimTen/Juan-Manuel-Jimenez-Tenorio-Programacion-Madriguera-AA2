<%@ page import="com.jtjuanma.madriguera.model.Usuario" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!doctype html>
<html lang="en" data-bs-theme="auto">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="description" content="" />
    <title>La Madriguera</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>
<body>
<%
    Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
%>
<header data-bs-theme="dark">
    <nav class="navbar navbar-expand-md navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/madriguera">La Madriguera</a>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <ul class="navbar-nav me-auto mb-2 mb-md-0">
                    <li class="nav-item">
                        <a class="nav-link active" href="listado-tiendas.jsp">Tiendas</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="carrito.jsp">Carrito</a>
                    </li>
                    <%
                        if (usuarioLogueado == null) {
                    %>
                    <li class="nav-item">
                        <a class="nav-link active" href="login.jsp">Iniciar Sesión</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="editar-usuario.jsp">Regístrate</a>
                    </li>
                    <%
                        } if (usuarioLogueado != null) {
                    %>
                    <li class="nav-item">
                        <a class="nav-link active" href="editar-usuario.jsp"><%= usuarioLogueado.getNombreCompleto()%></a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="logout">Cerrar Sesión</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="vista-usuario.jsp">Mi Perfil</a>
                    </li>
                    <%
                        } if (usuarioLogueado != null && usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
                    %>
                    <li class="nav-item">
                        <a class="nav-link active" href="listado-usuarios.jsp">Lista Usuarios</a>
                    </li>
                    <%
                        }
                    %>
                </ul>
            </div>
        </div>
    </nav>
</header>