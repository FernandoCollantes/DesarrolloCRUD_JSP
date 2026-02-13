<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.ResultadoAprendizajeDAO, model.ResultadoAprendizaje" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
    ResultadoAprendizaje ra = dao.obtenerPorId(id);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar RA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow">
            <div class="card-header bg-warning"><h4>Editar Resultado de Aprendizaje</h4></div>
            <div class="card-body">
                <form action="actualizarRA.jsp" method="POST" class="needs-validation" novalidate>
                    <input type="hidden" name="id" value="<%= ra.getId() %>">
                    <input type="hidden" name="idAsignatura" value="<%= ra.getIdAsignatura() %>">
                    
                    <div class="mb-3">
                        <label class="form-label">Descripción</label>
                        <textarea name="descripcion" class="form-control" required><%= ra.getDescripcion() %></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Actualizar</button>
                    <a href="resultados.jsp?idAsignatura=<%= ra.getIdAsignatura() %>" class="btn btn-secondary">Cancelar</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>