<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Shopping Cart" scope="request"/>

<%
    // Ensure cartItems are loaded if accessed directly as cart.jsp
    if (request.getAttribute("cartItems") == null) {
        com.shopping.model.User u = (com.shopping.model.User) session.getAttribute("user");
        int uId = (u != null) ? u.getId() : 2;
        com.shopping.dao.CartDAO cDao = new com.shopping.dao.CartDAO();
        java.util.List<com.shopping.model.CartItem> cItems = cDao.getCartItems(uId);
        double tOrig = 0, tPrice = 0;
        for (com.shopping.model.CartItem ci : cItems) {
            tOrig += ci.getOriginalSubtotal();
            tPrice += ci.getSubtotal();
        }
        request.setAttribute("cartItems", cItems);
        request.setAttribute("totalOriginal", tOrig);
        request.setAttribute("totalPrice", tPrice);
        request.setAttribute("totalDiscount", tOrig - tPrice);
        session.setAttribute("cartCount", cDao.getCartCount(uId));
    }
%>

<%@ include file="includes/header.jsp" %>

<div class="container">
    <c:choose>
        <c:when test="${empty cartItems}">
            <!-- Empty Cart State -->
            <div style="background:var(--fk-white);border-radius:var(--fk-radius-sm);box-shadow:var(--fk-shadow-sm);padding:60px 20px;text-align:center;margin-top:20px;">
                <img src="https://rukminim2.flixcart.com/www/800/800/promos/16/05/2019/d438a32e-765a-4d8b-b4a6-520b560971e8.png?q=90" 
                     alt="Empty Cart" style="max-width:220px;margin:0 auto 20px;opacity:0.9;">
                <h3 style="font-size:1.3rem;font-weight:600;margin-bottom:8px;">Your cart is empty!</h3>
                <p style="color:var(--fk-text-muted);font-size:0.9rem;margin-bottom:24px;">Explore our wide selection and discover great deals.</p>
                <a href="${ctx}/products" class="fk-btn-cart-lg" style="display:inline-flex;width:auto;padding:12px 32px;">Shop Now</a>
            </div>
        </c:when>
        <c:otherwise>
            <!-- Flipkart 2-Column Cart Layout -->
            <div class="fk-cart-layout">
                <!-- Left Column: Cart Items -->
                <div class="fk-cart-list">
                    <!-- Delivery Address Bar -->
                    <div style="padding:14px 20px;background:#f8fafc;border-bottom:1px solid var(--fk-card-border);display:flex;align-items:center;justify-content:space-between;">
                        <div style="font-size:0.9rem;">
                            Deliver to: <strong><c:out value="${empty sessionScope.user.name ? 'Rahul Sharma' : sessionScope.user.name}"/></strong>, 560103
                        </div>
                        <a href="${ctx}/profile" style="color:var(--fk-blue);font-weight:700;font-size:0.85rem;">Change</a>
                    </div>

                    <div class="fk-cart-header">
                        Flipkart Shopping Cart (${cartItems.size()} Items)
                    </div>

                    <c:forEach var="item" items="${cartItems}">
                        <div class="fk-cart-item">
                            <!-- Image -->
                            <img src="<c:out value='${item.product.imageUrl}'/>" alt="<c:out value='${item.product.name}'/>" class="fk-cart-item-img">

                            <!-- Info -->
                            <div class="fk-cart-item-info">
                                <a href="${ctx}/products?id=${item.product.id}" class="fk-cart-item-title">
                                    <c:out value="${item.product.name}"/>
                                </a>
                                <div style="font-size:0.8rem;color:var(--fk-text-muted);margin-bottom:8px;">
                                    Seller: SuperComNet <span class="fk-assured-badge" style="margin-left:6px;"><i class="fa-solid fa-circle-check"></i> Assured</span>
                                </div>

                                <!-- Price -->
                                <div class="fk-price-row">
                                    <span class="fk-price-curr" style="font-size:1.25rem;">
                                        ₹<fmt:formatNumber value="${item.product.price}" pattern="#,##0"/>
                                    </span>
                                    <c:if test="${item.product.originalPrice > item.product.price}">
                                        <span class="fk-price-orig">
                                            ₹<fmt:formatNumber value="${item.product.originalPrice}" pattern="#,##0"/>
                                        </span>
                                        <span class="fk-price-discount">${item.product.discountPercent}% Off</span>
                                    </c:if>
                                </div>

                                <!-- Quantity Controls & Remove -->
                                <div class="fk-qty-control">
                                    <!-- Decrement -->
                                    <form action="${ctx}/cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <input type="hidden" name="quantity" value="${item.quantity - 1}">
                                        <button type="submit" class="fk-qty-btn" title="Decrease Quantity">-</button>
                                    </form>

                                    <!-- Current Quantity -->
                                    <input type="text" class="fk-qty-input" value="${item.quantity}" readonly>

                                    <!-- Increment -->
                                    <form action="${ctx}/cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <input type="hidden" name="quantity" value="${item.quantity + 1}">
                                        <button type="submit" class="fk-qty-btn" title="Increase Quantity">+</button>
                                    </form>

                                    <!-- Remove Action -->
                                    <form action="${ctx}/cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <button type="submit" class="fk-cart-remove-btn">
                                            <i class="fa-regular fa-trash-can"></i> REMOVE
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <!-- Bottom Bar with Place Order Button -->
                    <div style="padding:16px 20px;display:flex;justify-content:flex-end;background:#ffffff;border-top:1px solid var(--fk-card-border);box-shadow:0 -2px 10px rgba(0,0,0,0.04);">
                        <a href="${ctx}/checkout" class="fk-btn-buy-lg" style="padding:14px 44px;font-size:1.05rem;">
                            PLACE ORDER <i class="fa-solid fa-arrow-right"></i>
                        </a>
                    </div>
                </div>

                <!-- Right Column: Price Details Card -->
                <div class="fk-price-card">
                    <div class="fk-price-card-title">PRICE DETAILS</div>
                    <div class="fk-price-rows">
                        <div class="fk-price-item">
                            <span>Price (${cartItems.size()} items)</span>
                            <span>₹<fmt:formatNumber value="${totalOriginal > 0 ? totalOriginal : totalPrice}" pattern="#,##0"/></span>
                        </div>
                        <div class="fk-price-item">
                            <span>Discount</span>
                            <span style="color:var(--fk-green);font-weight:600;">- ₹<fmt:formatNumber value="${totalDiscount}" pattern="#,##0"/></span>
                        </div>
                        <div class="fk-price-item">
                            <span>Delivery Charges</span>
                            <span style="color:var(--fk-green);font-weight:600;">FREE</span>
                        </div>
                        <div class="fk-price-item">
                            <span>Packaging Fee</span>
                            <span>₹59</span>
                        </div>
                        <div class="fk-price-item total">
                            <span>Total Amount</span>
                            <span style="color:var(--fk-text);">₹<fmt:formatNumber value="${totalPrice + 59}" pattern="#,##0"/></span>
                        </div>
                    </div>
                    <div class="fk-savings-highlight">
                        <i class="fa-solid fa-piggy-bank"></i> You will save ₹<fmt:formatNumber value="${totalDiscount}" pattern="#,##0"/> on this order!
                    </div>

                    <!-- Safe & Secure Badge -->
                    <div style="padding:16px 20px;display:flex;align-items:center;gap:12px;color:var(--fk-text-muted);font-size:0.82rem;border-top:1px solid var(--fk-card-border);">
                        <i class="fa-solid fa-shield-halved" style="font-size:1.8rem;color:#94a3b8;"></i>
                        <div>Safe and Secure Payments. Easy returns. 100% Authentic products.</div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="includes/footer.jsp" %>
