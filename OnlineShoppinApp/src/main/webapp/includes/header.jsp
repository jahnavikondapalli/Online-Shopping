<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty pageTitle ? 'Online Shopping Site for Mobiles, Electronics, Furniture, Grocery' : pageTitle}"/> | Flipkart</title>
    <!-- Google Fonts Roboto -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,300;0,400;0,500;0,700;0,900;1,400;1,700&display=swap" rel="stylesheet">
    <!-- Font Awesome 6.5 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <!-- Flipkart Master Stylesheet -->
    <link rel="stylesheet" href="${ctx}/css/flipkart.css">
</head>
<body>

<!-- Flipkart Blue Navigation Header -->
<header class="fk-header">
    <div class="container fk-header-inner">
        <!-- Flipkart Brand Logo -->
        <a href="${ctx}/home" class="fk-brand" title="Flipkart Online Shopping">
            <span class="fk-brand-logo">Flipkart</span>
            <span class="fk-brand-sub">Explore <span>Plus</span> <i class="fa-solid fa-star"></i></span>
        </a>

        <!-- Search Bar -->
        <div class="fk-search-box">
            <form action="${ctx}/products" method="get" class="fk-search-form">
                <input type="text" name="q" class="fk-search-input" 
                       placeholder="Search for products, brands and more" 
                       value="<c:out value='${param.q}'/>" autocomplete="off">
                <button type="submit" class="fk-search-btn" title="Search">
                    <i class="fa-solid fa-magnifying-glass"></i>
                </button>
            </form>
        </div>

        <!-- Navigation Actions -->
        <div class="fk-nav-actions">
            <!-- Auth Login or User Menu -->
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <div class="fk-user-dropdown">
                        <button class="fk-user-btn" type="button">
                            <i class="fa-regular fa-circle-user"></i>
                            <c:out value="${sessionScope.user.name}"/>
                            <i class="fa-solid fa-angle-down" style="font-size: 0.75rem;"></i>
                        </button>
                        <div class="fk-dropdown-menu">
                            <a href="${ctx}/profile"><i class="fa-solid fa-id-card"></i> My Profile</a>
                            <a href="${ctx}/orders"><i class="fa-solid fa-box"></i> Orders</a>
                            <c:if test="${sessionScope.user.admin}">
                                <a href="${ctx}/admin/dashboard"><i class="fa-solid fa-chart-line"></i> Seller Hub</a>
                            </c:if>
                            <a href="${ctx}/logout"><i class="fa-solid fa-power-off"></i> Logout</a>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <a href="${ctx}/login" class="fk-login-btn">
                        <i class="fa-regular fa-user"></i> Login
                    </a>
                </c:otherwise>
            </c:choose>

            <!-- Become a Seller Link -->
            <a href="${ctx}/admin/dashboard" class="fk-nav-link" title="Flipkart Seller Hub">
                <i class="fa-solid fa-store"></i> Become a Seller
            </a>

            <!-- Cart Link -->
            <a href="${ctx}/cart" class="fk-cart-link" title="Shopping Cart">
                <i class="fa-solid fa-cart-shopping"></i>
                <span>Cart</span>
                <span class="fk-cart-badge" id="navCartCount">
                    <c:out value="${empty sessionScope.cartCount ? 0 : sessionScope.cartCount}"/>
                </span>
            </a>

            <!-- Theme Toggle (Moon / Sun) -->
            <button class="fk-theme-toggle" id="themeToggle" type="button" title="Switch Theme">
                <i class="fa-solid fa-moon"></i>
            </button>
        </div>
    </div>
</header>

<main>
<div class="container">
    <!-- Flash Messages -->
    <c:if test="${not empty param.msg}">
        <div class="fk-alert fk-alert-success">
            <i class="fa-solid fa-circle-check"></i> <c:out value="${param.msg}"/>
        </div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="fk-alert fk-alert-error">
            <i class="fa-solid fa-triangle-exclamation"></i> <c:out value="${param.error}"/>
        </div>
    </c:if>
</div>
