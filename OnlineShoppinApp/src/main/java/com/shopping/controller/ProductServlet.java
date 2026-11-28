package com.shopping.controller;

import com.shopping.dao.CartDAO;
import com.shopping.dao.ProductDAO;
import com.shopping.model.Product;
import com.shopping.model.User;
import com.shopping.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/home", "/products", "/product-details"})
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ProductDAO productDAO = new ProductDAO();
    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Update cartCount in session if user is logged in
        User user = (User) req.getSession().getAttribute("user");
        if (user != null) {
            req.getSession().setAttribute("cartCount", cartDAO.getCartCount(user.getId()));
        }

        String servletPath = req.getServletPath();

        // Details page route
        if ("/product-details".equals(servletPath) || req.getParameter("id") != null) {
            int id = WebUtil.parseInt(req.getParameter("id"), -1);
            Product p = productDAO.getById(id);
            if (p == null) {
                WebUtil.redirectError(req, resp, "/products", "Product not found");
                return;
            }
            req.setAttribute("product", p);
            req.setAttribute("related", productDAO.getRelated(p.getCategory(), p.getId(), 4));
            req.getRequestDispatcher("/product-details.jsp").forward(req, resp);
            return;
        }

        // Home route
        if ("/home".equals(servletPath)) {
            req.setAttribute("featured", productDAO.getLatest(8));
            req.setAttribute("deals", productDAO.getAll());
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        // Product Catalog / Search route
        String category = req.getParameter("category");
        String keyword = req.getParameter("q");
        String sort = req.getParameter("sort");

        List<Product> list = productDAO.search(keyword, category);

        // Sorting
        if ("price_asc".equalsIgnoreCase(sort)) {
            list.sort((a, b) -> Double.compare(a.getPrice(), b.getPrice()));
        } else if ("price_desc".equalsIgnoreCase(sort)) {
            list.sort((a, b) -> Double.compare(b.getPrice(), a.getPrice()));
        } else if ("rating".equalsIgnoreCase(sort)) {
            list.sort((a, b) -> Double.compare(b.getRating(), a.getRating()));
        } else if ("discount".equalsIgnoreCase(sort)) {
            list.sort((a, b) -> Integer.compare(b.getDiscountPercent(), a.getDiscountPercent()));
        }

        req.setAttribute("products", list);
        req.setAttribute("selectedCategory", category != null ? category : "All");
        req.setAttribute("keyword", keyword);
        req.setAttribute("sort", sort);
        req.getRequestDispatcher("/products.jsp").forward(req, resp);
    }
}
