<%@ page import="dao.ResultadoAprendizajeDAO, model.ResultadoAprendizaje" %>
<%
    String descripcion = request.getParameter("descripcion");
    int idAsignatura = Integer.parseInt(request.getParameter("idAsignatura"));

    if (descripcion != null && !descripcion.isEmpty()) {
        ResultadoAprendizaje nuevoRA = new ResultadoAprendizaje(0, descripcion, idAsignatura);
        ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
        dao.insertar(nuevoRA);
        
        response.sendRedirect("resultados.jsp?idAsignatura=" + idAsignatura);
    } else {
        out.println("<script>alert('Error en los datos'); window.history.back();</script>");
    }
%>