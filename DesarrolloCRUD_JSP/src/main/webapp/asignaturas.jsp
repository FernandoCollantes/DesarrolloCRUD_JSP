<%-- 
    Document   : asignaturas
    Author     : Fernando Collantes
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.AsignaturaDAO, java.util.List, model.Asignatura" %> <%-- [cite: 121] --%>
<%
    AsignaturaDAO dao = new AsignaturaDAO(); 
    List<Asignatura> asignaturas = dao.listarAsignaturas(); 
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Asignaturas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1><i class="bi bi-book"></i> Gestión de Asignaturas</h1>
            <a href="nuevaAsignatura.jsp" class="btn btn-primary">Nueva Asignatura</a> 
        </div>

        <table class="table table-striped table-hover shadow-sm bg-white"> 
            <thead class="table-dark">
                <tr>
                    <th>ID</th> 
                    <th>Nombre</th> 
                    <th>Código</th> 
                    <th>Acciones</th> 
                </tr>
            </thead>
            <tbody>
                <% for (Asignatura a : asignaturas) { %> 
                <tr>
                    <td><%= a.getId() %></td> 
                    <td><%= a.getNombre() %></td> 
                    <td><%= a.getCodigo() %></td> 
                    <td>
                        <a href="resultados.jsp?idAsignatura=<%= a.getId() %>" class="btn btn-info btn-sm">Ver RA</a>
                        <a href="editarAsignatura.jsp?id=<%= a.getId() %>" class="btn btn-warning btn-sm">Editar</a> 
                        <a href="eliminarAsignatura.jsp?id=<%= a.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('¿Seguro?')">Eliminar</a> 
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
