<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Sign Up" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container fk-auth-wrap">
    <div class="fk-auth-card">
        <!-- Left Blue Panel -->
        <div class="fk-auth-left">
            <div>
                <h2 class="fk-auth-title">Looks like you're new here!</h2>
                <p class="fk-auth-desc">Sign up with your details to get started on India's largest shopping hub.</p>
            </div>
            <div class="fk-auth-art">
                <i class="fa-solid fa-gift"></i>
            </div>
        </div>

        <!-- Right Form Panel -->
        <div class="fk-auth-right">
            <form action="${ctx}/register" method="post">
                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Full Name *</label>
                    <input type="text" name="name" class="fk-form-input" placeholder="e.g. Priya Sharma" required>
                </div>

                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Email Address *</label>
                    <input type="email" name="email" class="fk-form-input" placeholder="e.g. priya@gmail.com" required>
                </div>

                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Password *</label>
                    <input type="password" name="password" class="fk-form-input" placeholder="Choose a secure password" required minlength="4">
                </div>

                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Mobile Number</label>
                    <input type="tel" name="phone" class="fk-form-input" placeholder="e.g. 9876543210">
                </div>

                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Delivery Address</label>
                    <input type="text" name="address" class="fk-form-input" placeholder="Flat, Street, Area">
                </div>

                <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:16px;">
                    <div>
                        <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">City</label>
                        <input type="text" name="city" class="fk-form-input" placeholder="Bangalore" value="Bangalore">
                    </div>
                    <div>
                        <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:4px;">Pincode</label>
                        <input type="text" name="pincode" class="fk-form-input" placeholder="560001" value="560103">
                    </div>
                </div>

                <button type="submit" class="fk-form-btn-orange">
                    CONTINUE
                </button>

                <div style="text-align:center;margin-top:20px;">
                    <a href="${ctx}/login" class="fk-login-btn" style="display:inline-block;width:100%;text-align:center;">
                        Existing User? Log in
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
