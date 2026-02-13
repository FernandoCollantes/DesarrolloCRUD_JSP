<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% String idRA = request.getParameter("idRA"); %>
<!DOCTYPE html>
<html>
<head>
    <title>Nuevo Criterio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow-sm col-md-6 mx-auto">
            <div class="card-header bg-primary text-white"><h4>Añadir Criterio de Evaluación</h4></div>
            <div class="card-body">
                <form action="guardarCriterio.jsp" method="POST" class="needs-validation" novalidate>
                    <input type="hidden" name="idRA" value="<%= idRA %>">
                    <div class="mb-3">
                        <label class="form-label">Descripción del Criterio</label>
                        <textarea name="descripcion" class="form-control" required></textarea>
                        <div class="invalid-feedback">Debe introducir una descripción.</div>
                    </div>
                    <button type="submit" class="btn btn-success">Guardar</button>
                    <a href="criterios.jsp?idRA=<%= idRA %>" class="btn btn-secondary">Cancelar</a>
                </form>
            </div>
        </div>
    </div>
    <script>
        (function () {
          'use strict'
          var forms = document.querySelectorAll('.needs-validation')
          Array.prototype.slice.call(forms).forEach(function (form) {
            form.addEventListener('submit', function (event) {
              if (!form.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
              }
              form.classList.add('was-validated');
            }, false);
          });
        })()
    </script>
</body>
</html>