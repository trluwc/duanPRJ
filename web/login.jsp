<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - TechStore</title>
    <meta name="description" content="Đăng nhập vào TechStore để mua sắm công nghệ">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-card">
        <div class="auth-logo">
            <div class="auth-logo-text">⚡ TechStore</div>
            <div class="auth-logo-sub">Cửa hàng công nghệ hàng đầu</div>
        </div>

        <h2 style="font-size:1.4rem; font-weight:700; margin-bottom:0.25rem;">Chào mừng trở lại!</h2>
        <p class="text-secondary mb-3" style="font-size:0.875rem;">Đăng nhập để tiếp tục mua sắm</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="POST" id="loginForm">
            <div class="form-group">
                <label class="form-label" for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="email@example.com" required autocomplete="email">
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="••••••••" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-primary w-full mt-2" style="width:100%; justify-content:center; padding:0.85rem;">
                Đăng nhập
            </button>
        </form>

        <div class="auth-link">
            Chưa có tài khoản?
            <a href="${pageContext.request.contextPath}/register" style="color:var(--primary-light); font-weight:600;">Đăng ký ngay →</a>
        </div>
        <div class="auth-link mt-1">
            <a href="${pageContext.request.contextPath}/home" style="color:var(--text-muted); font-size:0.8rem;">← Về trang chủ</a>
        </div>
    </div>
</div>
</body>
</html>
