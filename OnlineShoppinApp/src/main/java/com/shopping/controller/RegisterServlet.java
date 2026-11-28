package com.shopping.controller;

import com.shopping.dao.UserDAO;
import com.shopping.model.User;
import com.shopping.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String city = req.getParameter("city");
        String pincode = req.getParameter("pincode");

        if (name == null || name.isBlank() || email == null || email.isBlank() || password == null || password.isBlank()) {
            WebUtil.redirectError(req, resp, "/register", "Please fill in all required fields.");
            return;
        }

        User u = new User();
        u.setName(name.trim());
        u.setEmail(email.trim().toLowerCase());
        u.setPassword(password);
        u.setPhone(phone != null ? phone.trim() : "");
        u.setAddress(address != null ? address.trim() : "");
        u.setCity(city != null && !city.isBlank() ? city.trim() : "Bangalore");
        u.setPincode(pincode != null && !pincode.isBlank() ? pincode.trim() : "560001");
        u.setRole("USER");

        boolean ok = userDAO.register(u);
        if (ok) {
            User logged = userDAO.login(u.getEmail(), password);
            if (logged != null) {
                req.getSession().setAttribute("user", logged);
                req.getSession().setAttribute("cartCount", 0);
            }
            WebUtil.redirectSuccess(req, resp, "/home", "Account created successfully! Welcome to Flipkart.");
        } else {
            WebUtil.redirectError(req, resp, "/register", "Email is already registered. Please login.");
        }
    }
}
