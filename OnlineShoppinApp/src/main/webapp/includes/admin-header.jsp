<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty pageTitle ? 'Seller Hub' : pageTitle}"/> | Flipkart Seller Central</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${ctx}/css/flipkart.css">
</head>
<body style="background:#f1f5f9;">

<header style="background:#1e293b;color:#ffffff;box-shadow:0 2px 8px rgba(0,0,0,0.2);">
    <div class="container" style="display:flex;align-items:center;justify-content:space-between;height:64px;">
        <div style="display:flex;align-items:center;gap:20px;">
            <a href="${ctx}/home" class="fk-brand" style="margin-right:12px;">
                <span class="fk-brand-logo" style="color:var(--fk-yellow);">Flipkart</span>
                <span class="fk-brand-sub" style="color:#94a3b8;">Seller <span>Central</span></span>
            </a>
            <nav style="display:flex;gap:18px;font-size:0.9rem;font-weight:600;">
                <a href="${ctx}/admin/dashboard" style="color:#ffffff;padding:6px 12px;border-radius:4px;background:#334155;">
                    <i class="fa-solid fa-chart-pie"></i> Dashboard
                </a>
                <a href="${ctx}/admin/products" style="color:#cbd5e1;padding:6px 12px;">
                    <i class="fa-solid fa-boxes-stacked"></i> Inventory
                </a>
                <a href="${ctx}/admin/add-product" style="color:#cbd5e1;padding:6px 12px;">
                    <i class="fa-solid fa-plus-circle"></i> Add Product
                </a>
                <a href="${ctx}/admin/orders" style="color:#cbd5e1;padding:6px 12px;">
                    <i class="fa-solid fa-cart-flatbed"></i> Orders
                </a>
            </nav>
        </div>

        <div style="display:flex;align-items:center;gap:16px;">
            <a href="${ctx}/home" style="color:var(--fk-yellow);font-size:0.85rem;font-weight:700;">
                <i class="fa-solid fa-store"></i> View Storefront
            </a>
            <a href="${ctx}/logout" class="fk-login-btn" style="padding:6px 16px;font-size:0.82rem;background:#ef4444;color:#ffffff;border:none;">
                <i class="fa-solid fa-power-off"></i> Logout
            </a>
        </div>
    </div>
</header>

<main style="padding:24px 0;">
<div class="container">
    <c:if test="${not empty param.msg}">
        <div class="fk-alert fk-alert-success"><i class="fa-solid fa-circle-check"></i> <c:out value="${param.msg}"/></div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="fk-alert fk-alert-error"><i class="fa-solid fa-triangle-exclamation"></i> <c:out value="${param.error}"/></div>
    </c:if>
</div>
