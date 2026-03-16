<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm sản phẩm - Admin</title>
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
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/admin/products">Sản phẩm</a>
                <span class="breadcrumb-sep"></span>
                <span style="color:var(--text-secondary)">Thêm mới</span>
            </div>
            <h1>Thêm sản phẩm mới</h1>
        </div>

        <div style="max-width:600px;">
            <div class="card">
                <form action="${pageContext.request.contextPath}/admin/products" method="POST" id="addProductForm">
                    <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label class="form-label" for="productName">Tên sản phẩm *</label>
                        <input type="text" id="productName" name="productName" class="form-control"
                               placeholder="VD: iPhone 15 Pro Max" required>
                    </div>

                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                        <div class="form-group">
                            <label class="form-label" for="price">Giá (₫) *</label>
                            <input type="number" id="price" name="price" class="form-control"
                                   step="1000" min="0" placeholder="0" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="quantity">Số lượng *</label>
                            <input type="number" id="quantity" name="quantity" class="form-control"
                                   min="0" value="0" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="description">Mô tả</label>
                        <textarea id="description" name="description" class="form-control" rows="4"
                                  placeholder="Mô tả chi tiết sản phẩm..."></textarea>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="image">Tên file ảnh</label>
                        <input type="text" id="image" name="image" class="form-control"
                               placeholder="VD: iphone15.jpg">
                        <p class="text-muted" style="font-size:0.78rem; margin-top:0.4rem;">
                            Upload ảnh vào thư mục <code style="background:var(--bg-card2); padding:0.1rem 0.4rem; border-radius:4px;">images/products/</code>
                        </p>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="categoryId">Danh mục *</label>
                        <select id="categoryId" name="categoryId" class="form-control" required>
                            <option value="">-- Chọn danh mục --</option>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.categoryId}">${cat.categoryName}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div style="display:flex; gap:1rem; margin-top:1.5rem;">
                        <button type="submit" class="btn btn-primary">✅ Thêm sản phẩm</button>
                        <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>

<footer class="footer">
    <p>© 2025 TechStore Admin Panel</p>
</footer>

</body>
</html>
