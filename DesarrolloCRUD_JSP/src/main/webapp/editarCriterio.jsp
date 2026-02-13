<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.CriterioEvaluacionDAO, model.CriterioEvaluacion" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    CriterioEvaluacionDAO dao = new CriterioEvaluacionDAO();
    CriterioEvaluacion ce = dao.obtenerPorId(id);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Criterio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow-sm col-md-6 mx-auto">
            <div class="card-header bg-warning text-dark"><h4>Editar Criterio de Evaluación</h4></div>
            <div class="card-body">
                <form action="actualizarCriterio.jsp" method="POST" class="needs-validation" novalidate>
                    <input type="hidden" name="id" value="<%= ce.getId() %>">
                    <input type="hidden" name="idRA" value="<%= ce.getIdRa() %>">
                    
                    <div class="mb-3">
                        <label class="form-label">Descripción del Criterio</label>
                        <textarea name="descripcion" class="form-control" rows="4" required><%= ce.getDescripcion() %></textarea>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="criterios.jsp?idRA=<%= ce.getIdRa() %>" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-primary">Actualizar Criterio</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>