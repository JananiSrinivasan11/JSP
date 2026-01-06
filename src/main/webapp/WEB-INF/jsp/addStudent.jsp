<%@ page import="dao.StudentDAO, model.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
    
</head>
</head>
<body>
    <h2>Add Student..</h2>
    <form method="post"  action="addStudent">
        ID: <input type="text" name="id" required><br>
        Name: <input type="text" name="name" required><br>
        <input type="submit" value="Add">
     </form>
         
    <a href="index.jsp">Back to Home</a>
   
</body>
</html>
