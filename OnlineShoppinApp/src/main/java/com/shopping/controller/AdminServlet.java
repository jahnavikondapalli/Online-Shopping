package com.shopping.controller;

import com.shopping.dao.OrderDAO;
import com.shopping.dao.ProductDAO;
import com.shopping.model.Order;
import com.shopping.model.Product;
import com.shopping.model.User;
import com.shopping.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/dashboard", "/admin/products", "/admin/add-product", "/admin/orders"})
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    private boolean checkAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login?error=Access+denied.+Admin+login+required.");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String path = req.getServletPath();

        if ("/admin/dashboard".equals(path)) {
            List<Product> products = productDAO.getAll();
            List<Order> orders = orderDAO.getAllOrders();

            double totalRevenue = 0.0;
            for (Order o : orders) {
                totalRevenue += o.getTotalAmount();
            }

            req.setAttribute("productsCount", products.size());
            req.setAttribute("ordersCount", orders.size());
            req.setAttribute("totalRevenue", totalRevenue);
            req.setAttribute("recentOrders", orders.subList(0, Math.min(5, orders.size())));
            req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, resp);
            return;
        }

        if ("/admin/products".equals(path)) {
            String action = req.getParameter("action");
            if ("delete".equalsIgnoreCase(action)) {
                int id = WebUtil.parseInt(req.getParameter("id"), -1);
                if (id > 0) {
                    productDAO.delete(id);
                    WebUtil.redirectSuccess(req, resp, "/admin/products", "Product deleted successfully");
                    return;
                }
            }
            req.setAttribute("products", productDAO.getAll());
            req.getRequestDispatcher("/admin/manage-products.jsp").forward(req, resp);
            return;
        }

        if ("/admin/add-product".equals(path)) {
            req.getRequestDispatcher("/admin/add-product.jsp").forward(req, resp);
            return;
        }

        if ("/admin/orders".equals(path)) {
            String action = req.getParameter("action");
            if ("updateStatus".equalsIgnoreCase(action)) {
                int orderId = WebUtil.parseInt(req.getParameter("id"), -1);
                String status = req.getParameter("status");
                if (orderId > 0 && status != null) {
                    orderDAO.updateStatus(orderId, status);
                    WebUtil.redirectSuccess(req, resp, "/admin/orders", "Order #" + orderId + " updated to " + status);
                    return;
                }
            }
            req.setAttribute("orders", orderDAO.getAllOrders());
            req.getRequestDispatcher("/admin/manage-orders.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkAdmin(req, resp)) return;

        String path = req.getServletPath();

        if ("/admin/add-product".equals(path)) {
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            String category = req.getParameter("category");
            String brand = req.getParameter("brand");
            double price = WebUtil.parseDouble(req.getParameter("price"), 0.0);
            double originalPrice = WebUtil.parseDouble(req.getParameter("originalPrice"), price);
            int stock = WebUtil.parseInt(req.getParameter("stock"), 10);
            String imageUrl = req.getParameter("imageUrl");

            if (name == null || name.isBlank() || price <= 0 || imageUrl == null || imageUrl.isBlank()) {
                WebUtil.redirectError(req, resp, "/admin/add-product", "Please fill required fields (Name, Price, Image URL)");
                return;
            }

            int discount = (originalPrice > price) ? (int) Math.round(((originalPrice - price) / originalPrice) * 100) : 0;

            Product p = new Product(0, name.trim(), description, category, brand, price, originalPrice, discount, 4.4, 15, stock, imageUrl.trim(), true, true);
            productDAO.add(p);

            WebUtil.redirectSuccess(req, resp, "/admin/products", "Product added successfully to Flipkart catalog!");
        }
    }
}
