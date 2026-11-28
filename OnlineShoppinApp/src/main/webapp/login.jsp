<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Login" scope="request"/>
<%@ include file="includes/header.jsp" %>

<div class="container fk-auth-wrap">
    <div class="fk-auth-card">
        <!-- Left Blue Panel -->
        <div class="fk-auth-left">
            <div>
                <h2 class="fk-auth-title">Login</h2>
                <p class="fk-auth-desc">Get access to your Orders, Wishlist and Recommendations.</p>
            </div>
            <div class="fk-auth-art">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>
        </div>

        <!-- Right Form Panel -->
        <div class="fk-auth-right">
            <form action="${ctx}/login" method="post">
                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Enter Email / Mobile Number</label>
                    <input type="text" name="email" id="loginEmail" class="fk-form-input" placeholder="e.g. rahul@gmail.com" required>
                </div>

                <div class="fk-form-group">
                    <label style="font-size:0.8rem;color:var(--fk-text-muted);display:block;margin-bottom:6px;">Enter Password</label>
                    <input type="password" name="password" id="loginPassword" class="fk-form-input" placeholder="Enter your password" required>
                </div>

                <p style="font-size:0.75rem;color:var(--fk-text-muted);margin-bottom:18px;line-height:1.4;">
                    By continuing, you agree to Flipkart's <a href="#" style="color:var(--fk-blue);">Terms of Use</a> and <a href="#" style="color:var(--fk-blue);">Privacy Policy</a>.
                </p>

                <button type="submit" class="fk-form-btn-orange">
                    Login
                </button>

                <!-- Quick Demo Login Helpers for evaluation -->
                <div style="margin-top:20px;padding:12px;background:#f8fafc;border:1px dashed #cbd5e1;border-radius:4px;font-size:0.8rem;">
                    <span style="font-weight:700;display:block;margin-bottom:6px;color:#475569;">Quick Credentials (FSD-2 Demo):</span>
                    <button type="button" onclick="fillCreds('rahul@gmail.com', 'user123')" style="background:#e2e8f0;border:none;padding:4px 8px;border-radius:4px;font-size:0.75rem;cursor:pointer;margin-right:6px;">
                        User: rahul@gmail.com
                    </button>
                    <button type="button" onclick="fillCreds('admin@flipkart.com', 'admin123')" style="background:#e0ecfd;color:var(--fk-blue);border:none;padding:4px 8px;border-radius:4px;font-size:0.75rem;cursor:pointer;">
                        Admin: admin@flipkart.com
                    </button>
                </div>

                <div style="text-align:center;margin-top:24px;">
                    <a href="${ctx}/register" style="color:var(--fk-blue);font-weight:700;font-size:0.9rem;">
                        New to Flipkart? Create an account
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function fillCreds(email, pass) {
    document.getElementById('loginEmail').value = email;
    document.getElementById('loginPassword').value = pass;
}
</script>

<%@ include file="includes/footer.jsp" %>
