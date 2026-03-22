/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package utils;

/**
 *
 * @author Dhruv Rajput
 */
import java.sql.*;
public class DBConnection {
        
     private static final String url =  "jdbc:mysql://localhost:3306/attendance_system?useSSL=false&serverTimezone=UTC";
        private static final String user = "root";
        private static final String pass = "Dhruv1234";
        
        public static Connection getConnection(){
        
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                return DriverManager.getConnection(url, user,pass);
            
            }
            catch(Exception e){
                e.printStackTrace();
            }
            
            return null;
            
        }
    
}
