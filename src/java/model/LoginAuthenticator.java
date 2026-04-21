/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import db.DBConnector;
import dto.UserDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author Lenovo
 */
public class LoginAuthenticator {
    public UserDTO isLogin(UserDTO user)
{
    UserDTO loggedUser = null;
    String email = user.getEmail();
    String password = user.getPassword();

    try
    {
        Connection con = DBConnector.getConnection();
//        Statement st = DBConnector.getStatement();

        String query = "SELECT id,name,email,password FROM users WHERE email= ?";
        System.out.println(query);
        
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        if(rs.next())
        {
            String tablePassword = rs.getString("password");
            if(password.equals(tablePassword)){
                loggedUser = new UserDTO();
                loggedUser.setName(rs.getString("name"));
                loggedUser.setEmail(rs.getString("email"));
                loggedUser.setUserId(rs.getInt("id"));
                System.out.println("Entered: " + password);
System.out.println("DB: " + tablePassword);

            }
        }

    }
    catch(SQLException e)
    {
        System.out.println(e);
    }

    
    return loggedUser;
}
    
}
