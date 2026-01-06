<%@ page import="dao.StudentDAO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    StudentDAO studentDAO = new StudentDAO();
    studentDAO.deleteStudent(id);
    response.sendRedirect("viewStudents.jsp");
%>
