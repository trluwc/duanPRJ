<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán - TechStore</title>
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
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
            <span class="breadcrumb-sep"></span>
            <span style="color:var(--primary-light)">Thanh toán</span>
        </div>
        <h1>Thanh toán đơn hàng</h1>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <div class="cart-layout">
        <!-- Shipping Form -->
        <div>
            <div class="card mb-3">
                <div class="section-title mb-3">Thông tin giao hàng</div>
                <form action="${pageContext.request.contextPath}/orders" method="POST" id="checkoutForm">
                    <div class="form-group">
                        <label class="form-label" for="receiverName">Tên người nhận</label>
                        <input type="text" id="receiverName" name="receiverName" class="form-control"
                               value="${sessionScope.user.fullName}" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="receiverPhone">Số điện thoại</label>
                        <input type="tel" id="receiverPhone" name="receiverPhone" class="form-control"
                               value="${sessionScope.user.phone}" placeholder="0912 345 678">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="shippingAddress">Địa chỉ giao hàng</label>
                        <input type="text" id="shippingAddress" name="shippingAddress" class="form-control"
                               value="${sessionScope.user.address}" placeholder="Số nhà, đường, phường, quận, tỉnh/TP" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="note">Ghi chú</label>
                        <input type="text" id="note" name="note" class="form-control"
                               placeholder="Ghi chú thêm cho đơn hàng (tùy chọn)">
                    </div>

                    <div style="background:var(--bg-card2); border:1px solid var(--border); border-radius:var(--radius);
                                padding:1rem; margin-bottom:1.25rem; font-size:0.85rem; color:var(--text-secondary);">
                        🚚 Miễn phí vận chuyển cho tất cả đơn hàng
                    </div>

                    <button type="submit" class="btn btn-accent btn-lg" style="width:100%; justify-content:center;">
                        ✅ Xác nhận đặt hàng
                    </button>
                </form>
            </div>
        </div>

        <!-- Order Summary -->
        <div class="cart-summary-card">
            <div class="cart-summary-title">📋 Tóm tắt đơn hàng</div>
            <c:set var="grandTotal" value="0"/>
            <c:forEach var="entry" items="${sessionScope.cart}">
                <c:set var="item" value="${entry.value}"/>
                <div class="cart-summary-row">
                    <span class="label" style="max-width:180px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;">
                        ${item.product.productName} ×${item.quantity}
                    </span>
                    <span class="value">
                        <fmt:formatNumber value="${item.totalPrice}" type="number" groupingUsed="true"/> ₫
                    </span>
                </div>
                <c:set var="grandTotal" value="${grandTotal + item.totalPrice}"/>
            </c:forEach>
            <div class="cart-summary-row" style="margin-top:0.5rem; padding-top:0.5rem; border-top:1px solid var(--border);">
                <span class="label">Phí vận chuyển</span>
                <span class="value text-success">Miễn phí</span>
            </div>
            <div class="cart-total-row">
                <span class="label">Tổng thanh toán</span>
                <span class="value">
                    <fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/> ₫
                </span>
            </div>
        </div>
    </div>

</div>

<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
