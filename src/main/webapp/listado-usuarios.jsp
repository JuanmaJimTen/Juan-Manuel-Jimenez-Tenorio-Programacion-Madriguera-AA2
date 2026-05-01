<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.jtjuanma.madriguera.dao.BaseDatos" %>
<%@ page import="com.jtjuanma.madriguera.dao.UsuarioDao" %>
<%@ page import="static com.jtjuanma.madriguera.dao.BaseDatos.jdbi" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@include file="includes/header.jsp"%>

<%
    if (usuarioLogueado == null || !usuarioLogueado.getRol().equalsIgnoreCase("ADMIN")) {
        response.sendRedirect("index.jsp");
        return;
    }

    String buscarEmail = request.getParameter("buscarEmail");
    String buscarRol = request.getParameter("buscarRol");
    List<Usuario> todosUsuarios = new ArrayList<>();

    try{
        BaseDatos.conectar();
        UsuarioDao usuarioDao = jdbi.onDemand(UsuarioDao.class);

        if(buscarEmail !=null && buscarRol != null) {
            todosUsuarios.addAll(usuarioDao.getByEmailYRol("%" + buscarEmail + "%", buscarRol));
        } else {
            todosUsuarios.addAll(usuarioDao.getAllUsuarios());
        }
    } catch (ClassNotFoundException cnfe) {
        cnfe.printStackTrace();
    }
%>

<main class="container py-5">
    <h2 class="mb-4">Gestión de Usuarios</h2>
    <form class="row g-3 p-3" method="get" action="listado-usuarios.jsp">
        <div class="col-md-6">
            <input type="text" name="buscarEmail" class="form-control" placeholder="Buscar por email...">
        </div>
        <div class="col-md-4">
            <select name="buscarRol" class="form-select">
                <option value="%">Todos los roles</option>
                <option value="USER">Usuario Normal</option>
                <option value="ADMIN">Administrador</option>
            </select>
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-outline-dark w-100">Buscar</button>
        </div>
    </form>
    <div class="table-responsive">
        <table class="table table-striped">
            <thead class="table-dark">
            <tr>
                <th>Nombre</th>
                <th>Email</th>
                <th>Contraseña</th>
                <th>Rol</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
            </thead>
            <tbody>
                <%
                    for (Usuario usuario : todosUsuarios) {
                %>

                <tr>
                    <td><%= usuario.getNombreCompleto() %></td>
                    <td><%= usuario.getEmail() %></td>
                    <td><%= usuario.getContrasena()%></td>
                    <td>
                        <span class="badge bg-info"><%= usuario.getRol()%></span>
                    </td>
                    <td>
                        <% if (usuario.isActivo()) { %>
                        <span class="badge bg-success">Activo</span>
                        <% } else { %>
                        <span class="badge bg-danger">Baneado</span>
                        <% } %>
                    </td>
                    <td>
                        <div class="btn-group">
                            <a href="cambiar-estado-usuario?id=<%= usuario.getId() %>&nuevoEstado=<%= !usuario.isActivo() %>"
                               class="btn btn-sm btn-outline-danger">
                                <% if (usuario.isActivo()) { %>
                                        "Banear"
                                <% } else { %>
                                        "Readmitir"
                                <% } %>
                            </a>
                            <a href="borrar-usuario?id=<%= usuario.getId() %>" class="btn btn-sm btn-outline-dark"
                               onclick="return confirm('¿Seguro que quieres eliminar esta cuenta permanentemente?')">
                                Eliminar
                            </a>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</main>
<%@include file="includes/footer.jsp"%>
