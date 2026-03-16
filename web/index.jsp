<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${empty newProducts and empty categories}">
    <c:redirect url="/home"/>
</c:if>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechStore - Cửa hàng công nghệ</title>
    <meta name="description" content="TechStore - Mua sắm thiết bị công nghệ chính hãng, giá tốt nhất">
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
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">⚙️ Admin</a></li>
                </c:if>
            </c:if>
        </ul>

        <div class="navbar-right">
            <form class="search-form" action="${pageContext.request.contextPath}/products" method="GET">
                <input type="text" name="keyword" class="search-input" placeholder="Tìm kiếm...">
                <button type="submit" class="btn btn-primary btn-sm">Tìm</button>
            </form>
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

    <!-- HERO -->
    <div class="hero">
        <h1>Công nghệ đỉnh cao<br>Giá cả hợp lý 🚀</h1>
        <p>Khám phá hàng nghìn sản phẩm công nghệ chính hãng với giá tốt nhất</p>
        <div style="display:flex; gap:1rem; justify-content:center; flex-wrap:wrap;">
            <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg">Mua sắm ngay</a>
            <a href="${pageContext.request.contextPath}/products" class="btn btn-outline btn-lg">Khám phá →</a>
        </div>
    </div>

    <!-- CATEGORIES -->
    <div class="category-bar">
        <span class="category-bar-label">Danh mục:</span>
        <a href="${pageContext.request.contextPath}/products" class="category-pill active">Tất cả</a>
        <c:forEach var="cat" items="${categories}">
            <a href="${pageContext.request.contextPath}/products?categoryId=${cat.categoryId}"
               class="category-pill">${cat.categoryName}</a>
        </c:forEach>
    </div>

    <!-- SEARCH BAR (large) -->
    <div style="margin-bottom:2.5rem;">
        <form action="${pageContext.request.contextPath}/products" method="GET"
              style="display:flex; gap:0.75rem; max-width:600px; margin:0 auto;">
            <input type="text" name="keyword" class="form-control"
                   placeholder="🔍  Tìm kiếm sản phẩm..." style="flex:1;">
            <button type="submit" class="btn btn-primary" style="padding:0.65rem 1.75rem;">Tìm kiếm</button>
        </form>
    </div>

    <!-- NEW PRODUCTS -->
    <div class="section-header">
        <h2 class="section-title">Sản phẩm mới nhất</h2>
        <a href="${pageContext.request.contextPath}/products" class="btn btn-outline btn-sm">Xem tất cả →</a>
    </div>

    <c:choose>
        <c:when test="${empty newProducts}">
            <div class="empty-state">
                <div class="empty-state-icon">📦</div>
                <h3>Chưa có sản phẩm nào</h3>
                <p>Hãy quay lại sau!</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="product-grid">
                <c:forEach var="p" items="${newProducts}" end="11">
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
                            <span class="product-badge">Mới</span>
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
                            <div class="product-actions">
                                <a href="${pageContext.request.contextPath}/product-detail?id=${p.productId}"
                                   class="btn btn-outline btn-sm">Chi tiết</a>
                                <c:if test="${not empty sessionScope.user}">
                                    <form action="${pageContext.request.contextPath}/cart" method="POST" class="inline-form">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${p.productId}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn btn-primary btn-sm">+ Giỏ</button>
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

<!-- FOOTER -->
<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
