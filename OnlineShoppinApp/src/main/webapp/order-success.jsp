<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Order Confirmed" scope="request"/>

<%
    if (request.getAttribute("order") == null) {
        int oId = com.shopping.util.WebUtil.parseInt(request.getParameter("id"), -1);
        if (oId > 0) {
            com.shopping.dao.OrderDAO oDao = new com.shopping.dao.OrderDAO();
            request.setAttribute("order", oDao.getOrderById(oId));
        }
    }
%>

<%@ include file="includes/header.jsp" %>

<div class="container">
    <div class="fk-order-success-card">
        <div class="fk-success-icon">
            <i class="fa-solid fa-check"></i>
        </div>
        <h1 style="font-size:1.8rem;font-weight:700;color:var(--fk-text);margin-bottom:8px;">Order Placed Successfully!</h1>
        <p style="color:var(--fk-text-muted);font-size:0.95rem;margin-bottom:20px;">
            Thank you for shopping on Flipkart. A confirmation email and SMS have been sent to your registered contact.
        </p>

        <div style="background:#f8fafc;border:1px solid var(--fk-card-border);border-radius:var(--fk-radius-sm);padding:14px 20px;display:inline-block;margin-bottom:24px;">
            <span style="color:var(--fk-text-muted);font-size:0.85rem;">Order Reference ID:</span>
            <strong style="color:var(--fk-blue);font-size:1.05rem;margin-left:8px;">
                <c:out value="${empty order.orderNumber ? 'OD1728639201948' : order.orderNumber}"/>
            </strong>
        </div>

        <!-- Flipkart Order Tracking Pipeline Timeline -->
        <div class="fk-timeline">
            <div class="fk-time-step completed">
                <div class="fk-time-node"><i class="fa-solid fa-check"></i></div>
                <span class="fk-time-label">Ordered</span>
            </div>
            <div class="fk-time-step completed">
                <div class="fk-time-node"><i class="fa-solid fa-box"></i></div>
                <span class="fk-time-label">Packed</span>
            </div>
            <div class="fk-time-step">
                <div class="fk-time-node"><i class="fa-solid fa-truck-fast"></i></div>
                <span class="fk-time-label">Shipped</span>
            </div>
            <div class="fk-time-step">
                <div class="fk-time-node"><i class="fa-solid fa-route"></i></div>
                <span class="fk-time-label">Out for Delivery</span>
            </div>
            <div class="fk-time-step">
                <div class="fk-time-node"><i class="fa-solid fa-house-chimney"></i></div>
                <span class="fk-time-label">Delivered</span>
            </div>
        </div>

        <!-- Order Summary Details -->
        <div style="text-align:left;background:#ffffff;border:1px solid var(--fk-card-border);border-radius:4px;padding:20px;margin-bottom:24px;">
            <h3 style="font-size:1rem;font-weight:700;margin-bottom:12px;border-bottom:1px solid var(--fk-card-border);padding-bottom:8px;">
                Delivery Details
            </h3>
            <p style="font-size:0.9rem;line-height:1.6;color:var(--fk-text-light);">
                <strong>Delivery Address:</strong> <c:out value="${empty order.shippingAddress ? 'Flat 402, Green Glen Layout, Outer Ring Road, Bangalore - 560103' : order.shippingAddress}"/><br>
                <strong>Payment Mode:</strong> <c:out value="${empty order.paymentMethod ? 'Cash on Delivery' : order.paymentMethod}"/><br>
                <strong>Total Amount Paid:</strong> ₹<fmt:formatNumber value="${empty order.totalAmount ? 69999 : order.totalAmount}" pattern="#,##0"/>
            </p>
        </div>

        <div style="display:flex;gap:14px;justify-content:center;">
            <a href="${ctx}/products" class="fk-btn-cart-lg" style="width:auto;padding:12px 32px;">
                <i class="fa-solid fa-bag-shopping"></i> Continue Shopping
            </a>
            <a href="${ctx}/orders" class="fk-view-all-btn" style="padding:12px 28px;font-size:0.95rem;display:inline-flex;align-items:center;">
                <i class="fa-solid fa-receipt" style="margin-right:8px;"></i> View All Orders
            </a>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
