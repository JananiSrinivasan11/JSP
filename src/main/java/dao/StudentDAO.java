package dao;

import model.Student;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    private Connection connection;

    public StudentDAO() {
        try {
            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish Database Connection
            String url = "jdbc:mysql://localhost:3306/cse"; // Ensure 'cse' database exists
            String user = "root";
            String password = "";  // Update if password is set for MySQL
            connection = DriverManager.getConnection(url, user, password);
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Database connection failed!");
            e.printStackTrace();
        }
    }

    // Method to add a new student
    public void addStudent(Student student) {
        String sql = "INSERT INTO student (id, name) VALUES (?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, student.getId());
            statement.setString(2, student.getName());
            statement.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error adding student!");
            e.printStackTrace();
        }
    }

    // Method to fetch all students
    public List<Student> getAllStudents() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM student";
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(sql)) {
            while (resultSet.next()) {
                Student student = new Student(
                    resultSet.getInt("id"),
                    resultSet.getString("name")
                );
                students.add(student);
            }
        } catch (SQLException e) {
            System.out.println("Error fetching students!");
            e.printStackTrace();
        }
        return students;
    }

    // Method to update a student
    public void updateStudent(Student student) {
        String sql = "UPDATE student SET name = ? WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, student.getName());
            statement.setInt(2, student.getId());
            statement.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error updating student!");
            e.printStackTrace();
        }
    }

    // Method to delete a student by ID
    public void deleteStudent(int id) {
        String sql = "DELETE FROM student WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            statement.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error deleting student!");
            e.printStackTrace();
        }
    }

    // Method to get a single student by ID
    public Student getStudentById(int id) {
        String sql = "SELECT * FROM student WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return new Student(resultSet.getInt("id"), resultSet.getString("name"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error fetching student by ID!");
            e.printStackTrace();
        }
        return null;
    }

    // Close database connection
    public void closeConnection() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            System.out.println("Error closing connection!");
            e.printStackTrace();
        }
    }
}
