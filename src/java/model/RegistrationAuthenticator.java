/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;
import db.DBConnector;
import java.sql.SQLException;
import dto.RegistrationDTO;
import java.sql.Statement;
import java.sql.ResultSet;


/**
 *
 * @author Lenovo
 */
public class RegistrationAuthenticator {
    public boolean isRegister(RegistrationDTO user1) throws SQLException
    {
//        String id = user1.getId();
//        String username = user1.getUsername();
//        String city = user1.getCity();
//        String salary = user1.getSalary();
//        String password = user1.getPassword();
        
        String name = user1.getName();
        String email = user1.getEmail();
        String password = user1.getPassword();
        String gender = user1.getGender();
        String enrollment_no = user1.getEnrollment_no();
        String department = user1.getDepartment();
        String branch = user1.getBranch();
        String year = user1.getYear();
        
        Statement st = DBConnector.getStatement();
       String query =
"INSERT INTO users (name,email,password,gender,enrollment_no,department,branch,year) " +
"VALUES ('"+name+"','"+email+"','"+password+"','"+gender+"','"+enrollment_no+"','"+department+"','"+branch+"','"+year+"')";
        int i = st.executeUpdate(query);
//            
            if(i>0)
            {
                return true;
            }
             return false;
            
    }
}
