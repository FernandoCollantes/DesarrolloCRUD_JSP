<%@ page import="dao.AsignaturaDAO, model.Asignatura" %>
<%
    // Validación en el servidor (Requerimiento g)
    String nombre = request.getParameter("nombre");
    String codigo = request.getParameter("codigo");

    if (nombre != null && !nombre.isEmpty() && codigo != null && !codigo.isEmpty()) {
        Asignatura nueva = new Asignatura(nombre, codigo);
        AsignaturaDAO dao = new AsignaturaDAO();
        dao.insertarAsignatura(nueva);
        
        // Redirigir a la lista después de insertar
        response.sendRedirect("asignaturas.jsp");
    } else {
        out.println("<script>alert('Error: Datos inválidos'); window.history.back();</script>");
    }
%>