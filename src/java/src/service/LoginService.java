/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import src.dao.DBConnection;
import src.model.UserModel;

/**
 *
 * @author hamoo
 */
public class LoginService {

    public UserModel Login(String email, String password) {
        return authenticateUser(email, password);
    }
    
    
    
    public static UserModel getUserByEmail(String email) {
        UserModel user = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT id, email, username, role, password FROM users WHERE email = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // ✅ Use the correct constructor (4 parameters for login)
                user = new UserModel(rs.getInt("id"), rs.getString("email"), rs.getString("username"), String.valueOf(rs.getInt("role")), rs.getString("password"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public static UserModel authenticateUser(String email, String password) {
        UserModel user = getUserByEmail(email);
//        if (user != null && PasswordUtils.verifyPassword(password, user.getPassword())) {
//            return user;
//        }
        
         if (user != null && password.equals(user.getPassword())) {
            return user;
        }
        return null;
    }
    
}
