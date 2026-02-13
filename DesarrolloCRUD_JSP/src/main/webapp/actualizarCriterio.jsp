<%@ page import="dao.CriterioEvaluacionDAO, model.CriterioEvaluacion" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    int idRA = Integer.parseInt(request.getParameter("idRA"));
    String descripcion = request.getParameter("descripcion");

    if (descripcion != null) {
        CriterioEvaluacion ce = new CriterioEvaluacion(id, descripcion, idRA);
        new CriterioEvaluacionDAO().actualizar(ce);
    }
    response.sendRedirect("criterios.jsp?idRA=" + idRA);
%>