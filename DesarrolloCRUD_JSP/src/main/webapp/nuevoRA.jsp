<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String idAsignatura = request.getParameter("idAsignatura");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nuevo Resultado de Aprendizaje</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-header bg-success text-white">
                        <h4 class="mb-0">Añadir RA</h4>
                    </div>
                    <div class="card-body">
                        <form action="guardarRA.jsp" method="POST" class="needs-validation" novalidate>
                            <input type="hidden" name="idAsignatura" value="<%= idAsignatura %>">
                            
                            <div class="mb-3">
                                <label for="descripcion" class="form-label">Descripción del RA</label>
                                <textarea name="descripcion" id="descripcion" class="form-control" rows="3" required></textarea>
                                <div class="invalid-feedback">La descripción es obligatoria.</div>
                            </div>

                            <div class="d-flex justify-content-between">
                                <a href="resultados.jsp?idAsignatura=<%= idAsignatura %>" class="btn btn-secondary">Cancelar</a>
                                <button type="submit" class="btn btn-success">Guardar RA</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>