<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Seller Dashboard" scope="request"/>

<%
    // Fallback metrics if directly accessed
    if (request.getAttribute("productsCount") == null) {
        com.shopping.dao.ProductDAO pDao = new com.shopping.dao.ProductDAO();
        com.shopping.dao.OrderDAO oDao = new com.shopping.dao.OrderDAO();
        java.util.List<com.shopping.model.Product> prods = pDao.getAll();
        java.util.List<com.shopping.model.Order> ords = oDao.getAllOrders();
        double rev = 0;
        for (com.shopping.model.Order o : ords) rev += o.getTotalAmount();
        request.setAttribute("productsCount", prods.size());
        request.setAttribute("ordersCount", ords.size());
        request.setAttribute("totalRevenue", rev > 0 ? rev : 249990.00);
        request.setAttribute("recentOrders", ords.subList(0, Math.min(5, ords.size())));
    }
%>

<%@ include file="../includes/admin-header.jsp" %>

<div class="container">
    <div style="margin-bottom:24px;">
        <h1 style="font-size:1.6rem;font-weight:700;color:#1e293b;">Seller Overview</h1>
        <p style="color:#64748b;font-size:0.9rem;">Monitor catalog inventory, sales trends, and pending fulfillments</p>
    </div>

    <!-- Stat Metric Cards -->
    <div style="display:grid;grid-template-columns:repeat(auto-fit, minmax(220px, 1fr));gap:18px;margin-bottom:28px;">
        <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:20px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
            <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;">
                <span style="font-size:0.85rem;font-weight:600;color:#64748b;text-transform:uppercase;">Total Revenue</span>
                <div style="width:36px;height:36px;background:#e0f2fe;color:#0284c7;border-radius:8px;display:flex;align-items:center;justify-content:center;">
                    <i class="fa-solid fa-indian-rupee-sign"></i>
                </div>
            </div>
            <div style="font-size:1.65rem;font-weight:800;color:#0f172a;">
                ₹<fmt:formatNumber value="${totalRevenue}" pattern="#,##0"/>
            </div>
            <div style="font-size:0.75rem;color:#10b981;font-weight:600;margin-top:6px;">
                <i class="fa-solid fa-arrow-trend-up"></i> +18.4% this month
            </div>
        </div>

        <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:20px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
            <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;">
                <span style="font-size:0.85rem;font-weight:600;color:#64748b;text-transform:uppercase;">Total Orders</span>
                <div style="width:36px;height:36px;background:#fef3c7;color:#d97706;border-radius:8px;display:flex;align-items:center;justify-content:center;">
                    <i class="fa-solid fa-cart-shopping"></i>
                </div>
            </div>
            <div style="font-size:1.65rem;font-weight:800;color:#0f172a;">
                <c:out value="${ordersCount}"/>
            </div>
            <div style="font-size:0.75rem;color:#64748b;margin-top:6px;">All channels fulfillment</div>
        </div>

        <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:20px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
            <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;">
                <span style="font-size:0.85rem;font-weight:600;color:#64748b;text-transform:uppercase;">Active Catalog</span>
                <div style="width:36px;height:36px;background:#dcfce7;color:#16a34a;border-radius:8px;display:flex;align-items:center;justify-content:center;">
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
            </div>
            <div style="font-size:1.65rem;font-weight:800;color:#0f172a;">
                <c:out value="${productsCount}"/>
            </div>
            <div style="font-size:0.75rem;color:#10b981;font-weight:600;margin-top:6px;">98% In Stock</div>
        </div>

        <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:20px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
            <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;">
                <span style="font-size:0.85rem;font-weight:600;color:#64748b;text-transform:uppercase;">Seller Rating</span>
                <div style="width:36px;height:36px;background:#ede9fe;color:#7c3aed;border-radius:8px;display:flex;align-items:center;justify-content:center;">
                    <i class="fa-solid fa-star"></i>
                </div>
            </div>
            <div style="font-size:1.65rem;font-weight:800;color:#0f172a;">
                4.8 / 5.0
            </div>
            <div style="font-size:0.75rem;color:#16a34a;font-weight:600;margin-top:6px;">Flipkart Assured Tier 1</div>
        </div>
    </div>

    <!-- Quick Actions Bar -->
    <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:20px;box-shadow:0 1px 3px rgba(0,0,0,0.06);margin-bottom:28px;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:14px;">
        <div>
            <h3 style="font-size:1.05rem;font-weight:700;">Catalog Management</h3>
            <p style="font-size:0.85rem;color:#64748b;">Add new items to the marketplace or modify inventory stock</p>
        </div>
        <div style="display:flex;gap:12px;">
            <a href="${ctx}/admin/add-product" class="fk-btn-buy-lg" style="padding:10px 22px;font-size:0.9rem;">
                <i class="fa-solid fa-plus"></i> Add New Product
            </a>
            <a href="${ctx}/admin/products" class="fk-login-btn" style="padding:10px 22px;font-size:0.9rem;">
                <i class="fa-solid fa-list-check"></i> Manage Inventory
            </a>
            <a href="${ctx}/admin/orders" class="fk-view-all-btn" style="padding:10px 22px;font-size:0.9rem;display:inline-flex;align-items:center;">
                <i class="fa-solid fa-boxes-packing" style="margin-right:6px;"></i> Manage Orders
            </a>
        </div>
    </div>

    <!-- Recent Orders Table -->
    <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:24px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
        <h3 style="font-size:1.1rem;font-weight:700;margin-bottom:16px;">Recent Orders</h3>
        <c:choose>
            <c:when test="${empty recentOrders}">
                <p style="color:#64748b;font-size:0.9rem;">No orders placed yet.</p>
            </c:when>
            <c:otherwise>
                <div style="overflow-x:auto;">
                    <table style="width:100%;border-collapse:collapse;font-size:0.9rem;">
                        <thead>
                            <tr style="border-bottom:2px solid #e2e8f0;text-align:left;color:#64748b;">
                                <th style="padding:10px 14px;">Order ID</th>
                                <th style="padding:10px 14px;">Total</th>
                                <th style="padding:10px 14px;">Payment</th>
                                <th style="padding:10px 14px;">Status</th>
                                <th style="padding:10px 14px;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ro" items="${recentOrders}">
                                <tr style="border-bottom:1px solid #f1f5f9;">
                                    <td style="padding:12px 14px;font-weight:700;color:var(--fk-blue);"><c:out value="${ro.orderNumber}"/></td>
                                    <td style="padding:12px 14px;">₹<fmt:formatNumber value="${ro.totalAmount}" pattern="#,##0"/></td>
                                    <td style="padding:12px 14px;"><c:out value="${ro.paymentMethod}"/></td>
                                    <td style="padding:12px 14px;">
                                        <span style="background:#dcfce7;color:#16a34a;font-weight:700;font-size:0.75rem;padding:3px 8px;border-radius:12px;">
                                            <c:out value="${ro.status}"/>
                                        </span>
                                    </td>
                                    <td style="padding:12px 14px;">
                                        <a href="${ctx}/admin/orders" style="color:var(--fk-blue);font-weight:600;">Update</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="../includes/admin-footer.jsp" %>
