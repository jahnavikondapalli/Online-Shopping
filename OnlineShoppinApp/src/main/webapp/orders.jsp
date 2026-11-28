<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="My Orders" scope="request"/>

<%
    if (request.getAttribute("orders") == null) {
        com.shopping.model.User u = (com.shopping.model.User) session.getAttribute("user");
        int uId = (u != null) ? u.getId() : 2;
        com.shopping.dao.OrderDAO oDao = new com.shopping.dao.OrderDAO();
        request.setAttribute("orders", oDao.getOrdersByUser(uId));
    }
%>

<%@ include file="includes/header.jsp" %>

<div class="container" style="max-width:1040px;margin-top:20px;">
    <div style="margin-bottom:16px;">
        <h1 style="font-size:1.4rem;font-weight:700;">My Orders</h1>
        <p style="font-size:0.88rem;color:var(--fk-text-muted);">Track, return, or buy items again</p>
    </div>

    <c:choose>
        <c:when test="${empty orders}">
            <div style="background:var(--fk-white);border-radius:var(--fk-radius-sm);box-shadow:var(--fk-shadow-sm);padding:60px 20px;text-align:center;">
                <i class="fa-solid fa-box-archive" style="font-size:3.5rem;color:var(--fk-text-muted);margin-bottom:16px;"></i>
                <h3 style="font-size:1.2rem;margin-bottom:8px;">You haven't placed any orders yet</h3>
                <p style="color:var(--fk-text-muted);margin-bottom:20px;">Browse products and find something you like!</p>
                <a href="${ctx}/products" class="fk-btn-cart-lg" style="width:auto;display:inline-flex;padding:12px 32px;">Start Shopping</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="o" items="${orders}">
                <div style="background:var(--fk-white);border:1px solid var(--fk-card-border);border-radius:var(--fk-radius-sm);box-shadow:var(--fk-shadow-sm);margin-bottom:16px;overflow:hidden;">
                    <!-- Order Top Header -->
                    <div style="background:#f8fafc;padding:14px 20px;border-bottom:1px solid var(--fk-card-border);display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;">
                        <div>
                            <span style="font-size:0.8rem;color:var(--fk-text-muted);text-transform:uppercase;">ORDER NUMBER:</span>
                            <strong style="color:var(--fk-blue);font-size:0.95rem;margin-left:6px;"><c:out value="${o.orderNumber}"/></strong>
                        </div>
                        <div>
                            <span style="font-size:0.8rem;color:var(--fk-text-muted);text-transform:uppercase;">TOTAL:</span>
                            <strong style="color:var(--fk-text);font-size:0.95rem;margin-left:6px;">₹<fmt:formatNumber value="${o.totalAmount}" pattern="#,##0"/></strong>
                        </div>
                        <div>
                            <span style="background:var(--fk-green-bg);color:var(--fk-green);font-size:0.8rem;font-weight:700;padding:4px 10px;border-radius:12px;">
                                <i class="fa-solid fa-circle-check"></i> <c:out value="${o.status}"/>
                            </span>
                        </div>
                    </div>

                    <!-- Items inside Order -->
                    <div style="padding:16px 20px;">
                        <c:forEach var="item" items="${o.items}">
                            <div style="display:flex;gap:18px;align-items:center;padding:10px 0;border-bottom:1px solid #f1f5f9;">
                                <img src="<c:out value='${item.productImage}'/>" alt="" style="width:64px;height:64px;object-fit:contain;border-radius:4px;">
                                <div style="flex:1;">
                                    <h4 style="font-size:0.92rem;font-weight:600;margin-bottom:4px;"><c:out value="${item.productName}"/></h4>
                                    <div style="font-size:0.82rem;color:var(--fk-text-muted);">
                                        Price: ₹<fmt:formatNumber value="${item.unitPrice}" pattern="#,##0"/> | Qty: ${item.quantity}
                                    </div>
                                </div>
                                <div style="display:flex;gap:8px;">
                                    <a href="${ctx}/products?id=${item.productId}" class="fk-login-btn" style="padding:6px 14px;font-size:0.82rem;">
                                        Buy Again
                                    </a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="includes/footer.jsp" %>
