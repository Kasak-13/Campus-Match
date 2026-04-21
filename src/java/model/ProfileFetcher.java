/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.ResultSet;
import java.sql.PreparedStatement;
import db.DBConnector;
import dto.ProfileDTO;

/**
 *
 * @author Lenovo
 */
public class ProfileFetcher {
    
    public ProfileDTO getProfile(int id){
        ProfileDTO user = null;
        
        try{
            Connection con = (Connection) DBConnector.getConnection();
            String query = "Select * from users where id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1,id);
            ResultSet rs = (ResultSet) ps.executeQuery();
            
            if(rs.next()){
                user = new ProfileDTO();
                
                user.setUserId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setEnrollment_no(rs.getString("enrollment_no"));
                user.setDepartment(rs.getString("department"));
                user.setBranch(rs.getString("branch"));
                user.setYear(rs.getString("year"));
                user.setGender(rs.getString("gender"));
                
            }
            
        }
        catch(Exception e){
            System.out.println(e);
        }
        return user;
    }
}
