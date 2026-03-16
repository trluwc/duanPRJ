<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch sử đơn hàng - TechStore</title>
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
        <h1>Lịch sử đơn hàng</h1>
        <p>Theo dõi trạng thái các đơn hàng của bạn</p>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="empty-state">
                <div class="empty-state-icon">📦</div>
                <h3>Chưa có đơn hàng nào</h3>
                <p>Bắt đầu mua sắm để tạo đơn hàng đầu tiên</p>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg">
                    Mua sắm ngay
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-wrap">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Mã đơn</th>
                            <th>Ngày đặt</th>
                            <th>Người nhận</th>
                            <th>Địa chỉ</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td style="font-weight:700; color:var(--primary-light);">#${order.orderId}</td>
                                <td style="color:var(--text-secondary); white-space:nowrap;">
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </td>
                                <td>
                                    <div style="font-weight:500;">${order.receiverName}</div>
                                    <div style="font-size:0.8rem; color:var(--text-muted);">${order.receiverPhone}</div>
                                </td>
                                <td style="color:var(--text-secondary); font-size:0.875rem;">${order.shippingAddress}</td>
                                <td style="color:var(--accent); font-weight:700; white-space:nowrap;">
                                    <fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true"/> ₫
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 'PENDING'}">
                                            <span class="badge badge-pending">Chờ xác nhận</span>
                                        </c:when>
                                        <c:when test="${order.status == 'CONFIRMED'}">
                                            <span class="badge badge-confirmed">Đã xác nhận</span>
                                        </c:when>
                                        <c:when test="${order.status == 'SHIPPING'}">
                                            <span class="badge badge-shipping">Đang giao</span>
                                        </c:when>
                                        <c:when test="${order.status == 'COMPLETED'}">
                                            <span class="badge badge-completed">Hoàn thành</span>
                                        </c:when>
                                        <c:when test="${order.status == 'CANCELLED'}">
                                            <span class="badge badge-cancelled">Đã hủy</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-inactive">${order.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<footer class="footer">
    <p>© 2025 TechStore · Cửa hàng công nghệ hàng đầu Việt Nam</p>
</footer>

</body>
</html>
