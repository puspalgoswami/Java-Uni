package com.college.registration.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class RegistrationDAO {
    public void save(String studentName, String email) throws SQLException {
        String sql = "INSERT INTO elective_registration (student_name, email) VALUES (?, ?)";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, studentName);
            statement.setString(2, email);
            statement.executeUpdate();
        }
    }
}
