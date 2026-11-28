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

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?error=Please+login+to+view+profile");
            return;
        }
        User latest = userDAO.getById(user.getId());
        if (latest != null) {
            session.setAttribute("user", latest);
        }
        req.getRequestDispatcher("/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String city = req.getParameter("city");
        String pincode = req.getParameter("pincode");

        user.setName(name != null ? name.trim() : user.getName());
        user.setPhone(phone != null ? phone.trim() : user.getPhone());
        user.setAddress(address != null ? address.trim() : user.getAddress());
        user.setCity(city != null ? city.trim() : user.getCity());
        user.setPincode(pincode != null ? pincode.trim() : user.getPincode());

        userDAO.updateProfile(user);
        session.setAttribute("user", user);

        WebUtil.redirectSuccess(req, resp, "/profile", "Profile updated successfully!");
    }
}
