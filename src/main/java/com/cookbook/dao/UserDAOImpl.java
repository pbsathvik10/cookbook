package com.cookbook.dao;
import com.cookbook.model.User;
import com.cookbook.util.DBConnection;
import java.sql.*;

public class UserDAOImpl implements UserDAO {
    @Override
    public User findByUsernameAndPassword(String username, String password) throws Exception {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT user_id, username, role FROM users WHERE username=? AND password=?")) {
            ps.setString(1, username); ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setUserId(rs.getInt("user_id"));
                    u.setUsername(rs.getString("username"));
                    u.setRole(rs.getString("role"));
                    return u;
                }
            }
        }
        return null;
    }
}
