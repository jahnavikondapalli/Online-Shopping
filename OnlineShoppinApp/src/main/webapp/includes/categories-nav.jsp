<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Flipkart Categories Navigation Bar -->
<nav class="fk-cat-nav">
    <div class="container fk-cat-inner">
        <a href="${ctx}/products" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-percent"></i></div>
            <span class="fk-cat-title">Top Offers</span>
        </a>
        <a href="${ctx}/products?category=Mobiles" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-mobile-screen-button"></i></div>
            <span class="fk-cat-title">Mobiles</span>
        </a>
        <a href="${ctx}/products?category=Electronics" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-laptop"></i></div>
            <span class="fk-cat-title">Electronics</span>
        </a>
        <a href="${ctx}/products?category=TVs%20%26%20Appliances" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-tv"></i></div>
            <span class="fk-cat-title">TVs & Appliances</span>
        </a>
        <a href="${ctx}/products?category=Fashion" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-shirt"></i></div>
            <span class="fk-cat-title">Fashion</span>
        </a>
        <a href="${ctx}/products?category=Beauty%20%26%20Personal" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-wand-magic-sparkles"></i></div>
            <span class="fk-cat-title">Beauty & Personal</span>
        </a>
        <a href="${ctx}/products?category=Home%20%26%20Kitchen" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-couch"></i></div>
            <span class="fk-cat-title">Home & Kitchen</span>
        </a>
        <a href="${ctx}/products" class="fk-cat-item">
            <div class="fk-cat-icon"><i class="fa-solid fa-basket-shopping"></i></div>
            <span class="fk-cat-title">Grocery</span>
        </a>
    </div>
</nav>
