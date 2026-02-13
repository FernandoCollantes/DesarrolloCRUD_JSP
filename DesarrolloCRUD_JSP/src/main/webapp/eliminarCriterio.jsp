<%@ page import="dao.CriterioEvaluacionDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    int idRA = Integer.parseInt(request.getParameter("idRA"));
    new CriterioEvaluacionDAO().eliminar(id);
    response.sendRedirect("criterios.jsp?idRA=" + idRA);
%>