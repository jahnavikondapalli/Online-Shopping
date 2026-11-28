package com.shopping.controller;

import com.shopping.dao.CartDAO;
import com.shopping.model.CartItem;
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

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        // If guest user, allow viewing cart with temporary guest ID 2 or redirect
        int userId = (user != null) ? user.getId() : 2;

        List<CartItem> items = cartDAO.getCartItems(userId);
        session.setAttribute("cartCount", cartDAO.getCartCount(userId));

        double totalOriginal = 0;
        double totalPrice = 0;
        for (CartItem ci : items) {
            totalOriginal += ci.getOriginalSubtotal();
            totalPrice += ci.getSubtotal();
        }
        double totalDiscount = totalOriginal - totalPrice;

        req.setAttribute("cartItems", items);
        req.setAttribute("totalOriginal", totalOriginal);
        req.setAttribute("totalPrice", totalPrice);
        req.setAttribute("totalDiscount", totalDiscount);
        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int userId = (user != null) ? user.getId() : 2;

        String action = req.getParameter("action");
        int productId = WebUtil.parseInt(req.getParameter("productId"), -1);
        int qty = WebUtil.parseInt(req.getParameter("quantity"), 1);

        if ("add".equalsIgnoreCase(action)) {
            if (productId > 0) {
                cartDAO.addOrUpdate(userId, productId, qty);
                session.setAttribute("cartCount", cartDAO.getCartCount(userId));
                String buyNow = req.getParameter("buyNow");
                if ("true".equalsIgnoreCase(buyNow)) {
                    resp.sendRedirect(req.getContextPath() + "/checkout");
                    return;
                }
                WebUtil.redirectSuccess(req, resp, "/cart", "Item added to cart!");
                return;
            }
        } else if ("update".equalsIgnoreCase(action)) {
            if (productId > 0) {
                cartDAO.updateQuantity(userId, productId, qty);
                session.setAttribute("cartCount", cartDAO.getCartCount(userId));
                WebUtil.redirectSuccess(req, resp, "/cart", "Cart updated!");
                return;
            }
        } else if ("remove".equalsIgnoreCase(action)) {
            if (productId > 0) {
                cartDAO.remove(userId, productId);
                session.setAttribute("cartCount", cartDAO.getCartCount(userId));
                WebUtil.redirectSuccess(req, resp, "/cart", "Item removed from cart!");
                return;
            }
        } else if ("clear".equalsIgnoreCase(action)) {
            cartDAO.clear(userId);
            session.setAttribute("cartCount", 0);
            WebUtil.redirectSuccess(req, resp, "/cart", "Cart cleared!");
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}
