<%@ page import="dao.StudentDAO, model.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
    <style>
    /* Global Styles */
body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

/* Card-style container */
.container {
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
    text-align: center;
    width: 400px;
}

/* Table Styles */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

table, th, td {
    border: 1px solid #ddd;
}

th, td {
    padding: 10px;
    text-align: center;
}

th {
    background-color: #007bff;
    color: white;
}

/* Buttons */
.btn {
    display: inline-block;
    padding: 8px 12px;
    text-decoration: none;
    border-radius: 5px;
    transition: 0.3s;
    font-size: 14px;
}

.btn.edit {
    background-color: #28a745;
    color: white;
}

.btn.delete {
    background-color: #dc3545;
    color: white;
}

.btn.back {
    background-color: #6c757d;
    color: white;
    margin-top: 20px;
    display: inline-block;
}

.btn.submit {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 10px 15px;
    cursor: pointer;
}

.btn.submit:hover {
    background-color: #0056b3;
}

/* Form Styles */
form {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-top: 20px;
}

input[type="text"] {
    width: 100%;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.success {
    color: green;
    margin-top: 10px;
}

.error {
    color: red;
    font-weight: bold;
}
    </style>
   
</head>
</head>
<body>
    <div class="container">
        <h2>Add Student Details</h2>
        <form method="post">
            <label>ID:</label>
            <input type="text" name="id" required>
            
            <label>Name:</label>
            <input type="text" name="name" required>
            
            <input type="submit" value="Add" class="btn submit">
        </form>
        <a href="index.jsp" class="btn back">Back to Home</a>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");

                StudentDAO studentDAO = new StudentDAO();
                studentDAO.addStudent(new Student(id, name));
                out.println("<p class='success'>Student added successfully!!!</p>");
            }
        %>
    </div>
</body>
</html>
