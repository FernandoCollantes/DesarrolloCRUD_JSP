<%@ page import="dao.CriterioEvaluacionDAO, model.CriterioEvaluacion" %>
<%
    String desc = request.getParameter("descripcion");
    String idRAStr = request.getParameter("idRA");
    
    if (desc != null && !desc.isEmpty() && idRAStr != null) {
        int idRA = Integer.parseInt(idRAStr);
        CriterioEvaluacion nuevo = new CriterioEvaluacion(0, desc, idRA);
        new CriterioEvaluacionDAO().insertar(nuevo);
        response.sendRedirect("criterios.jsp?idRA=" + idRA);
    } else {
        out.println("Error: Datos incompletos.");
    }
%>