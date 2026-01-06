
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.RequestDispatcher" %>
<%
    RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/addStudents.jsp");
    dispatcher.forward(request, response);
%>