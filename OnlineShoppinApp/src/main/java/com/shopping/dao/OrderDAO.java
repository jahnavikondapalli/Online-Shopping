package com.shopping.dao;

import com.shopping.model.CartItem;
import com.shopping.model.Order;
import com.shopping.model.OrderItem;
import com.shopping.model.Product;
import com.shopping.util.DBConnection;
import com.shopping.util.MockDataStore;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public Order placeOrder(int userId, String address, String paymentMethod) throws SQLException {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.createOrder(userId, address, paymentMethod);
        }

        CartDAO cartDAO = new CartDAO();
        List<CartItem> cartItems = cartDAO.getCartItems(userId);
        if (cartItems.isEmpty()) {
            throw new IllegalStateException("Cart is empty");
        }

        double totalAmount = 0.0;
        double discountAmount = 0.0;
        for (CartItem item : cartItems) {
            totalAmount += item.getSubtotal();
            discountAmount += item.getSavings();
        }

        String orderNum = "OD" + System.currentTimeMillis() + "" + (userId % 100);

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            try {
                String insertOrder = "INSERT INTO orders (order_number, user_id, total_amount, discount_amount, delivery_charge, payment_method, payment_status, shipping_address, status) "
                                   + "VALUES (?, ?, ?, ?, 0.0, ?, 'SUCCESS', ?, 'PLACED')";
                int orderId = -1;
                try (PreparedStatement ps = con.prepareStatement(insertOrder, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, orderNum);
                    ps.setInt(2, userId);
                    ps.setDouble(3, totalAmount);
                    ps.setDouble(4, discountAmount);
                    ps.setString(5, paymentMethod);
                    ps.setString(6, address);
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) orderId = rs.getInt(1);
                    }
                }

                if (orderId > 0) {
                    String insertItem = "INSERT INTO order_items (order_id, product_id, product_name, product_image, unit_price, quantity) "
                                      + "VALUES (?, ?, ?, ?, ?, ?)";
                    String updateStock = "UPDATE products SET stock = stock - ? WHERE id = ?";

                    try (PreparedStatement psItem = con.prepareStatement(insertItem);
                         PreparedStatement psStock = con.prepareStatement(updateStock)) {
                        for (CartItem ci : cartItems) {
                            Product p = ci.getProduct();
                            psItem.setInt(1, orderId);
                            psItem.setInt(2, p.getId());
                            psItem.setString(3, p.getName());
                            psItem.setString(4, p.getImageUrl());
                            psItem.setDouble(5, p.getPrice());
                            psItem.setInt(6, ci.getQuantity());
                            psItem.addBatch();

                            psStock.setInt(1, ci.getQuantity());
                            psStock.setInt(2, p.getId());
                            psStock.addBatch();
                        }
                        psItem.executeBatch();
                        psStock.executeBatch();
                    }

                    // clear cart
                    String clearCart = "DELETE FROM cart WHERE user_id = ?";
                    try (PreparedStatement ps = con.prepareStatement(clearCart)) {
                        ps.setInt(1, userId);
                        ps.executeUpdate();
                    }
                }

                con.commit();

                Order order = new Order();
                order.setId(orderId);
                order.setOrderNumber(orderNum);
                order.setUserId(userId);
                order.setTotalAmount(totalAmount);
                order.setDiscountAmount(discountAmount);
                order.setPaymentMethod(paymentMethod);
                order.setShippingAddress(address);
                order.setStatus("PLACED");

                List<OrderItem> oItems = new ArrayList<>();
                for (CartItem ci : cartItems) {
                    Product p = ci.getProduct();
                    oItems.add(new OrderItem(0, orderId, p.getId(), p.getName(), p.getImageUrl(), p.getPrice(), ci.getQuantity()));
                }
                order.setItems(oItems);

                return order;
            } catch (SQLException e) {
                con.rollback();
                return MockDataStore.createOrder(userId, address, paymentMethod);
            } finally {
                con.setAutoCommit(true);
            }
        } catch (SQLException e) {
            return MockDataStore.createOrder(userId, address, paymentMethod);
        }
    }

    public List<Order> getOrdersByUser(int userId) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getOrdersByUserId(userId);
        }
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = mapOrder(rs);
                    o.setItems(getOrderItems(o.getId()));
                    list.add(o);
                }
            }
        } catch (SQLException e) {
            return MockDataStore.getOrdersByUserId(userId);
        }
        return list.isEmpty() ? MockDataStore.getOrdersByUserId(userId) : list;
    }

    public Order getOrderById(int orderId) {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getOrderById(orderId);
        }
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order o = mapOrder(rs);
                    o.setItems(getOrderItems(o.getId()));
                    return o;
                }
            }
        } catch (SQLException e) {
            return MockDataStore.getOrderById(orderId);
        }
        return MockDataStore.getOrderById(orderId);
    }

    public List<Order> getAllOrders() {
        if (!DBConnection.isAvailable()) {
            return MockDataStore.getAllOrders();
        }
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order o = mapOrder(rs);
                o.setItems(getOrderItems(o.getId()));
                list.add(o);
            }
        } catch (SQLException e) {
            return MockDataStore.getAllOrders();
        }
        return list.isEmpty() ? MockDataStore.getAllOrders() : list;
    }

    public void updateStatus(int orderId, String status) {
        MockDataStore.updateOrderStatus(orderId, status);
        if (!DBConnection.isAvailable()) return;
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }

    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> list = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem oi = new OrderItem();
                    oi.setId(rs.getInt("id"));
                    oi.setOrderId(rs.getInt("order_id"));
                    oi.setProductId(rs.getInt("product_id"));
                    oi.setProductName(rs.getString("product_name"));
                    oi.setProductImage(rs.getString("product_image"));
                    oi.setUnitPrice(rs.getDouble("unit_price"));
                    oi.setQuantity(rs.getInt("quantity"));
                    list.add(oi);
                }
            }
        } catch (SQLException ignored) {}
        return list;
    }

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setOrderNumber(rs.getString("order_number"));
        o.setUserId(rs.getInt("user_id"));
        o.setTotalAmount(rs.getDouble("total_amount"));
        o.setDiscountAmount(rs.getDouble("discount_amount"));
        o.setDeliveryCharge(rs.getDouble("delivery_charge"));
        o.setPaymentMethod(rs.getString("payment_method"));
        o.setPaymentStatus(rs.getString("payment_status"));
        o.setShippingAddress(rs.getString("shipping_address"));
        o.setStatus(rs.getString("status"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        return o;
    }
}
