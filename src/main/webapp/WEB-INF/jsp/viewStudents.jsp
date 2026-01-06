<%@ page import="dao.StudentDAO, model.Student, java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Students..</title>
 
</head>
</head>
<body>
    <div class="container">
        <h2>Student List..</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Actions</th>
            </tr>
            <%
                StudentDAO studentDAO = new StudentDAO();
                List<Student> students = studentDAO.getAllStudents();
                for (Student student : students) {
            %>
            <tr>
                <td><%= student.getId() %></td>
                <td><%= student.getName() %></td>
                <td>
                    <a href="updateStudent.jsp?id=<%= student.getId() %>" class="btn edit">Edit</a> 
                    <a href="deleteStudent.jsp?id=<%= student.getId() %>" class="btn delete">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
        <a href="index.jsp" class="btn back">Back to Home</a>
    </div>
</body>
</html>
