package com.shopping.dao;

import com.shopping.model.User;
import com.shopping.util.DBConnection;
import com.shopping.util.MockDataStore;
import com.shopping.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    public User map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setName(rs.getString("name"));
        u.setEmail(rs.getString("email"));
        u.setPhone(rs.getString("phone"));
        u.setAddress(rs.getString("address"));
        try { u.setCity(rs.getString("city")); } catch (Exception ignored) {}
        try { u.setPincode(rs.getString("pincode")); } catch (Exception ignored) {}
        u.setRole(rs.getString("role"));
        try { u.setCreatedAt(rs.getTimestamp("created_at")); } catch (Exception ignored) {}
        return u;
    }

    public boolean register(User u) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.registerUser(u);
        }
        String sql = "INSERT INTO users (name, email, password, phone, address, city, pincode, role) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail().toLowerCase().trim());
            ps.setString(3, PasswordUtil.hash(u.getPassword()));
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getAddress());
            ps.setString(6, u.getCity() != null ? u.getCity() : "Bangalore");
            ps.setString(7, u.getPincode() != null ? u.getPincode() : "560001");
            ps.setString(8, u.getRole() != null ? u.getRole() : "USER");
            boolean ok = ps.executeUpdate() == 1;
            if (ok) MockDataStore.registerUser(u);
            return ok;
        } catch (SQLException e) {
            return MockDataStore.registerUser(u);
        }
    }

    public User login(String email, String password) {
        if (!DBConnection.isAvailable()) {
            User mockUser = MockDataStore.getUserByEmail(email);
            if (mockUser != null && PasswordUtil.check(password, mockUser.getPassword())) {
                return mockUser;
            }
            return null;
        }
        String sql = "SELECT * FROM users WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase().trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    if (PasswordUtil.check(password, storedHash)) {
                        return map(rs);
                    }
                }
            }
        } catch (SQLException e) {
            User mockUser = MockDataStore.getUserByEmail(email);
            if (mockUser != null && PasswordUtil.check(password, mockUser.getPassword())) {
                return mockUser;
            }
        }
        return null;
    }

    public User getById(int id) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getUserById(id);
        }
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (SQLException e) {
            return MockDataStore.getUserById(id);
        }
        return MockDataStore.getUserById(id);
    }

    public boolean updateProfile(User u) {
        MockDataStore.updateUser(u);
        if (!DBConnection.isAvailable()) return true;
        String sql = "UPDATE users SET name=?, phone=?, address=?, city=?, pincode=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getName());
            ps.setString(2, u.getPhone());
            ps.setString(3, u.getAddress());
            ps.setString(4, u.getCity());
            ps.setString(5, u.getPincode());
            ps.setInt(6, u.getId());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            return true;
        }
    }
}
