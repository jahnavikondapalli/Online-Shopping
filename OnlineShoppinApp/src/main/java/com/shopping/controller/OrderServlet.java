package com.shopping.controller;

import com.shopping.dao.CartDAO;
import com.shopping.dao.OrderDAO;
import com.shopping.model.Order;
import com.shopping.model.User;
import com.shopping.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(urlPatterns = {"/order", "/orders", "/order-success"})
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final OrderDAO orderDAO = new OrderDAO();
    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int userId = (user != null) ? user.getId() : 2;

        String path = req.getServletPath();

        if ("/order-success".equals(path)) {
            int orderId = WebUtil.parseInt(req.getParameter("id"), -1);
            Order o = orderDAO.getOrderById(orderId);
            if (o == null) {
                resp.sendRedirect(req.getContextPath() + "/home");
                return;
            }
            req.setAttribute("order", o);
            req.getRequestDispatcher("/order-success.jsp").forward(req, resp);
            return;
        }

        // /orders list
        List<Order> list = orderDAO.getOrdersByUser(userId);
        req.setAttribute("orders", list);
        req.getRequestDispatcher("/orders.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int userId = (user != null) ? user.getId() : 2;

        String address = req.getParameter("address");
        String payment = req.getParameter("paymentMethod");
        if (address == null || address.trim().isEmpty()) {
            address = (user != null && user.getAddress() != null)
                    ? user.getAddress() + ", " + user.getCity() + " - " + user.getPincode()
                    : "Flat 402, Green Glen Layout, Outer Ring Road, Bangalore - 560103";
        }
        if (payment == null || payment.trim().isEmpty()) {
            payment = "Cash on Delivery";
        }

        try {
            Order placed = orderDAO.placeOrder(userId, address, payment);
            session.setAttribute("cartCount", 0);
            if (placed != null) {
                resp.sendRedirect(req.getContextPath() + "/order-success?id=" + placed.getId());
                return;
            }
            WebUtil.redirectError(req, resp, "/cart", "Could not place order. Please try again.");
        } catch (SQLException | IllegalStateException e) {
            WebUtil.redirectError(req, resp, "/cart", "Error placing order: " + e.getMessage());
        }
    }
}
