<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${product.name}" scope="request"/>

<%
    // Ensure product is loaded if accessed directly with id parameter
    if (request.getAttribute("product") == null) {
        int id = com.shopping.util.WebUtil.parseInt(request.getParameter("id"), 1);
        com.shopping.dao.ProductDAO pDao = new com.shopping.dao.ProductDAO();
        com.shopping.model.Product p = pDao.getById(id);
        request.setAttribute("product", p);
        if (p != null) {
            request.setAttribute("related", pDao.getRelated(p.getCategory(), p.getId(), 4));
        }
    }
%>

<%@ include file="includes/header.jsp" %>
<%@ include file="includes/categories-nav.jsp" %>

<div class="container">
    <div class="fk-details-layout">
        <!-- Left: Image Gallery & Buy Buttons -->
        <div class="fk-gallery-col">
            <div class="fk-main-img-box">
                <img src="<c:out value='${product.imageUrl}'/>" alt="<c:out value='${product.name}'/>" class="fk-main-img" id="mainProdImg">
            </div>

            <!-- Big Action Buttons -->
            <div class="fk-action-btns-row">
                <form action="${ctx}/cart" method="post" style="flex:1;">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="productId" value="${product.id}">
                    <input type="hidden" name="quantity" value="1">
                    <button type="submit" class="fk-btn-cart-lg" style="width:100%;">
                        <i class="fa-solid fa-cart-shopping"></i> ADD TO CART
                    </button>
                </form>

                <form action="${ctx}/cart" method="post" style="flex:1;">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="productId" value="${product.id}">
                    <input type="hidden" name="quantity" value="1">
                    <input type="hidden" name="buyNow" value="true">
                    <button type="submit" class="fk-btn-buy-lg" style="width:100%;">
                        <i class="fa-solid fa-bolt"></i> BUY NOW
                    </button>
                </form>
            </div>
        </div>

        <!-- Right: Product Information & Specifications -->
        <div class="fk-info-col">
            <!-- Breadcrumbs -->
            <div class="fk-breadcrumb">
                <a href="${ctx}/home">Home</a> &gt; 
                <a href="${ctx}/products?category=${product.category}"><c:out value="${product.category}"/></a> &gt; 
                <span><c:out value="${product.brand}"/></span>
            </div>

            <!-- Title -->
            <h1 class="fk-detail-title"><c:out value="${product.name}"/></h1>

            <!-- Ratings & Flipkart Assured -->
            <div class="fk-rating-row" style="margin-bottom:12px;">
                <span class="fk-rating-badge" style="font-size:0.85rem;padding:3px 8px;">
                    <c:out value="${product.rating}"/> <i class="fa-solid fa-star"></i>
                </span>
                <span class="fk-reviews-count" style="font-weight:600;color:var(--fk-text-light);">
                    <fmt:formatNumber value="${product.reviewCount}"/> Ratings & Reviews
                </span>
                <c:if test="${product.assured}">
                    <span class="fk-assured-badge" style="font-size:0.85rem;margin-left:10px;">
                        <i class="fa-solid fa-circle-check"></i> Assured
                    </span>
                </c:if>
            </div>

            <!-- Price Breakdown -->
            <div class="fk-detail-price-box">
                <div style="font-size:0.85rem;color:var(--fk-green);font-weight:700;margin-bottom:4px;">Special Price</div>
                <div style="display:flex;align-items:baseline;gap:14px;">
                    <span class="fk-detail-price">₹<fmt:formatNumber value="${product.price}" pattern="#,##0"/></span>
                    <c:if test="${product.originalPrice > product.price}">
                        <span style="font-size:1.1rem;color:var(--fk-text-muted);text-decoration:line-through;">
                            ₹<fmt:formatNumber value="${product.originalPrice}" pattern="#,##0"/>
                        </span>
                        <span style="font-size:1.1rem;color:var(--fk-green);font-weight:700;">
                            ${product.discountPercent}% off
                        </span>
                    </c:if>
                </div>
            </div>

            <!-- Available Bank Offers -->
            <div class="fk-offers-box">
                <div class="fk-offers-title"><i class="fa-solid fa-tags" style="color:var(--fk-green)"></i> Available Offers</div>
                <div class="fk-offer-item">
                    <i class="fa-solid fa-tag"></i>
                    <div><strong>Bank Offer:</strong> 5% Unlimited Cashback on Flipkart Axis Bank Credit Card</div>
                </div>
                <div class="fk-offer-item">
                    <i class="fa-solid fa-tag"></i>
                    <div><strong>Bank Offer:</strong> ₹1,000 Instant Discount on HDFC Bank Credit Card Transactions</div>
                </div>
                <div class="fk-offer-item">
                    <i class="fa-solid fa-tag"></i>
                    <div><strong>Special Price:</strong> Get extra 10% off (price inclusive of cashback/coupon)</div>
                </div>
                <div class="fk-offer-item">
                    <i class="fa-solid fa-tag"></i>
                    <div><strong>Partner Offer:</strong> Sign-up for Flipkart Pay Later & get free ₹500 Times Prime benefits</div>
                </div>
            </div>

            <!-- Delivery & Pincode Checker -->
            <div class="fk-delivery-check">
                <span style="font-size:0.9rem;font-weight:600;color:var(--fk-text-muted);">Delivery</span>
                <input type="text" class="fk-pincode-input" id="pincodeInput" placeholder="Enter Delivery Pincode" maxlength="6" value="560103">
                <button type="button" class="fk-pincode-btn" id="pincodeBtn">Check</button>
                <div id="pincodeResult" style="font-size:0.85rem;margin-left:10px;">
                    <span style="color:var(--fk-green);font-weight:600;"><i class="fa-solid fa-truck-fast"></i> Delivery by Tomorrow | FREE</span>
                </div>
            </div>

            <!-- Highlights -->
            <div style="margin:16px 0;">
                <h3 style="font-size:0.95rem;font-weight:700;margin-bottom:8px;color:var(--fk-text-muted);">Highlights</h3>
                <ul style="padding-left:18px;list-style:disc;font-size:0.9rem;line-height:1.7;color:var(--fk-text);">
                    <li>Genuine Brand Warranty with 1 Year Replacement</li>
                    <li>7 Days Replacement Policy & Free Doorstep Returns</li>
                    <li>Fast and Secure Shipping with Flipkart Assured</li>
                    <li>Stock Status: <strong style="color:var(--fk-green);">In Stock (${product.stock} units available)</strong></li>
                </ul>
            </div>

            <!-- Description -->
            <div style="margin:16px 0;">
                <h3 style="font-size:0.95rem;font-weight:700;margin-bottom:8px;color:var(--fk-text-muted);">Description</h3>
                <p style="font-size:0.92rem;line-height:1.6;color:var(--fk-text-light);">
                    <c:out value="${product.description}"/>
                </p>
            </div>

            <!-- Specifications Table -->
            <div style="margin:20px 0;">
                <h3 style="font-size:1.05rem;font-weight:700;margin-bottom:12px;border-bottom:1px solid var(--fk-card-border);padding-bottom:8px;">Specifications</h3>
                <table class="fk-specs-table">
                    <tr>
                        <td>Brand</td>
                        <td><strong><c:out value="${product.brand}"/></strong></td>
                    </tr>
                    <tr>
                        <td>Model Name</td>
                        <td><c:out value="${product.name}"/></td>
                    </tr>
                    <tr>
                        <td>Category</td>
                        <td><c:out value="${product.category}"/></td>
                    </tr>
                    <tr>
                        <td>In The Box</td>
                        <td>Handset, USB Type-C Cable, Quick Start Guide, Warranty Documentation</td>
                    </tr>
                    <tr>
                        <td>Warranty Summary</td>
                        <td>1 Year Manufacturer Warranty for Device and 6 Months for In-Box Accessories</td>
                    </tr>
                </table>
            </div>
        </div>
    </div>

    <!-- Related Products -->
    <c:if test="${not empty related}">
        <section class="fk-deal-section" style="margin-top:24px;">
            <div class="fk-deal-header">
                <h2 class="fk-deal-title">Similar Products in <c:out value="${product.category}"/></h2>
                <a href="${ctx}/products?category=${product.category}" class="fk-view-all-btn">VIEW ALL</a>
            </div>
            <div class="fk-products-grid">
                <c:forEach var="rp" items="${related}">
                    <div class="fk-card">
                        <a href="${ctx}/products?id=${rp.id}" class="fk-card-img-wrap">
                            <img src="<c:out value='${rp.imageUrl}'/>" alt="<c:out value='${rp.name}'/>" class="fk-card-img" loading="lazy">
                        </a>
                        <div class="fk-card-content">
                            <a href="${ctx}/products?id=${rp.id}" class="fk-card-title"><c:out value="${rp.name}"/></a>
                            <div class="fk-price-row">
                                <span class="fk-price-curr">₹<fmt:formatNumber value="${rp.price}" pattern="#,##0"/></span>
                                <c:if test="${rp.originalPrice > rp.price}">
                                    <span class="fk-price-discount">${rp.discountPercent}% off</span>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>
    </c:if>
</div>

<%@ include file="includes/footer.jsp" %>
