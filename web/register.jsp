<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - TechStore</title>
    <meta name="description" content="Tạo tài khoản TechStore để bắt đầu mua sắm">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-card">
        <div class="auth-logo">
            <div class="auth-logo-text">⚡ TechStore</div>
            <div class="auth-logo-sub">Tạo tài khoản mới</div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="POST" id="registerForm">
            <div class="form-group">
                <label class="form-label" for="fullName">Họ và tên</label>
                <input type="text" id="fullName" name="fullName" class="form-control"
                       placeholder="Nguyễn Văn A" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="email@example.com" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Tối thiểu 6 ký tự" required>
            </div>
            <div class="form-group">
                <label class="form-label" for="phone">Số điện thoại</label>
                <input type="tel" id="phone" name="phone" class="form-control"
                       placeholder="0912 345 678">
            </div>
            <div class="form-group">
                <label class="form-label" for="address">Địa chỉ giao hàng</label>
                <input type="text" id="address" name="address" class="form-control"
                       placeholder="Số nhà, đường, phường, quận, tỉnh/TP">
            </div>
            <button type="submit" class="btn btn-primary mt-2"
                    style="width:100%; justify-content:center; padding:0.85rem;">
                Tạo tài khoản
            </button>
        </form>

        <div class="auth-link">
            Đã có tài khoản?
            <a href="${pageContext.request.contextPath}/login" style="color:var(--primary-light); font-weight:600;">Đăng nhập →</a>
        </div>
    </div>
</div>
</body>
</html>
