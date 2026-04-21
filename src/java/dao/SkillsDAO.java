/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import db.DBConnector;
    import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Lenovo
 */
public class SkillsDAO {
    public static boolean addSkill(int userId, String skillName, String skillType)
    {
        try{
        Connection con = DBConnector.getConnection();
        String query = "INSERT INTO skills (user_id,skill_name,skill_type) VALUES (?,?,?)";
        PreparedStatement ps = con.prepareStatement(query);
        
        ps.setInt(1,userId);
        ps.setString(2,skillName);
        ps.setString(3,skillType);
        
        int rows = ps.executeUpdate();
        return rows>0;
        
    }
    
    catch(Exception e){
         
    System.out.println(e);
}
    
    return false;
    }
    
    public static List<String> getSkillsByType(int userId, String skillType){
        List <String> skills = new ArrayList<>();
        
        try{
             Connection con = DBConnector.getConnection();
        String query = "Select skill_name from skills where user_id = ? and skill_type = ?";
        PreparedStatement ps = con.prepareStatement(query);
        
        ps.setInt(1,userId);
        ps.setString(2,skillType);
        
        ResultSet rs = ps.executeQuery();
        
        while(rs.next()){
            skills.add(rs.getString("skill_name"));
        }
       
        }
         catch(Exception e){
                System.out.println(e);
                }
        return skills;
    }
}
