<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.productName} - TechStore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="navbar-inner">
        <a href="${pageContext.request.contextPath}/home" class="navbar-brand">⚡ TechStore</a>
        <ul class="navbar-nav">
            <li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
            <li><a href="${pageContext.request.contextPath}/products">Sản phẩm</a></li>
            <c:if test="${not empty sessionScope.user}">
                <li><a href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a></li>
                <li><a href="${pageContext.request.contextPath}/orders">Đơn hàng</a></li>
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
            </c:if>
        </div>
    </div>
</nav>

<div class="page-wrapper">
    <!-- Breadcrumb -->
    <div class="breadcrumb mb-3">
        <a href="${pageContext.request.contextPath}/home">Trang chủ</a>
        <span class="breadcrumb-sep"></span>
        <a href="${pageContext.request.contextPath}/products">Sản phẩm</a>
        <span class="breadcrumb-sep"></span>
        <span style="color:var(--text-secondary)">${product.productName}</span>
    </div>

    <div class="product-detail-layout">
        <!-- Image -->
        <div class="product-detail-img">
            <c:choose>
                <c:when test="${not empty product.image}">
                    <img src="${pageContext.request.contextPath}/images/products/${product.image}"
                         alt="${product.productName}">
                </c:when>
                <c:otherwise>
                    <div style="text-align:center; color:var(--text-muted); padding:3rem;">
                        <div style="font-size:5rem; margin-bottom:1rem;">🖼️</div>
                        <p>Chưa có hình ảnh</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Info -->
        <div class="product-detail-info">
            <div style="margin-bottom:0.5rem;">
                <span class="badge badge-active">${category.categoryName}</span>
            </div>
            <h1>${product.productName}</h1>
            <div class="product-detail-price">
                <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/> ₫
            </div>

            <div class="product-detail-meta">
                <div class="meta-row">
                    <span class="meta-label">Danh mục:</span>
                    <span class="meta-value">${category.categoryName}</span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Tình trạng:</span>
                    <c:choose>
                        <c:when test="${product.quantity > 0}">
                            <span class="text-success fw-bold">✓ Còn hàng (${product.quantity})</span>
                        </c:when>
                        <c:otherwise>
                            <span class="text-danger fw-bold">✗ Hết hàng</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <c:if test="${not empty product.description}">
                <div class="product-description">${product.description}</div>
            </c:if>

            <c:if test="${not empty sessionScope.user}">
                <form action="${pageContext.request.contextPath}/cart" method="POST" class="add-to-cart-form">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="productId" value="${product.productId}">
                    <div style="display:flex; align-items:center; gap:0.75rem; flex-wrap:wrap;">
                        <label style="font-size:0.85rem; color:var(--text-secondary); font-weight:600;">Số lượng:</label>
                        <input type="number" name="quantity" value="1" min="1" max="${product.quantity}"
                               class="qty-input" id="qty">
                        <button type="submit" class="btn btn-primary btn-lg" ${product.quantity == 0 ? 'disabled' : ''}>
                            🛒 Thêm vào giỏ hàng
                        </button>
                    </div>
                </form>
            </c:if>
            <c:if test="${empty sessionScope.user}">
                <div class="alert alert-info">
                    Vui lòng <a href="${pageContext.request.contextPath}/login" style="color:var(--accent); font-weight:600;">đăng nhập</a> để mua hàng.
                </div>
            </c:if>

            <div class="mt-3">
                <a href="${pageContext.request.contextPath}/products" class="btn btn-outline">← Quay lại danh sách</a>
            </div>
        </div>
    </div>

</div>

<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
