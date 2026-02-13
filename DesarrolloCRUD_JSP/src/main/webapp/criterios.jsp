<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.CriterioEvaluacionDAO, dao.ResultadoAprendizajeDAO, model.CriterioEvaluacion, model.ResultadoAprendizaje, java.util.List" %>
<%
    // Recoger ID del RA actual
    int idRA = Integer.parseInt(request.getParameter("idRA"));
    
    // Cargar lista de criterios
    CriterioEvaluacionDAO dao = new CriterioEvaluacionDAO();
    List<CriterioEvaluacion> lista = dao.listarPorRA(idRA);

    // Lógica para el botón "Volver": necesitamos el idAsignatura del RA padre
    ResultadoAprendizajeDAO raDao = new ResultadoAprendizajeDAO();
    ResultadoAprendizaje raPadre = raDao.obtenerPorId(idRA);
    int idAsignaturaPadre = (raPadre != null) ? raPadre.getIdAsignatura() : 0;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Criterios de Evaluación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="mb-3">
            <a href="asignaturas.jsp" class="btn btn-outline-dark btn-sm">
                🏠 Inicio (Asignaturas)
            </a>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="mb-0">Criterios de Evaluación</h2>
                <small class="text-muted">Asociados al Resultado de Aprendizaje ID: <%= idRA %></small>
            </div>
            <a href="nuevoCriterio.jsp?idRA=<%= idRA %>" class="btn btn-primary">
                + Añadir Nuevo Criterio
            </a>
        </div>
        
        <div class="card shadow-sm">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th style="width: 10%">ID</th>
                            <th>Descripción</th>
                            <th style="width: 20%" class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if(lista.isEmpty()) { %>
                            <tr>
                                <td colspan="3" class="text-center py-4 text-muted">No hay criterios registrados para este RA.</td>
                            </tr>
                        <% } else { 
                            for(CriterioEvaluacion ce : lista) { %>
                            <tr>
                                <td><%= ce.getId() %></td>
                                <td><%= ce.getDescripcion() %></td>
                                <td class="text-center">
                                    <a href="editarCriterio.jsp?id=<%= ce.getId() %>" class="btn btn-warning btn-sm text-dark">
                                        Editar
                                    </a>
                                    <a href="eliminarCriterio.jsp?id=<%= ce.getId() %>&idRA=<%= idRA %>" 
                                       class="btn btn-danger btn-sm" 
                                       onclick="return confirm('¿Está seguro de eliminar este criterio?')">
                                        Eliminar
                                    </a>
                                </td>
                            </tr>
                        <%  } 
                        } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="mt-4">
            <a href="resultados.jsp?idAsignatura=<%= idAsignaturaPadre %>" class="btn btn-secondary">
                ← Volver a Resultados (RA)
            </a>
        </div>
    </div>
</body>
</html>