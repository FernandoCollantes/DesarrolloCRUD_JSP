<%@ page import="dao.ResultadoAprendizajeDAO, model.ResultadoAprendizaje" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    int idAsignatura = Integer.parseInt(request.getParameter("idAsignatura"));
    String descripcion = request.getParameter("descripcion");

    ResultadoAprendizaje ra = new ResultadoAprendizaje(id, descripcion, idAsignatura);
    new ResultadoAprendizajeDAO().actualizar(ra);
    
    response.sendRedirect("resultados.jsp?idAsignatura=" + idAsignatura);
%>