<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý sản phẩm - Admin</title>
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
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline btn-sm">Đăng xuất</a>
        </div>
    </div>
</nav>

<div class="admin-layout">
    <!-- Sidebar -->
    <aside class="admin-sidebar">
        <div class="admin-sidebar-title">Quản trị hệ thống</div>
        <ul class="admin-nav">
            <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">📊 Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/products" class="active">📦 Quản lý sản phẩm</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders">🛍️ Quản lý đơn hàng</a></li>
            <li><a href="${pageContext.request.contextPath}/home">🏠 Về trang chủ</a></li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="admin-content">
        <div class="page-header">
            <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:1rem;">
                <div>
                    <h1>Quản lý sản phẩm</h1>
                    <p>Toàn bộ danh sách sản phẩm trong cửa hàng</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/products?action=add"
                   class="btn btn-primary">+ Thêm sản phẩm mới</a>
            </div>
        </div>

        <div class="table-wrap">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Ảnh</th>
                        <th>Tên sản phẩm</th>
                        <th>Giá</th>
                        <th>Số lượng</th>
                        <th>Trạng thái</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td style="color:var(--text-muted); font-size:0.82rem;">#${p.productId}</td>
                            <td>
                                <c:if test="${not empty p.image}">
                                    <img class="table-img"
                                         src="${pageContext.request.contextPath}/images/products/${p.image}"
                                         alt="${p.productName}">
                                </c:if>
                                <c:if test="${empty p.image}">
                                    <div class="table-img" style="display:flex; align-items:center;
                                         justify-content:center; font-size:1.2rem; color:var(--text-muted);">🖼️</div>
                                </c:if>
                            </td>
                            <td style="font-weight:600; max-width:220px;">${p.productName}</td>
                            <td style="color:var(--accent); font-weight:700; white-space:nowrap;">
                                <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> ₫
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.quantity <= 5}">
                                        <span style="color:var(--danger); font-weight:600;">${p.quantity}</span>
                                    </c:when>
                                    <c:otherwise>${p.quantity}</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.status}">
                                        <span class="badge badge-active">Đang bán</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-inactive">Đã ẩn</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div style="display:flex; gap:0.5rem;">
                                    <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.productId}"
                                       class="btn btn-primary btn-sm">Sửa</a>
                                    <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.productId}"
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Xóa sản phẩm này?')">Xóa</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </main>
</div>

<footer class="footer">
    <p>© 2025 TechStore Admin Panel</p>
</footer>

</body>
</html>
