<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản phẩm - TechStore</title>
    <meta name="description" content="Danh sách sản phẩm công nghệ TechStore">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="navbar-inner">
        <a href="${pageContext.request.contextPath}/home" class="navbar-brand">⚡ TechStore</a>
        <ul class="navbar-nav">
            <li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
            <li><a href="${pageContext.request.contextPath}/products" class="active">Sản phẩm</a></li>
            <c:if test="${not empty sessionScope.user}">
                <li><a href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a></li>
                <li><a href="${pageContext.request.contextPath}/orders">Đơn hàng</a></li>
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">⚙️ Admin</a></li>
                </c:if>
            </c:if>
        </ul>
        <div class="navbar-right">
            <c:if test="${not empty sessionScope.user}">
                <span class="navbar-user">
                    <strong>${sessionScope.user.fullName}</strong>
                    (<a href="${pageContext.request.contextPath}/logout" style="color:var(--text-muted)">Đăng xuất</a>)
                </span>
            </c:if>
            <c:if test="${empty sessionScope.user}">
                <a href="${pageContext.request.contextPath}/login" class="btn btn-outline btn-sm">Đăng nhập</a>
                <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Đăng ký</a>
            </c:if>
        </div>
    </div>
</nav>

<div class="page-wrapper">
    <div class="page-header">
        <h1>Danh sách sản phẩm</h1>
    </div>

    <!-- SEARCH + FILTER -->
    <div style="display:flex; gap:1rem; flex-wrap:wrap; margin-bottom:1.5rem; align-items:center;">
        <form action="${pageContext.request.contextPath}/products" method="GET"
              style="display:flex; gap:0.5rem; flex:1; min-width:250px;">
            <input type="text" name="keyword" class="form-control" value="${keyword}"
                   placeholder="🔍  Tìm kiếm sản phẩm..." style="flex:1;">
            <button type="submit" class="btn btn-primary">Tìm</button>
        </form>
    </div>

    <!-- CATEGORIES -->
    <div class="category-bar mb-3">
        <span class="category-bar-label">Danh mục:</span>
        <a href="${pageContext.request.contextPath}/products"
           class="category-pill ${empty selectedCategoryId ? 'active' : ''}">Tất cả</a>
        <c:forEach var="cat" items="${categories}">
            <a href="${pageContext.request.contextPath}/products?categoryId=${cat.categoryId}"
               class="category-pill ${cat.categoryId == selectedCategoryId ? 'active' : ''}">${cat.categoryName}</a>
        </c:forEach>
    </div>

    <!-- RESULTS -->
    <c:choose>
        <c:when test="${empty products}">
            <div class="empty-state">
                <div class="empty-state-icon">🔍</div>
                <h3>Không tìm thấy sản phẩm</h3>
                <p>Thử từ khóa khác hoặc chọn danh mục khác</p>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Xem tất cả</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="section-header">
                <span class="text-secondary" style="font-size:0.9rem;">
                    Tìm thấy <strong style="color:var(--accent)">${products.size()}</strong> sản phẩm
                </span>
            </div>
            <div class="product-grid">
                <c:forEach var="p" items="${products}">
                    <div class="product-card">
                        <div class="product-img-wrap">
                            <c:choose>
                                <c:when test="${not empty p.image}">
                                    <img src="${pageContext.request.contextPath}/images/products/${p.image}"
                                         alt="${p.productName}" loading="lazy">
                                </c:when>
                                <c:otherwise>
                                    <div class="product-img-placeholder">Chưa có ảnh</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="product-body">
                            <div class="product-name">
                                <a href="${pageContext.request.contextPath}/product-detail?id=${p.productId}">
                                    ${p.productName}
                                </a>
                            </div>
                            <div class="product-price">
                                <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> ₫
                            </div>
                            <div style="font-size:0.78rem; color:var(--text-muted); margin-bottom:0.75rem;">
                                Còn: ${p.quantity} sản phẩm
                            </div>
                            <div class="product-actions">
                                <a href="${pageContext.request.contextPath}/product-detail?id=${p.productId}"
                                   class="btn btn-outline btn-sm">Chi tiết</a>
                                <c:if test="${not empty sessionScope.user}">
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" class="inline-form">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${p.productId}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn btn-primary btn-sm">+ Giỏ hàng</button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
