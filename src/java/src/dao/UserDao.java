package src.dao;

import src.model.UserModel;
import java.sql.*;
import java.time.LocalDateTime;

public class UserDao {
//    public UserModel getUserByUsername(String username) {
//        String sql = "SELECT * FROM users WHERE username = ?";
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement stmt = conn.prepareStatement(sql)) {
//            stmt.setString(1, username);
//            try (ResultSet rs = stmt.executeQuery()) {
//                if (rs.next()) {
//                    return extractUserFromResultSet(rs);
//                }
//            }
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return null;
//    }
//
//    public boolean updateLastLogin(int userId) {
//        String sql = "UPDATE users SET last_login = NOW() WHERE id = ?";
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement stmt = conn.prepareStatement(sql)) {
//            stmt.setInt(1, userId);
//            return stmt.executeUpdate() > 0;
//        } catch (SQLException e) {
//            e.printStackTrace();
//            return false;
//        }
//    }
//
//    public boolean createUser(UserModel user) {
//        String sql = "INSERT INTO users (username, password_hash, full_name, role) VALUES (?, ?, ?, ?)";
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement stmt = conn.prepareStatement(sql)) {
//            stmt.setString(1, user.getName());
//            stmt.setString(2, user.getPassword());
//            stmt.setString(3, user.getFullName());
//            stmt.setString(4, user.getRole());
//            return stmt.executeUpdate() > 0;
//        } catch (SQLException e) {
//            e.printStackTrace();
//            return false;
//        }
//    }
//
//    private UserModel extractUserFromResultSet(ResultSet rs) throws SQLException {
//        UserModel user = new UserModel();
//        user.setId(rs.getInt("id"));
//        user.setUsername(rs.getString("username"));
//        user.setPasswordHash(rs.getString("password_hash"));
//        user.setFullName(rs.getString("full_name"));
//        user.setRole(rs.getString("role"));
//
//        Timestamp lastLogin = rs.getTimestamp("last_login");
//        if (lastLogin != null) {
//            user.setLastLogin(lastLogin.toLocalDateTime());
//        }
//
//        Timestamp createdAt = rs.getTimestamp("created_at");
//        if (createdAt != null) {
//            user.setCreatedAt(createdAt.toLocalDateTime());
//        }
//
//        return user;
//    }
}