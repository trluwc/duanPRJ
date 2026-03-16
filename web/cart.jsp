<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - TechStore</title>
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
            <li><a href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a></li>
            <li><a href="${pageContext.request.contextPath}/orders">Đơn hàng</a></li>
        </ul>
        <div class="navbar-right">
            <span class="navbar-user">
                <strong>${sessionScope.user.fullName}</strong>
                (<a href="${pageContext.request.contextPath}/logout" style="color:var(--text-muted)">Đăng xuất</a>)
            </span>
        </div>
    </div>
</nav>

<div class="page-wrapper">
    <div class="page-header">
        <h1>🛒 Giỏ hàng của bạn</h1>
    </div>

    <c:choose>
        <c:when test="${empty sessionScope.cart || sessionScope.cart.size() == 0}">
            <div class="empty-state">
                <div class="empty-state-icon">🛒</div>
                <h3>Giỏ hàng trống</h3>
                <p>Hãy thêm sản phẩm vào giỏ hàng để tiếp tục</p>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg">
                    Mua sắm ngay
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-layout">
                <!-- Cart Items Table -->
                <div>
                    <div class="table-wrap">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th>Đơn giá</th>
                                    <th>Số lượng</th>
                                    <th>Thành tiền</th>
                                    <th>Xóa</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:set var="grandTotal" value="0"/>
                                <c:forEach var="entry" items="${sessionScope.cart}">
                                    <c:set var="item" value="${entry.value}"/>
                                    <tr>
                                        <td>
                                            <div style="display:flex; align-items:center; gap:1rem;">
                                                <c:if test="${not empty item.product.image}">
                                                    <img class="table-img"
                                                         src="${pageContext.request.contextPath}/images/products/${item.product.image}"
                                                         alt="${item.product.productName}">
                                                </c:if>
                                                <div>
                                                    <a href="${pageContext.request.contextPath}/product-detail?id=${item.product.productId}"
                                                       style="font-weight:600; color:var(--text-primary);">
                                                        ${item.product.productName}
                                                    </a>
                                                </div>
                                            </div>
                                        </td>
                                        <td style="color:var(--text-secondary);">
                                            <fmt:formatNumber value="${item.product.price}" type="number" groupingUsed="true"/> ₫
                                        </td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/cart" method="POST"
                                                  class="inline-form">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="productId" value="${item.product.productId}">
                                                <input type="number" name="quantity" value="${item.quantity}" min="1"
                                                       class="qty-input" style="width:70px;">
                                                <button type="submit" class="btn btn-outline btn-sm">Cập nhật</button>
                                            </form>
                                        </td>
                                        <td style="color:var(--accent); font-weight:700;">
                                            <fmt:formatNumber value="${item.totalPrice}" type="number" groupingUsed="true"/> ₫
                                        </td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/cart" method="POST" class="inline-form">
                                                <input type="hidden" name="action" value="remove">
                                                <input type="hidden" name="productId" value="${item.product.productId}">
                                                <button type="submit" class="btn btn-danger btn-sm">🗑</button>
                                            </form>
                                        </td>
                                    </tr>
                                    <c:set var="grandTotal" value="${grandTotal + item.totalPrice}"/>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div class="mt-3">
                        <form action="${pageContext.request.contextPath}/cart" method="POST" class="inline-form">
                            <input type="hidden" name="action" value="clear">
                            <button type="submit" class="btn btn-outline"
                                    onclick="return confirm('Xóa tất cả sản phẩm khỏi giỏ hàng?')">
                                🗑 Xóa tất cả
                            </button>
                        </form>
                    </div>
                </div>

                <!-- Summary Card -->
                <div class="cart-summary-card">
                    <div class="cart-summary-title">Tóm tắt đơn hàng</div>
                    <div class="cart-summary-row">
                        <span class="label">Tạm tính</span>
                        <span class="value">
                            <fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/> ₫
                        </span>
                    </div>
                    <div class="cart-summary-row">
                        <span class="label">Phí vận chuyển</span>
                        <span class="value text-success">Miễn phí</span>
                    </div>
                    <div class="cart-total-row">
                        <span class="label">Tổng cộng</span>
                        <span class="value">
                            <fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/> ₫
                        </span>
                    </div>
                    <div class="mt-3">
                        <a href="${pageContext.request.contextPath}/orders?action=checkout"
                           class="btn btn-accent btn-lg" style="width:100%; justify-content:center;">
                            Thanh toán ngay →
                        </a>
                    </div>
                    <div class="mt-2">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-outline"
                           style="width:100%; justify-content:center;">
                            ← Tiếp tục mua sắm
                        </a>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
