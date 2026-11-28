<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Products" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container">
    <div class="page-head">
        <h1>Our Products</h1>
        <p>Find the perfect item from our collection.</p>
    </div>

    <form class="toolbar" action="${ctx}/products" method="get">
        <div class="search-box glass">
            <input type="text" name="search" placeholder="Search products..." value="<c:out value='${search}'/>">
            <c:if test="${not empty selectedCategory}">
                <input type="hidden" name="category" value="<c:out value='${selectedCategory}'/>">
            </c:if>
            <button class="btn btn-primary btn-sm"><i class="fa-solid fa-magnifying-glass"></i> Search</button>
        </div>
    </form>

    <div class="chips">
        <a class="chip-link ${empty selectedCategory ? 'active' : ''}" href="${ctx}/products">All</a>
        <c:forEach var="cat" items="${categories}">
            <a class="chip-link ${selectedCategory == cat ? 'active' : ''}" href="${ctx}/products?category=<c:out value='${cat}'/>"><c:out value="${cat}"/></a>
        </c:forEach>
    </div>

    <c:choose>
        <c:when test="${empty products}">
            <div class="empty glass card-pad">
                <i class="fa-solid fa-magnifying-glass"></i>
                <h3>No products found</h3>
                <p>Try a different search or category.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="product-grid">
                <c:forEach var="p" items="${products}">
                    <div class="product-card glass">
                        <a href="${ctx}/products?id=${p.id}" class="pc-img">
                            <img src="<c:out value='${p.imageUrl}'/>" alt="<c:out value='${p.name}'/>">
                            <span class="tag"><c:out value="${p.category}"/></span>
                        </a>
                        <div class="pc-body">
                            <h3><c:out value="${p.name}"/></h3>
                            <p class="desc"><c:out value="${p.description}"/></p>
                            <div class="price">₹<fmt:formatNumber value="${p.price}" minFractionDigits="2"/></div>
                            <c:if test="${p.stock > 0 && p.stock <= 5}"><span class="stock-low">Only ${p.stock} left!</span></c:if>
                            <c:if test="${p.stock <= 0}"><span class="stock-out">Out of stock</span></c:if>
                            <form action="${ctx}/cart" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${p.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button class="btn btn-primary btn-block btn-sm" ${p.stock <= 0 ? 'disabled' : ''}>
                                    <i class="fa-solid fa-cart-plus"></i> Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="includes/footer.jsp" %>