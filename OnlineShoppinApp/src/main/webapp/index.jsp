<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Online Shopping Site for Mobiles, Electronics, Furniture, Grocery" scope="request"/>

<%
    // Ensure products are always loaded even on direct index.jsp request
    if (request.getAttribute("featured") == null) {
        com.shopping.dao.ProductDAO pDao = new com.shopping.dao.ProductDAO();
        request.setAttribute("featured", pDao.getLatest(8));
        request.setAttribute("deals", pDao.getAll());
    }
%>

<%@ include file="includes/header.jsp" %>
<%@ include file="includes/categories-nav.jsp" %>

<div class="container">
    <!-- Flipkart Hero Banner Carousel -->
    <div class="fk-carousel-wrap">
        <div class="fk-slides">
            <!-- Slide 1 -->
            <div class="fk-slide active" style="background: linear-gradient(90deg, #1e3a8a 0%, #2563eb 60%, #60a5fa 100%);">
                <div class="fk-slide-content">
                    <span class="fk-slide-badge"><i class="fa-solid fa-bolt"></i> BIG BILLION DAYS</span>
                    <h1 class="fk-slide-title">Mega Savings On Top Smartphones</h1>
                    <p class="fk-slide-sub">iPhone 15, Galaxy S24, OnePlus 12R starting at ₹42,999 with No Cost EMI</p>
                    <a href="${ctx}/products?category=Mobiles" class="fk-slide-btn">Shop Smartphones <i class="fa-solid fa-arrow-right"></i></a>
                </div>
                <div style="font-size: 7rem; opacity: 0.25; z-index: 1;">
                    <i class="fa-solid fa-mobile-screen"></i>
                </div>
            </div>

            <!-- Slide 2 -->
            <div class="fk-slide" style="background: linear-gradient(90deg, #065f46 0%, #059669 60%, #34d399 100%);">
                <div class="fk-slide-content">
                    <span class="fk-slide-badge" style="background:#fef08a;color:#1e293b;"><i class="fa-solid fa-tag"></i> ELECTRONICS BONANZA</span>
                    <h1 class="fk-slide-title">Laptops, Headphones & Wearables</h1>
                    <p class="fk-slide-sub">MacBook M2, Sony WH-1000XM5, boAt Airdopes with up to 70% Off</p>
                    <a href="${ctx}/products?category=Electronics" class="fk-slide-btn">Explore Electronics <i class="fa-solid fa-arrow-right"></i></a>
                </div>
                <div style="font-size: 7rem; opacity: 0.25; z-index: 1;">
                    <i class="fa-solid fa-headphones"></i>
                </div>
            </div>

            <!-- Slide 3 -->
            <div class="fk-slide" style="background: linear-gradient(90deg, #831843 0%, #db2777 60%, #f472b6 100%);">
                <div class="fk-slide-content">
                    <span class="fk-slide-badge" style="background:#fde047;color:#1e293b;"><i class="fa-solid fa-shirt"></i> FASHION FESTIVAL</span>
                    <h1 class="fk-slide-title">Top Trends, Unmatched Prices</h1>
                    <p class="fk-slide-sub">Levi's, Puma, Allen Solly and Fastrack Watches starting from ₹999</p>
                    <a href="${ctx}/products?category=Fashion" class="fk-slide-btn">Shop Fashion <i class="fa-solid fa-arrow-right"></i></a>
                </div>
                <div style="font-size: 7rem; opacity: 0.25; z-index: 1;">
                    <i class="fa-solid fa-bag-shopping"></i>
                </div>
            </div>
        </div>

        <!-- Carousel Controls -->
        <button class="fk-carousel-nav prev" type="button" aria-label="Previous Slide"><i class="fa-solid fa-angle-left"></i></button>
        <button class="fk-carousel-nav next" type="button" aria-label="Next Slide"><i class="fa-solid fa-angle-right"></i></button>

        <!-- Dots -->
        <div class="fk-carousel-dots">
            <span class="fk-dot active"></span>
            <span class="fk-dot"></span>
            <span class="fk-dot"></span>
        </div>
    </div>

    <!-- Deals of the Day Rail Section -->
    <section class="fk-deal-section">
        <div class="fk-deal-header">
            <div class="fk-deal-title-wrap">
                <h2 class="fk-deal-title">Deals of the Day</h2>
                <div class="fk-timer">
                    <i class="fa-solid fa-clock"></i>
                    <span class="fk-timer-val" id="dealTimer">14h : 35m : 20s Left</span>
                </div>
            </div>
            <a href="${ctx}/products" class="fk-view-all-btn">VIEW ALL</a>
        </div>

        <div class="fk-products-grid">
            <c:forEach var="p" items="${featured}">
                <div class="fk-card">
                    <!-- Wishlist Button -->
                    <button class="fk-wishlist-btn" type="button" title="Add to Wishlist">
                        <i class="fa-regular fa-heart"></i>
                    </button>

                    <!-- Product Image -->
                    <a href="${ctx}/products?id=${p.id}" class="fk-card-img-wrap">
                        <img src="<c:out value='${p.imageUrl}'/>" alt="<c:out value='${p.name}'/>" class="fk-card-img" loading="lazy">
                    </a>

                    <!-- Product Content -->
                    <div class="fk-card-content">
                        <a href="${ctx}/products?id=${p.id}" class="fk-card-title" title="<c:out value='${p.name}'/>">
                            <c:out value="${p.name}"/>
                        </a>

                        <!-- Rating & Assured -->
                        <div class="fk-rating-row">
                            <span class="fk-rating-badge">
                                <c:out value="${p.rating}"/> <i class="fa-solid fa-star"></i>
                            </span>
                            <span class="fk-reviews-count">(<fmt:formatNumber value="${p.reviewCount}"/>)</span>
                            <c:if test="${p.assured}">
                                <span class="fk-assured-badge" title="Flipkart Assured Quality">
                                    <i class="fa-solid fa-circle-check"></i> Assured
                                </span>
                            </c:if>
                        </div>

                        <!-- Price Row -->
                        <div class="fk-price-row">
                            <span class="fk-price-curr">₹<fmt:formatNumber value="${p.price}" pattern="#,##0"/></span>
                            <c:if test="${p.originalPrice > p.price}">
                                <span class="fk-price-orig">₹<fmt:formatNumber value="${p.originalPrice}" pattern="#,##0"/></span>
                                <span class="fk-price-discount">${p.discountPercent}% off</span>
                            </c:if>
                        </div>

                        <div class="fk-delivery-tag">
                            <span>Free delivery</span> • Lowest price in 30 days
                        </div>

                        <!-- Action Button -->
                        <div class="fk-card-actions">
                            <form action="${ctx}/cart" method="post" style="width:100%;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${p.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="fk-btn-add" style="width:100%;">
                                    <i class="fa-solid fa-cart-shopping"></i> Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>

    <!-- Additional Showcase Section: Trending in Mobiles & Electronics -->
    <section class="fk-deal-section" style="margin-top:20px;">
        <div class="fk-deal-header">
            <div class="fk-deal-title-wrap">
                <h2 class="fk-deal-title">Top Selections in Mobiles & Gadgets</h2>
            </div>
            <a href="${ctx}/products?category=Mobiles" class="fk-view-all-btn">VIEW ALL</a>
        </div>

        <div class="fk-products-grid">
            <c:forEach var="p" items="${deals}" begin="0" end="3">
                <div class="fk-card">
                    <button class="fk-wishlist-btn" type="button" title="Add to Wishlist">
                        <i class="fa-regular fa-heart"></i>
                    </button>
                    <a href="${ctx}/products?id=${p.id}" class="fk-card-img-wrap">
                        <img src="<c:out value='${p.imageUrl}'/>" alt="<c:out value='${p.name}'/>" class="fk-card-img" loading="lazy">
                    </a>
                    <div class="fk-card-content">
                        <a href="${ctx}/products?id=${p.id}" class="fk-card-title" title="<c:out value='${p.name}'/>">
                            <c:out value="${p.name}"/>
                        </a>
                        <div class="fk-rating-row">
                            <span class="fk-rating-badge">
                                <c:out value="${p.rating}"/> <i class="fa-solid fa-star"></i>
                            </span>
                            <span class="fk-reviews-count">(<fmt:formatNumber value="${p.reviewCount}"/>)</span>
                            <span class="fk-assured-badge"><i class="fa-solid fa-circle-check"></i> Assured</span>
                        </div>
                        <div class="fk-price-row">
                            <span class="fk-price-curr">₹<fmt:formatNumber value="${p.price}" pattern="#,##0"/></span>
                            <c:if test="${p.originalPrice > p.price}">
                                <span class="fk-price-orig">₹<fmt:formatNumber value="${p.originalPrice}" pattern="#,##0"/></span>
                                <span class="fk-price-discount">${p.discountPercent}% off</span>
                            </c:if>
                        </div>
                        <div class="fk-delivery-tag">
                            <span>Free delivery</span> • Top Brand
                        </div>
                        <div class="fk-card-actions">
                            <form action="${ctx}/cart" method="post" style="width:100%;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${p.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="fk-btn-add" style="width:100%;">
                                    <i class="fa-solid fa-cart-shopping"></i> Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>
</div>

<%@ include file="includes/footer.jsp" %>
