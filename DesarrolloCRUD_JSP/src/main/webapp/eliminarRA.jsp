<%@ page import="dao.ResultadoAprendizajeDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    int idAsignatura = Integer.parseInt(request.getParameter("idAsignatura"));
    
    ResultadoAprendizajeDAO dao = new ResultadoAprendizajeDAO();
    dao.eliminar(id);
    
    response.sendRedirect("resultados.jsp?idAsignatura=" + idAsignatura);
%>