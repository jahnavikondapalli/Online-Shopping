package com.shopping.dao;

import com.shopping.model.CartItem;
import com.shopping.model.Product;
import com.shopping.util.DBConnection;
import com.shopping.util.MockDataStore;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public List<CartItem> getCartItems(int userId) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getCart(userId);
        }
        List<CartItem> items = new ArrayList<>();
        String sql = "SELECT c.id AS cart_id, c.user_id, c.product_id, c.quantity, "
                   + "p.id, p.name, p.description, p.category, p.brand, p.price, p.original_price, "
                   + "p.discount_percent, p.rating, p.review_count, p.stock, p.image_url, p.is_assured "
                   + "FROM cart c "
                   + "JOIN products p ON c.product_id = p.id "
                   + "WHERE c.user_id = ? ORDER BY c.id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem ci = new CartItem();
                    ci.setId(rs.getInt("cart_id"));
                    ci.setUserId(rs.getInt("user_id"));
                    ci.setProductId(rs.getInt("product_id"));
                    ci.setQuantity(rs.getInt("quantity"));

                    Product p = ProductDAO.map(rs);
                    ci.setProduct(p);
                    items.add(ci);
                }
            }
        } catch (SQLException e) {
            return MockDataStore.getCart(userId);
        }
        return items.isEmpty() ? MockDataStore.getCart(userId) : items;
    }

    public void addOrUpdate(int userId, int productId, int qty) {
        MockDataStore.addToCart(userId, productId, qty);
        if (!DBConnection.isAvailable()) return;

        String checkSql = "SELECT id, quantity FROM cart WHERE user_id = ? AND product_id = ?";
        String insertSql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, ?)";
        String updateSql = "UPDATE cart SET quantity = quantity + ? WHERE id = ?";

        try (Connection con = DBConnection.getConnection()) {
            int existingId = -1;
            try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                ps.setInt(1, userId);
                ps.setInt(2, productId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) existingId = rs.getInt("id");
                }
            }

            if (existingId > 0) {
                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, qty);
                    ps.setInt(2, existingId);
                    ps.executeUpdate();
                }
            } else {
                try (PreparedStatement ps = con.prepareStatement(insertSql)) {
                    ps.setInt(1, userId);
                    ps.setInt(2, productId);
                    ps.setInt(3, qty);
                    ps.executeUpdate();
                }
            }
        } catch (SQLException ignored) {}
    }

    public void updateQuantity(int userId, int productId, int qty) {
        MockDataStore.updateCartQuantity(userId, productId, qty);
        if (!DBConnection.isAvailable()) return;

        if (qty <= 0) {
            remove(userId, productId);
            return;
        }

        String sql = "UPDATE cart SET quantity = ? WHERE user_id = ? AND product_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, qty);
            ps.setInt(2, userId);
            ps.setInt(3, productId);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }

    public void remove(int userId, int productId) {
        MockDataStore.removeFromCart(userId, productId);
        if (!DBConnection.isAvailable()) return;

        String sql = "DELETE FROM cart WHERE user_id = ? AND product_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }

    public void clear(int userId) {
        MockDataStore.clearCart(userId);
        if (!DBConnection.isAvailable()) return;

        String sql = "DELETE FROM cart WHERE user_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }

    public int getCartCount(int userId) {
        List<CartItem> items = getCartItems(userId);
        int total = 0;
        for (CartItem ci : items) {
            total += ci.getQuantity();
        }
        return total;
    }
}
