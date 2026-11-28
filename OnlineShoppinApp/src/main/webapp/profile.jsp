<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="My Profile" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container" style="max-width:960px;margin-top:24px;">
    <div style="display:grid;grid-template-columns:260px 1fr;gap:20px;">
        <!-- Left Sidebar -->
        <div style="background:var(--fk-white);border-radius:var(--fk-radius-sm);box-shadow:var(--fk-shadow-sm);border:1px solid var(--fk-card-border);padding:20px;height:fit-content;">
            <div style="display:flex;align-items:center;gap:14px;padding-bottom:16px;border-bottom:1px solid var(--fk-card-border);margin-bottom:16px;">
                <div style="width:48px;height:48px;border-radius:50%;background:#e0ecfd;color:var(--fk-blue);display:flex;align-items:center;justify-content:center;font-size:1.4rem;">
                    <i class="fa-solid fa-user"></i>
                </div>
                <div>
                    <div style="font-size:0.75rem;color:var(--fk-text-muted);">Hello,</div>
                    <strong style="font-size:1.05rem;"><c:out value="${empty sessionScope.user.name ? 'Rahul Sharma' : sessionScope.user.name}"/></strong>
                </div>
            </div>

            <div style="display:flex;flex-direction:column;gap:8px;font-size:0.9rem;">
                <a href="${ctx}/profile" style="color:var(--fk-blue);font-weight:700;padding:8px;border-radius:4px;background:#f0f6ff;">
                    <i class="fa-solid fa-id-card" style="margin-right:8px;"></i> Profile Information
                </a>
                <a href="${ctx}/orders" style="color:var(--fk-text);padding:8px;">
                    <i class="fa-solid fa-box" style="margin-right:8px;"></i> My Orders
                </a>
                <a href="${ctx}/cart" style="color:var(--fk-text);padding:8px;">
                    <i class="fa-solid fa-cart-shopping" style="margin-right:8px;"></i> My Cart
                </a>
                <a href="${ctx}/logout" style="color:#ef4444;padding:8px;">
                    <i class="fa-solid fa-power-off" style="margin-right:8px;"></i> Logout
                </a>
            </div>
        </div>

        <!-- Right Content: Edit Profile -->
        <div style="background:var(--fk-white);border-radius:var(--fk-radius-sm);box-shadow:var(--fk-shadow-sm);border:1px solid var(--fk-card-border);padding:28px;">
            <h2 style="font-size:1.25rem;font-weight:700;margin-bottom:20px;">Personal Information</h2>

            <form action="${ctx}/profile" method="post">
                <div style="display:grid;grid-template-columns:1fr 1fr;gap:18px;margin-bottom:18px;">
                    <div>
                        <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Full Name</label>
                        <input type="text" name="name" class="fk-form-input" value="<c:out value='${sessionScope.user.name}'/>" required>
                    </div>
                    <div>
                        <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Email Address</label>
                        <input type="email" class="fk-form-input" value="<c:out value='${sessionScope.user.email}'/>" disabled style="background:#f1f5f9;cursor:not-allowed;">
                    </div>
                </div>

                <div style="margin-bottom:18px;">
                    <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Mobile Number</label>
                    <input type="tel" name="phone" class="fk-form-input" value="<c:out value='${sessionScope.user.phone}'/>">
                </div>

                <div style="margin-bottom:18px;">
                    <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Delivery Street Address</label>
                    <input type="text" name="address" class="fk-form-input" value="<c:out value='${sessionScope.user.address}'/>">
                </div>

                <div style="display:grid;grid-template-columns:1fr 1fr;gap:18px;margin-bottom:24px;">
                    <div>
                        <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">City</label>
                        <input type="text" name="city" class="fk-form-input" value="<c:out value='${sessionScope.user.city}'/>">
                    </div>
                    <div>
                        <label style="font-size:0.82rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Pincode</label>
                        <input type="text" name="pincode" class="fk-form-input" value="<c:out value='${sessionScope.user.pincode}'/>">
                    </div>
                </div>

                <button type="submit" class="fk-btn-cart-lg" style="width:auto;padding:12px 36px;">
                    Save Changes
                </button>
            </form>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
