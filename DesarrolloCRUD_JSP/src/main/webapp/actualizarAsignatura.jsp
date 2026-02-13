<%@ page import="dao.AsignaturaDAO, model.Asignatura" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String nombre = request.getParameter("nombre");
    String codigo = request.getParameter("codigo");

    if (nombre != null && codigo != null) {
        Asignatura asignaturaEditada = new Asignatura(id, nombre, codigo);
        AsignaturaDAO dao = new AsignaturaDAO();
        dao.actualizarAsignatura(asignaturaEditada);
    }
    response.sendRedirect("asignaturas.jsp");
%>