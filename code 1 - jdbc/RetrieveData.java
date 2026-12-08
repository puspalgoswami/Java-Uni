
import java.sql.*;

class RetrieveData {

    public static void main(String[] args) {
        try {
            // Establish database connection
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/college",
                    "jdbcuser",
                    "JDBC@2026Test"
            );

            // Create Statement
            Statement stmt = con.createStatement();

            /* Execute SQL query
            ResultSet rs = stmt.executeQuery(
                    "SELECT * FROM student"
            );
            */

            // Create PreparedStatement
            PreparedStatement pstmt = con.prepareStatement(
                    "SELECT * FROM student"
            );

            // Execute SQL query
            ResultSet rs = pstmt.executeQuery();

            // Process results
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                int age = rs.getInt("age");

                System.out.println(
                        id + " " + name + " " + age);
            }

            // Close resources
            rs.close();
            stmt.close();
            con.close();

        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
