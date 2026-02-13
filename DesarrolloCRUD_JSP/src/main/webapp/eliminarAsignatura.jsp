<%@ page import="dao.AsignaturaDAO" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        int id = Integer.parseInt(idParam);
        AsignaturaDAO dao = new AsignaturaDAO();
        dao.eliminarAsignatura(id); 
    }
    // Volver a la lista principal
    response.sendRedirect("asignaturas.jsp");
%>