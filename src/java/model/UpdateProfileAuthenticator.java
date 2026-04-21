/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import com.mysql.jdbc.Connection;
import dto.ProfileDTO;
import db.DBConnector;
import java.sql.SQLException;
//import dto.RegistrationDTO;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.*;


/**
 *
 * @author Lenovo
 */
public class UpdateProfileAuthenticator {
    public boolean updateProfile(ProfileDTO user){
        try{
        Connection con = (Connection) DBConnector.getConnection();
        String query = "UPDATE users SET name=?, email=?, gender=?, enrollment_no=?, department=?, branch=?, year=? WHERE id=?";
         
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, user.getName());
        ps.setString(2, user.getEmail());
        ps.setString(3, user.getGender());
        ps.setString(4, user.getEnrollment_no());
        ps.setString(5, user.getDepartment());
        ps.setString(6, user.getBranch());
        ps.setString(7, user.getYear());
        
        ps.setInt(8, user.getUserId());
        
        int i = ps.executeUpdate();
        
        return i>0;
        
        }
        catch(Exception e){
            System.out.println(e);
        }
        return false;
    }
}
