<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Checkout" scope="request"/>

<%
    // Ensure cart items and pricing are ready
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
    }
%>

<%@ include file="includes/header.jsp" %>

<div class="container">
    <div class="fk-checkout-layout">
        <!-- Left: 4-Step Flipkart Accordion Flow -->
        <div class="fk-checkout-steps">
            <!-- Step 1: Login -->
            <div class="fk-accordion-step">
                <div class="fk-step-header">
                    <span class="fk-step-num">1</span>
                    <span class="fk-step-title">LOGIN</span>
                    <i class="fa-solid fa-circle-check" style="color:var(--fk-green);margin-left:auto;"></i>
                </div>
                <div class="fk-step-body" style="background:#fafafa;padding:14px 20px;">
                    <div style="font-size:0.92rem;">
                        <strong><c:out value="${empty sessionScope.user.name ? 'Rahul Sharma' : sessionScope.user.name}"/></strong>
                        <span style="color:var(--fk-text-muted);margin-left:12px;">
                            <c:out value="${empty sessionScope.user.email ? 'rahul@gmail.com' : sessionScope.user.email}"/>
                        </span>
                    </div>
                </div>
            </div>

            <!-- Step 2: Delivery Address -->
            <div class="fk-accordion-step">
                <div class="fk-step-header" style="background:var(--fk-blue);color:#ffffff;">
                    <span class="fk-step-num" style="background:#ffffff;color:var(--fk-blue);">2</span>
                    <span class="fk-step-title" style="color:#ffffff;">DELIVERY ADDRESS</span>
                </div>
                <div class="fk-step-body">
                    <form action="${ctx}/order" method="post" id="checkoutForm">
                        <div style="padding:16px;border:1px solid #cbd5e1;border-radius:4px;background:#f8fafc;margin-bottom:16px;">
                            <label style="display:flex;align-items:flex-start;gap:12px;cursor:pointer;">
                                <input type="radio" name="addressOption" value="default" checked style="accent-color:var(--fk-blue);margin-top:4px;">
                                <div>
                                    <div style="font-weight:700;font-size:0.95rem;margin-bottom:4px;">
                                        <c:out value="${empty sessionScope.user.name ? 'Rahul Sharma' : sessionScope.user.name}"/> 
                                        <span style="background:#e2e8f0;font-size:0.75rem;padding:2px 8px;border-radius:4px;margin-left:6px;">HOME</span>
                                        <span style="color:var(--fk-text-muted);font-weight:400;margin-left:10px;">9898989898</span>
                                    </div>
                                    <div style="font-size:0.88rem;color:var(--fk-text-light);line-height:1.4;">
                                        <c:out value="${empty sessionScope.user.address ? 'Flat 402, Green Glen Layout, Outer Ring Road' : sessionScope.user.address}"/>, 
                                        <c:out value="${empty sessionScope.user.city ? 'Bangalore' : sessionScope.user.city}"/> - 
                                        <c:out value="${empty sessionScope.user.pincode ? '560103' : sessionScope.user.pincode}"/>
                                    </div>
                                    <input type="hidden" name="address" value="Flat 402, Green Glen Layout, Outer Ring Road, Bangalore - 560103">
                                </div>
                            </label>
                        </div>

                        <!-- Step 3: Order Summary -->
                        <div class="fk-accordion-step" style="margin-left:-20px;margin-right:-20px;border-radius:0;border-left:none;border-right:none;">
                            <div class="fk-step-header">
                                <span class="fk-step-num">3</span>
                                <span class="fk-step-title">ORDER SUMMARY (${cartItems.size()} Items)</span>
                            </div>
                            <div class="fk-step-body">
                                <c:forEach var="item" items="${cartItems}">
                                    <div style="display:flex;gap:14px;padding:12px 0;border-bottom:1px solid var(--fk-card-border);align-items:center;">
                                        <img src="<c:out value='${item.product.imageUrl}'/>" alt="" style="width:50px;height:50px;object-fit:contain;">
                                        <div style="flex:1;">
                                            <div style="font-size:0.88rem;font-weight:600;"><c:out value="${item.product.name}"/></div>
                                            <div style="font-size:0.8rem;color:var(--fk-text-muted);">Qty: ${item.quantity} • ₹<fmt:formatNumber value="${item.subtotal}" pattern="#,##0"/></div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Step 4: Payment Options -->
                        <div class="fk-accordion-step" style="margin-left:-20px;margin-right:-20px;border-radius:0;border-left:none;border-right:none;border-bottom:none;">
                            <div class="fk-step-header">
                                <span class="fk-step-num">4</span>
                                <span class="fk-step-title">PAYMENT OPTIONS</span>
                            </div>
                            <div class="fk-step-body">
                                <div class="fk-pay-options">
                                    <label class="fk-pay-option">
                                        <input type="radio" name="paymentMethod" value="UPI / QR Code" checked>
                                        <i class="fa-solid fa-qrcode" style="color:var(--fk-blue);font-size:1.2rem;"></i>
                                        <div>
                                            <div style="font-weight:600;font-size:0.92rem;">UPI (Google Pay, PhonePe, Paytm, BHIM)</div>
                                            <div style="font-size:0.78rem;color:var(--fk-text-muted);">Pay securely by scanning QR code or UPI ID</div>
                                        </div>
                                    </label>

                                    <label class="fk-pay-option">
                                        <input type="radio" name="paymentMethod" value="Credit / Debit / ATM Card">
                                        <i class="fa-solid fa-credit-card" style="color:var(--fk-blue);font-size:1.2rem;"></i>
                                        <div>
                                            <div style="font-weight:600;font-size:0.92rem;">Credit / Debit / ATM Card</div>
                                            <div style="font-size:0.78rem;color:var(--fk-text-muted);">Visa, MasterCard, RuPay, Maestro</div>
                                        </div>
                                    </label>

                                    <label class="fk-pay-option">
                                        <input type="radio" name="paymentMethod" value="Net Banking">
                                        <i class="fa-solid fa-building-columns" style="color:var(--fk-blue);font-size:1.2rem;"></i>
                                        <div>
                                            <div style="font-weight:600;font-size:0.92rem;">Net Banking</div>
                                            <div style="font-size:0.78rem;color:var(--fk-text-muted);">HDFC, ICICI, SBI, Axis and 40+ banks</div>
                                        </div>
                                    </label>

                                    <label class="fk-pay-option">
                                        <input type="radio" name="paymentMethod" value="Cash on Delivery">
                                        <i class="fa-solid fa-hand-holding-dollar" style="color:var(--fk-green);font-size:1.2rem;"></i>
                                        <div>
                                            <div style="font-weight:600;font-size:0.92rem;">Cash on Delivery</div>
                                            <div style="font-size:0.78rem;color:var(--fk-text-muted);">Pay cash or UPI at the time of doorstep delivery</div>
                                        </div>
                                    </label>
                                </div>

                                <div style="margin-top:24px;">
                                    <button type="submit" class="fk-btn-buy-lg" style="width:100%;padding:14px;font-size:1.05rem;">
                                        <i class="fa-solid fa-lock"></i> CONFIRM &amp; PLACE ORDER
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Right: Sticky Price Details -->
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
                    <span>Total Payable</span>
                    <span style="color:var(--fk-text);">₹<fmt:formatNumber value="${totalPrice + 59}" pattern="#,##0"/></span>
                </div>
            </div>
            <div class="fk-savings-highlight">
                <i class="fa-solid fa-piggy-bank"></i> You will save ₹<fmt:formatNumber value="${totalDiscount}" pattern="#,##0"/> on this order!
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
