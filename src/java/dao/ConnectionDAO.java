/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.PreparedStatement;
import db.DBConnector;
import java.sql.*;
import com.mysql.jdbc.ResultSet;

/**
 *
 * @author Lenovo
 */
public class ConnectionDAO {
   
       public static boolean sendRequest(int user1, int user2) {

    try {
        Connection con = (Connection) DBConnector.getConnection();

        // 🔥 check if pending request already exists
        PreparedStatement check = (PreparedStatement) con.prepareStatement(
            "SELECT * FROM connections " +
"WHERE ((user1_id=? AND user2_id=?) OR (user1_id=? AND user2_id=?))"
        );

        check.setInt(1, user1);
        check.setInt(2, user2);
        check.setInt(3, user2);
        check.setInt(4, user1);

        ResultSet rs = (ResultSet) check.executeQuery();

        if(rs.next()){
            return false; // already pending
        }

        // 🔥 insert new request
        PreparedStatement ps = (PreparedStatement) con.prepareStatement(
            "INSERT INTO connections (user1_id, user2_id, status) VALUES (?, ?, ?)"
        );

        ps.setInt(1, user1);
        ps.setInt(2, user2);
        ps.setString(3, "pending");

        ps.executeUpdate();

        return true;

    } catch(Exception e){
        e.printStackTrace();
    }

    return false;
}
       public static boolean acceptRequest(int user1, int user2){
           try{
               Connection con = (Connection) DBConnector.getConnection();
               PreparedStatement ps = (PreparedStatement) con.prepareStatement("UPDATE connections SET status='accepted' WHERE user1_id=? and user2_id=?" );
               ps.setInt(1, user1);
               ps.setInt(2, user2);
               
               ps.executeUpdate();
               return true;
           }
           catch(Exception e){
        e.printStackTrace();
    }
           return false;
       }
       
        public static boolean rejectRequest(int user1, int user2){
           try{
               Connection con = (Connection) DBConnector.getConnection();
               PreparedStatement ps = (PreparedStatement) con.prepareStatement("DELETE FROM connections  WHERE user1_id=? and user2_id=?" );
               ps.setInt(1, user1);
               ps.setInt(2, user2);
               
               ps.executeUpdate();
               return true;
           }
           catch(Exception e){
        e.printStackTrace();
    }
           return false;
       }
}
    

