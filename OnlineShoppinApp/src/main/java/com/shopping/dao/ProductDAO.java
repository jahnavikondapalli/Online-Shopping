package com.shopping.dao;

import com.shopping.model.Product;
import com.shopping.util.DBConnection;
import com.shopping.util.MockDataStore;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    public static Product map(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setDescription(rs.getString("description"));
        p.setCategory(rs.getString("category"));
        try { p.setBrand(rs.getString("brand")); } catch (Exception ignored) {}
        p.setPrice(rs.getDouble("price"));
        try { p.setOriginalPrice(rs.getDouble("original_price")); } catch (Exception ignored) {}
        try { p.setDiscountPercent(rs.getInt("discount_percent")); } catch (Exception ignored) {}
        try { p.setRating(rs.getDouble("rating")); } catch (Exception ignored) {}
        try { p.setReviewCount(rs.getInt("review_count")); } catch (Exception ignored) {}
        p.setStock(rs.getInt("stock"));
        p.setImageUrl(rs.getString("image_url"));
        try { p.setAssured(rs.getBoolean("is_assured")); } catch (Exception ignored) {}
        try { p.setFeatured(rs.getBoolean("is_featured")); } catch (Exception ignored) {}
        try { p.setCreatedAt(rs.getTimestamp("created_at")); } catch (Exception ignored) {}
        return p;
    }

    public List<Product> getAll() {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getAllProducts();
        }
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(map(rs));
            }
        } catch (SQLException e) {
            return MockDataStore.getAllProducts();
        }
        return list.isEmpty() ? MockDataStore.getAllProducts() : list;
    }

    public List<Product> getLatest(int limit) {
        if (!DBConnection.isAvailable()) {
            List<Product> all = MockDataStore.getAllProducts();
            return all.subList(0, Math.min(limit, all.size()));
        }
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC LIMIT ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        } catch (SQLException e) {
            List<Product> all = MockDataStore.getAllProducts();
            return all.subList(0, Math.min(limit, all.size()));
        }
        return list.isEmpty() ? MockDataStore.getAllProducts() : list;
    }

    public List<Product> getByCategory(String category) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getProductsByCategory(category);
        }
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE category = ? ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, category);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        } catch (SQLException e) {
            return MockDataStore.getProductsByCategory(category);
        }
        return list.isEmpty() ? MockDataStore.getProductsByCategory(category) : list;
    }

    public List<Product> search(String keyword, String category) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.searchProducts(keyword, category);
        }
        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND (LOWER(name) LIKE ? OR LOWER(description) LIKE ? OR LOWER(category) LIKE ? OR LOWER(brand) LIKE ?)");
            String k = "%" + keyword.trim().toLowerCase() + "%";
            params.add(k); params.add(k); params.add(k); params.add(k);
        }
        if (category != null && !category.isBlank() && !"All".equalsIgnoreCase(category)) {
            sql.append(" AND category = ?");
            params.add(category.trim());
        }
        sql.append(" ORDER BY id DESC");

        List<Product> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        } catch (SQLException e) {
            return MockDataStore.searchProducts(keyword, category);
        }
        return list;
    }

    public Product getById(int id) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getProductById(id);
        }
        String sql = "SELECT * FROM products WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (SQLException e) {
            return MockDataStore.getProductById(id);
        }
        return MockDataStore.getProductById(id);
    }

    public List<Product> getRelated(String category, int excludeId, int limit) {
        List<Product> matches = new ArrayList<>();
        for (Product p : getAll()) {
            if (p.getId() != excludeId && (category == null || category.equalsIgnoreCase(p.getCategory()))) {
                matches.add(p);
                if (matches.size() >= limit) break;
            }
        }
        return matches;
    }

    public boolean add(Product p) {
        MockDataStore.addProduct(p);
        if (!DBConnection.isAvailable()) return true;
        String sql = "INSERT INTO products (name, description, category, brand, price, original_price, discount_percent, rating, review_count, stock, image_url, is_assured, is_featured) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setString(3, p.getCategory());
            ps.setString(4, p.getBrand());
            ps.setDouble(5, p.getPrice());
            ps.setDouble(6, p.getOriginalPrice());
            ps.setInt(7, p.getDiscountPercent());
            ps.setDouble(8, p.getRating());
            ps.setInt(9, p.getReviewCount());
            ps.setInt(10, p.getStock());
            ps.setString(11, p.getImageUrl());
            ps.setBoolean(12, p.isAssured());
            ps.setBoolean(13, p.isFeatured());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            return true;
        }
    }

    public boolean update(Product p) {
        MockDataStore.updateProduct(p);
        if (!DBConnection.isAvailable()) return true;
        String sql = "UPDATE products SET name=?, description=?, category=?, brand=?, price=?, original_price=?, stock=?, image_url=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setString(3, p.getCategory());
            ps.setString(4, p.getBrand());
            ps.setDouble(5, p.getPrice());
            ps.setDouble(6, p.getOriginalPrice());
            ps.setInt(7, p.getStock());
            ps.setString(8, p.getImageUrl());
            ps.setInt(9, p.getId());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            return true;
        }
    }

    public boolean delete(int id) {
        MockDataStore.deleteProduct(id);
        if (!DBConnection.isAvailable()) return true;
        String sql = "DELETE FROM products WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            return true;
        }
    }
}
