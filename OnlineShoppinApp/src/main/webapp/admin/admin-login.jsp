<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | ShopVerse</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body>
<div class="bg-blobs"><span></span><span></span><span></span></div>
<div class="auth-wrap" style="min-height:100vh">
    <div class="auth-card glass fade-up">
        <div class="auth-logo"><i class="fa-solid fa-user-shield"></i></div>
        <h2>Admin Portal</h2>
        <p class="sub">Sign in to manage ShopVerse.</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error"><i class="fa-solid fa-circle-exclamation"></i> <c:out value="${error}"/></div>
        </c:if>

        <form action="${ctx}/admin" method="post">
            <input type="hidden" name="action" value="login">
            <div class="form-group">
                <label>Admin Email</label>
                <input type="email" name="email" class="input" placeholder="admin@shop.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="input" placeholder="Enter password" required>
            </div>
            <button class="btn btn-violet btn-block"><i class="fa-solid fa-lock"></i> Login as Admin</button>
        </form>
        <p class="alt"><a href="${ctx}/index.jsp"><i class="fa-solid fa-arrow-left"></i> Back to store</a></p>
    </div>
</div>
</body>
</html>