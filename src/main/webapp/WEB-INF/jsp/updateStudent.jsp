<%@ page import="dao.StudentDAO, model.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Student</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<div class="container">
    <h2>Update Student</h2>

    <%
        // Get student ID from request
        int id = Integer.parseInt(request.getParameter("id"));
        StudentDAO studentDAO = new StudentDAO();
        Student student = studentDAO.getStudentById(id);

        if (student == null) {
    %>
        <p class="error">Student not found!</p>
        <a href="viewStudents.jsp" class="btn back">Back to Student List</a>
    <%
        } else {
    %>

    <!-- Student Update Form -->
    <form method="post" action="updateStudent.jsp?id=<%= id %>">
        <label>ID:</label>
        <input type="text" name="id" value="<%= student.getId() %>" readonly>

        <label>Name:</label>
        <input type="text" name="name" value="<%= student.getName() %>" required>

        <input type="submit" value="Update" class="btn submit">
    </form>
    
    <a href="viewStudents.jsp" class="btn back">Back to Student List</a>

    <%
        }

        // Handle form submission
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String name = request.getParameter("name");

            if (name != null && !name.trim().isEmpty()) {
                Student updatedStudent = new Student(id, name);
                studentDAO.updateStudent(updatedStudent);
                response.sendRedirect("viewStudents.jsp"); // Redirect after update
            } else {
    %>
                <p class="error">Name cannot be empty!</p>
    <%
            }
        }
    %>

</body>
</html>
