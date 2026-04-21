/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import com.mysql.jdbc.ResultSet;
import db.DBConnector;
import dto.UserDTO;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Lenovo
 */
public class MatchDAO {
    public static List<UserDTO> getMatches(int userId){
        List<UserDTO> list = new ArrayList<>();
        try{
            Connection con = (Connection) DBConnector.getConnection();
             String query = "SELECT DISTINCT u.id, u.name, u.email " +
                    "FROM users u " +
                    "JOIN skills s1 ON u.id = s1.user_id " +
                    "JOIN skills s2 ON u.id = s2.user_id " +
                    "WHERE s1.skill_type = 'have' " +
                    "AND s2.skill_type = 'learn' " +
                    "AND s1.skill_name IN (SELECT skill_name FROM skills WHERE user_id=? AND skill_type='learn') " +
                    "AND s2.skill_name IN (SELECT skill_name FROM skills WHERE user_id=? AND skill_type='have') " +
                    "AND u.id != ?";
             
             PreparedStatement ps = (PreparedStatement) con.prepareStatement(query);
             ps.setInt(1,userId);
             ps.setInt(2,userId);
             ps.setInt(3,userId);
             
             ResultSet rs = (ResultSet) ps.executeQuery();
             
             while(rs.next()){
                 UserDTO user = new UserDTO();
                 user.setUserId(rs.getInt("id"));
                 user.setName(rs.getString("name"));
                 user.setEmail(rs.getString("email"));
                 list.add(user);
             }
             
        } catch (SQLException ex) {
            Logger.getLogger(MatchDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return list;
    }
}
