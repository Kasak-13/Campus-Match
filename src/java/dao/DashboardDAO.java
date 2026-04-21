/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

/**
 *
 * @author Lenovo
 */
import db.DBConnector;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
public class DashboardDAO {
    public static int getSkillsCount(int userId){
        int count = 0;
        try{
            Connection con = DBConnector.getConnection();
            String query = "SELECT COUNT(*) FROM skills WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            
            ps.setInt(1,userId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                count = rs.getInt(1);
            }
            
            
        }
        catch(Exception e){
                    e.printStackTrace();
                    }
        return count;
    }
    
    public static int getPendingRequests(int userId){
        int count = 0;
        try{
            Connection con = DBConnector.getConnection();
            String query = "SELECT COUNT(*) FROM connection_requests WHERE receiver_id=? and status = 'pending'";
            PreparedStatement ps = con.prepareStatement(query);
            
            ps.setInt(1,userId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                count = rs.getInt(1);
            }
            
            
        }
        catch(Exception e){
                    e.printStackTrace();
                    }
        return count;
    }
    
    public static int getConnectionsCount(int userId){
        int count = 0;
        try{
            Connection con = DBConnector.getConnection();
            String query = "SELECT COUNT(*) FROM connections WHERE user1_id=? or user2_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            
            ps.setInt(1,userId);
            ps.setInt(2,userId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                count = rs.getInt(1);
            }
            
            
        }
        catch(Exception e){
                    e.printStackTrace();
                    }
        return count;
    }
}
