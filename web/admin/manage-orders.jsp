<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý đơn hàng - Admin</title>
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
            <li><a href="${pageContext.request.contextPath}/admin/products">📦 Quản lý sản phẩm</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/orders" class="active">🛍️ Quản lý đơn hàng</a></li>
            <li><a href="${pageContext.request.contextPath}/home">🏠 Về trang chủ</a></li>
        </ul>
    </aside>

    <!-- Main Content -->
    <main class="admin-content">
        <div class="page-header">
            <h1>Quản lý đơn hàng</h1>
            <p>Cập nhật trạng thái và theo dõi tất cả đơn hàng</p>
        </div>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="empty-state">
                    <div class="empty-state-icon">🛍️</div>
                    <h3>Chưa có đơn hàng nào</h3>
                    <p>Đơn hàng sẽ xuất hiện ở đây khi khách hàng đặt mua</p>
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
                                <th>SĐT</th>
                                <th>Địa chỉ</th>
                                <th>Tổng tiền</th>
                                <th>Trạng thái</th>
                                <th>Cập nhật</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td style="font-weight:700; color:var(--primary-light);">#${order.orderId}</td>
                                    <td style="color:var(--text-secondary); white-space:nowrap; font-size:0.85rem;">
                                        <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/>
                                        <br><span style="color:var(--text-muted); font-size:0.78rem;">
                                            <fmt:formatDate value="${order.orderDate}" pattern="HH:mm"/>
                                        </span>
                                    </td>
                                    <td style="font-weight:500;">${order.receiverName}</td>
                                    <td style="color:var(--text-secondary); font-size:0.875rem;">${order.receiverPhone}</td>
                                    <td style="color:var(--text-secondary); font-size:0.82rem; max-width:160px;
                                               white-space:nowrap; overflow:hidden; text-overflow:ellipsis;">
                                        ${order.shippingAddress}
                                    </td>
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
                                    <td>
                                        <form action="${pageContext.request.contextPath}/admin/orders" method="POST"
                                              class="inline-form" style="flex-direction:column; gap:0.4rem; align-items:flex-start;">
                                            <input type="hidden" name="orderId" value="${order.orderId}">
                                            <select name="status" class="status-select">
                                                <option value="PENDING"   ${order.status == 'PENDING'   ? 'selected' : ''}>Chờ xác nhận</option>
                                                <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
                                                <option value="SHIPPING"  ${order.status == 'SHIPPING'  ? 'selected' : ''}>Đang giao</option>
                                                <option value="COMPLETED" ${order.status == 'COMPLETED' ? 'selected' : ''}>Hoàn thành</option>
                                                <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
                                            </select>
                                            <button type="submit" class="btn btn-success btn-sm">Lưu</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
</div>

<footer class="footer">
    <p>© 2025 TechStore Admin Panel</p>
</footer>

</body>
</html>
