<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.AsignaturaDAO, model.Asignatura" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    AsignaturaDAO dao = new AsignaturaDAO();
    Asignatura a = dao.obtenerPorId(id);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Asignatura</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-header bg-warning text-dark">
                        <h3 class="mb-0">Editar Asignatura</h3>
                    </div>
                    <div class="card-body">
                        <form action="actualizarAsignatura.jsp" method="POST" class="needs-validation" novalidate>
                            <input type="hidden" name="id" value="<%= a.getId() %>">
                            
                            <div class="mb-3">
                                <label class="form-label">Nombre</label>
                                <input type="text" name="nombre" class="form-control" value="<%= a.getNombre() %>" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Código</label>
                                <input type="text" name="codigo" class="form-control" value="<%= a.getCodigo() %>" required>
                            </div>
                            <div class="d-flex justify-content-between">
                                <a href="asignaturas.jsp" class="btn btn-secondary">Cancelar</a>
                                <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>