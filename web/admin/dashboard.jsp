<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - TechStore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="navbar-inner">
        <a href="${pageContext.request.contextPath}/home" class="navbar-brand">⚡ TechStore</a>
        <ul class="navbar-nav">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products">Sản phẩm</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders">Đơn hàng</a></li>
        </ul>
        <div class="navbar-right">
            <span class="badge badge-active" style="margin-right:0.5rem;">ADMIN</span>
            <span class="navbar-user">
                <strong>${sessionScope.user.fullName}</strong>
                (<a href="${pageContext.request.contextPath}/logout" style="color:var(--text-muted)">Đăng xuất</a>)
            </span>
        </div>
    </div>
</nav>

<div class="admin-layout">
    <!-- Sidebar -->
    <aside class="admin-sidebar">
        <div class="admin-sidebar-title">Quản trị hệ thống</div>
        <ul class="admin-nav">
            <li>
                <a href="${pageContext.request.contextPath}/admin/dashboard.jsp" class="active">
                    📊 Dashboard
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/products">
                    📦 Quản lý sản phẩm
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/orders">
                    🛍️ Quản lý đơn hàng
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/home">
                    🏠 Về trang chủ
                </a>
            </li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="admin-content">
        <div class="page-header">
            <h1>Trang quản trị</h1>
            <p>Chào mừng, <strong style="color:var(--primary-light)">${sessionScope.user.fullName}</strong>!</p>
        </div>

        <!-- Stats -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-label">Quản lý sản phẩm</div>
                <div class="stat-value" style="font-size:1rem; margin-top:0.5rem;">
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-primary btn-sm">
                        Xem ngay →
                    </a>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🛍️</div>
                <div class="stat-label">Quản lý đơn hàng</div>
                <div class="stat-value" style="font-size:1rem; margin-top:0.5rem;">
                    <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-primary btn-sm">
                        Xem ngay →
                    </a>
                </div>
            </div>
        </div>

        <div class="card">
            <p class="text-secondary">
                Sử dụng menu bên trái hoặc các nút ở trên để quản lý cửa hàng.
            </p>
        </div>
    </main>
</div>

<footer class="footer">
    <p>© 2025 TechStore Admin Panel</p>
</footer>

</body>
</html>
