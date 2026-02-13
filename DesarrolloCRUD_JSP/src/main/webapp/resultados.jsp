<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.ResultadoAprendizajeDAO, model.ResultadoAprendizaje, java.util.List" %>
<%
    int idAsignatura = Integer.parseInt(request.getParameter("idAsignatura"));
    ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
    List<ResultadoAprendizaje> lista = dao.listarPorAsignatura(idAsignatura);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Resultados de Aprendizaje</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2>RA para la Asignatura ID: <%= idAsignatura %></h2>
        <a href="nuevoRA.jsp?idAsignatura=<%= idAsignatura %>" class="btn btn-success mb-3">Añadir RA</a>
        
        <table class="table table-bordered bg-white">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Descripción</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <% for(ResultadoAprendizaje ra : lista) { %>
                <tr>
                    <td><%= ra.getId() %></td>
                    <td><%= ra.getDescripcion() %></td>
                    <td>
                        <a href="editarRA.jsp?id=<%= ra.getId() %>" class="btn btn-warning btn-sm">Editar</a>
    <a href="eliminarRA.jsp?id=<%= ra.getId() %>&idAsignatura=<%= idAsignatura %>" 
       class="btn btn-danger btn-sm" onclick="return confirm('¿Eliminar RA?')">Eliminar</a>
                        <a href="criterios.jsp?idRA=<%= ra.getId() %>" class="btn btn-info btn-sm">Ver Criterios</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <a href="asignaturas.jsp" class="btn btn-secondary">Volver a Asignaturas</a>
    </div>
</body>
</html>