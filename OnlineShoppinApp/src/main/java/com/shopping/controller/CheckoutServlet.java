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

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        int userId = (user != null) ? user.getId() : 2;

        List<CartItem> items = cartDAO.getCartItems(userId);
        if (items.isEmpty()) {
            WebUtil.redirectError(req, resp, "/products", "Your cart is empty. Please add items before checkout.");
            return;
        }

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
        req.getRequestDispatcher("/checkout.jsp").forward(req, resp);
    }
}
