<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Manage Orders" scope="request"/>

<%
    if (request.getAttribute("orders") == null) {
        com.shopping.dao.OrderDAO oDao = new com.shopping.dao.OrderDAO();
        request.setAttribute("orders", oDao.getAllOrders());
    }
%>

<%@ include file="../includes/admin-header.jsp" %>

<div class="container">
    <div style="margin-bottom:20px;">
        <h1 style="font-size:1.5rem;font-weight:700;">Customer Orders &amp; Fulfillment</h1>
        <p style="color:#64748b;font-size:0.88rem;">Track and update delivery tracking status for student orders</p>
    </div>

    <div style="background:#ffffff;border:1px solid #e2e8f0;border-radius:8px;padding:24px;box-shadow:0 1px 3px rgba(0,0,0,0.06);">
        <c:choose>
            <c:when test="${empty orders}">
                <p style="color:#64748b;text-align:center;padding:40px 0;">No orders placed yet.</p>
            </c:when>
            <c:otherwise>
                <div style="overflow-x:auto;">
                    <table style="width:100%;border-collapse:collapse;font-size:0.9rem;">
                        <thead>
                            <tr style="border-bottom:2px solid #e2e8f0;text-align:left;color:#64748b;">
                                <th style="padding:10px;">Order #</th>
                                <th style="padding:10px;">Shipping Address</th>
                                <th style="padding:10px;">Items</th>
                                <th style="padding:10px;">Total</th>
                                <th style="padding:10px;">Current Status</th>
                                <th style="padding:10px;">Change Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="o" items="${orders}">
                                <tr style="border-bottom:1px solid #f1f5f9;">
                                    <td style="padding:12px 10px;font-weight:700;color:var(--fk-blue);"><c:out value="${o.orderNumber}"/></td>
                                    <td style="padding:12px 10px;max-width:240px;color:#475569;font-size:0.85rem;"><c:out value="${o.shippingAddress}"/></td>
                                    <td style="padding:12px 10px;font-size:0.85rem;">
                                        <c:forEach var="it" items="${o.items}">
                                            <div>• <c:out value="${it.productName}"/> (x${it.quantity})</div>
                                        </c:forEach>
                                    </td>
                                    <td style="padding:12px 10px;font-weight:700;">₹<fmt:formatNumber value="${o.totalAmount}" pattern="#,##0"/></td>
                                    <td style="padding:12px 10px;">
                                        <span style="background:#e0f2fe;color:#0369a1;font-weight:700;font-size:0.75rem;padding:3px 8px;border-radius:12px;">
                                            <c:out value="${o.status}"/>
                                        </span>
                                    </td>
                                    <td style="padding:12px 10px;">
                                        <div style="display:flex;gap:6px;">
                                            <a href="${ctx}/admin/orders?action=updateStatus&id=${o.id}&status=PACKED" 
                                               style="font-size:0.75rem;padding:3px 8px;background:#f1f5f9;border-radius:4px;color:#1e293b;font-weight:600;">PACKED</a>
                                            <a href="${ctx}/admin/orders?action=updateStatus&id=${o.id}&status=SHIPPED" 
                                               style="font-size:0.75rem;padding:3px 8px;background:#fef3c7;border-radius:4px;color:#b45309;font-weight:600;">SHIPPED</a>
                                            <a href="${ctx}/admin/orders?action=updateStatus&id=${o.id}&status=DELIVERED" 
                                               style="font-size:0.75rem;padding:3px 8px;background:#dcfce7;border-radius:4px;color:#15803d;font-weight:600;">DELIVERED</a>
                                        </div>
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
