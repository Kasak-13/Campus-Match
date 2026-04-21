package model;

import dto.UserDTO;
import java.sql.*;
import db.DBConnector;

public class GoogleAuthenticator {

    public UserDTO loginWithGoogle(String email) {

        UserDTO user = null;

        try {
            Connection con = DBConnector.getConnection();

            // 🔍 STEP 1: CHECK IF USER EXISTS
            String query = "SELECT id, name, email FROM users WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ EXISTING USER
                user = new UserDTO();
                user.setUserId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));

            } else {
                // 🔥 NEW USER → INSERT INTO DB

                String name = email.split("@")[0]; // basic name

                String insert = "INSERT INTO users (name, email, password, gender, enrollment_no, department, branch, year) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

                PreparedStatement ps2 = con.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS);

                ps2.setString(1, name);
                ps2.setString(2, email);
                ps2.setString(3, "google"); // dummy password
                ps2.setString(4, "Not Set");
                ps2.setString(5, "Not Set");
                ps2.setString(6, "Not Set");
                ps2.setString(7, "Not Set");
                ps2.setString(8, "Not Set");

                int rows = ps2.executeUpdate();

                if (rows > 0) {
                    ResultSet generatedKeys = ps2.getGeneratedKeys();

                    if (generatedKeys.next()) {
                        int newId = generatedKeys.getInt(1);

                        user = new UserDTO();
                        user.setUserId(newId);
                        user.setName(name);
                        user.setEmail(email);

                        System.out.println("New Google user created: " + email + " ID: " + newId);
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
}