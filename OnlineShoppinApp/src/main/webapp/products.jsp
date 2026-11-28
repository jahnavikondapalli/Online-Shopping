<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Products" scope="request"/>

<%
    // Ensure products list is populated even if accessed directly as products.jsp
    if (request.getAttribute("products") == null) {
        com.shopping.dao.ProductDAO pDao = new com.shopping.dao.ProductDAO();
        String cat = request.getParameter("category");
        String kw = request.getParameter("q");
        request.setAttribute("products", pDao.search(kw, cat));
        request.setAttribute("selectedCategory", cat != null ? cat : "All");
    }
%>

<%@ include file="includes/header.jsp" %>
<%@ include file="includes/categories-nav.jsp" %>

<div class="container">
    <div class="fk-catalog-layout">
        <!-- Flipkart Filter Sidebar -->
        <aside class="fk-filter-sidebar">
            <div class="fk-filter-title">
                <span>Filters</span>
                <a href="${ctx}/products" style="font-size:0.8rem;color:var(--fk-blue);font-weight:600;">CLEAR ALL</a>
            </div>

            <!-- Categories -->
            <div class="fk-filter-section">
                <div class="fk-filter-heading">CATEGORIES</div>
                <div class="fk-filter-options">
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products'" 
                               ${empty param.category || param.category == 'All' ? 'checked' : ''}> All Categories
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=Mobiles'" 
                               ${param.category == 'Mobiles' ? 'checked' : ''}> Mobiles & Tablets
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=Electronics'" 
                               ${param.category == 'Electronics' ? 'checked' : ''}> Electronics & Laptops
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=TVs%20%26%20Appliances'" 
                               ${param.category == 'TVs & Appliances' ? 'checked' : ''}> TVs & Appliances
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=Fashion'" 
                               ${param.category == 'Fashion' ? 'checked' : ''}> Fashion & Lifestyle
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=Home%20%26%20Kitchen'" 
                               ${param.category == 'Home & Kitchen' ? 'checked' : ''}> Home & Kitchen
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="category" onclick="location.href='${ctx}/products?category=Beauty%20%26%20Personal'" 
                               ${param.category == 'Beauty & Personal' ? 'checked' : ''}> Beauty & Grooming
                    </label>
                </div>
            </div>

            <!-- Customer Ratings -->
            <div class="fk-filter-section">
                <div class="fk-filter-heading">CUSTOMER RATINGS</div>
                <div class="fk-filter-options">
                    <label class="fk-filter-label">
                        <input type="checkbox" checked disabled> 4★ & above
                    </label>
                    <label class="fk-filter-label">
                        <input type="checkbox" checked disabled> 3★ & above
                    </label>
                </div>
            </div>

            <!-- Flipkart Assured -->
            <div class="fk-filter-section">
                <div class="fk-filter-heading">FLIPKART ASSURED</div>
                <label class="fk-filter-label">
                    <input type="checkbox" checked>
                    <span class="fk-assured-badge"><i class="fa-solid fa-circle-check"></i> Plus Assured</span>
                </label>
            </div>

            <!-- Discount -->
            <div class="fk-filter-section" style="border-bottom:none;">
                <div class="fk-filter-heading">DISCOUNT</div>
                <div class="fk-filter-options">
                    <label class="fk-filter-label">
                        <input type="radio" name="disc" onclick="location.href='${ctx}/products?sort=discount'"> 50% or more
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="disc" onclick="location.href='${ctx}/products?sort=discount'"> 30% or more
                    </label>
                    <label class="fk-filter-label">
                        <input type="radio" name="disc" onclick="location.href='${ctx}/products?sort=discount'"> 10% or more
                    </label>
                </div>
            </div>
        </aside>

        <!-- Product Listing Content Area -->
        <div class="fk-catalog-content">
            <!-- Sorting Bar -->
            <div class="fk-sort-bar">
                <span class="fk-sort-label">Sort By:</span>
                <div class="fk-sort-links">
                    <a href="${ctx}/products?category=${param.category}&q=${param.q}" 
                       class="fk-sort-link ${empty param.sort ? 'active' : ''}">Relevance</a>
                    <a href="${ctx}/products?category=${param.category}&q=${param.q}&sort=price_asc" 
                       class="fk-sort-link ${param.sort == 'price_asc' ? 'active' : ''}">Price -- Low to High</a>
                    <a href="${ctx}/products?category=${param.category}&q=${param.q}&sort=price_desc" 
                       class="fk-sort-link ${param.sort == 'price_desc' ? 'active' : ''}">Price -- High to Low</a>
                    <a href="${ctx}/products?category=${param.category}&q=${param.q}&sort=rating" 
                       class="fk-sort-link ${param.sort == 'rating' ? 'active' : ''}">Customer Rating</a>
                    <a href="${ctx}/products?category=${param.category}&q=${param.q}&sort=discount" 
                       class="fk-sort-link ${param.sort == 'discount' ? 'active' : ''}">Discount</a>
                </div>
            </div>

            <!-- Product Grid -->
            <c:choose>
                <c:when test="${empty products}">
                    <div style="background:var(--fk-white);border-radius:var(--fk-radius-sm);padding:60px 20px;text-align:center;box-shadow:var(--fk-shadow-sm);">
                        <i class="fa-solid fa-box-open" style="font-size:3.5rem;color:var(--fk-text-muted);margin-bottom:16px;"></i>
                        <h3 style="font-size:1.3rem;margin-bottom:8px;">No Products Found</h3>
                        <p style="color:var(--fk-text-muted);margin-bottom:20px;">Try searching with different keywords or clearing active filters.</p>
                        <a href="${ctx}/products" class="fk-view-all-btn">View All Products</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="fk-products-grid" style="padding:0;background:none;gap:14px;">
                        <c:forEach var="p" items="${products}">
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
                                        <c:if test="${p.assured}">
                                            <span class="fk-assured-badge"><i class="fa-solid fa-circle-check"></i> Assured</span>
                                        </c:if>
                                    </div>
                                    <div class="fk-price-row">
                                        <span class="fk-price-curr">₹<fmt:formatNumber value="${p.price}" pattern="#,##0"/></span>
                                        <c:if test="${p.originalPrice > p.price}">
                                            <span class="fk-price-orig">₹<fmt:formatNumber value="${p.originalPrice}" pattern="#,##0"/></span>
                                            <span class="fk-price-discount">${p.discountPercent}% off</span>
                                        </c:if>
                                    </div>
                                    <div class="fk-delivery-tag">
                                        <span>Free delivery</span> • Top Value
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
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
