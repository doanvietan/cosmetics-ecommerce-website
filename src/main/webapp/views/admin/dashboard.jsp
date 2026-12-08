<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="Bảng Điều Khiển Tổng Quan - TheFace Admin" />
</jsp:include>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h3 class="fw-bold mb-1" style="color: #2c3e50;">Bảng Điều Khiển Tổng Quan</h3>
        <p class="text-muted mb-0" style="font-size: 14px;">Chào mừng trở lại! Dưới đây là tình hình hoạt động kinh doanh của cửa hàng.</p>
    </div>
    <div>
        <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 rounded-pill fw-semibold">
            <i class="fa fa-circle text-success me-1" style="font-size: 8px;"></i> Cửa hàng đang hoạt động
        </span>
    </div>
</div>

<!-- 4 Statistics Cards -->
<div class="row g-3 mb-4">
    <!-- Revenue -->
    <div class="col-xl-3 col-sm-6">
        <div class="stat-card">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <span class="text-muted fw-bold" style="font-size: 13px; text-transform: uppercase;">Doanh Thu Hoàn Tất</span>
                <div class="stat-icon" style="background: rgba(40, 167, 69, 0.12); color: #28a745;">
                    <i class="fa-solid fa-coins"></i>
                </div>
            </div>
            <h3 class="fw-extrabold mb-1" style="color: #28a745; font-size: 24px;">
                <fmt:formatNumber value="${totalRevenue}" pattern="#,###" /> <span style="font-size: 16px;">VNĐ</span>
            </h3>
            <div class="d-flex align-items-center text-muted" style="font-size: 12.5px;">
                <i class="fa fa-circle-check text-success me-1"></i> Từ ${completedOrders} đơn đã hoàn tất
            </div>
        </div>
    </div>

    <!-- Orders -->
    <div class="col-xl-3 col-sm-6">
        <div class="stat-card">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <span class="text-muted fw-bold" style="font-size: 13px; text-transform: uppercase;">Tổng Đơn Hàng</span>
                <div class="stat-icon" style="background: rgba(255, 152, 0, 0.12); color: #ff9800;">
                    <i class="fa-solid fa-box-open"></i>
                </div>
            </div>
            <h3 class="fw-extrabold mb-1" style="color: #ff9800; font-size: 24px;">
                ${totalOrders} <span style="font-size: 16px; font-weight: 500;">đơn</span>
            </h3>
            <div class="d-flex align-items-center" style="font-size: 12.5px;">
                <span class="badge bg-warning text-dark px-2 py-1 rounded-pill me-1">${processingOrders} chờ duyệt</span>
                <span class="text-muted">| ${canceledOrders} đã hủy</span>
            </div>
        </div>
    </div>

    <!-- Products -->
    <div class="col-xl-3 col-sm-6">
        <div class="stat-card">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <span class="text-muted fw-bold" style="font-size: 13px; text-transform: uppercase;">Kho Mỹ Phẩm</span>
                <div class="stat-icon" style="background: rgba(13, 110, 253, 0.12); color: #0d6efd;">
                    <i class="fa-solid fa-pump-soap"></i>
                </div>
            </div>
            <h3 class="fw-extrabold mb-1" style="color: #0d6efd; font-size: 24px;">
                ${totalProducts} <span style="font-size: 16px; font-weight: 500;">mặt hàng</span>
            </h3>
            <div class="d-flex align-items-center" style="font-size: 12.5px;">
                <c:choose>
                    <c:when test="${lowStockCount > 0}">
                        <span class="badge bg-danger text-white px-2 py-1 rounded-pill me-1"><i class="fa fa-triangle-exclamation"></i> ${lowStockCount} sắp hết</span>
                    </c:when>
                    <c:otherwise>
                        <span class="text-success"><i class="fa fa-check"></i> Đủ tồn kho</span>
                    </c:otherwise>
                </c:choose>
                <span class="text-muted ms-1">| ${totalCategories} danh mục</span>
            </div>
        </div>
    </div>

    <!-- Users -->
    <div class="col-xl-3 col-sm-6">
        <div class="stat-card">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <span class="text-muted fw-bold" style="font-size: 13px; text-transform: uppercase;">Khách Hàng</span>
                <div class="stat-icon" style="background: rgba(111, 66, 193, 0.12); color: #6f42c1;">
                    <i class="fa-solid fa-users"></i>
                </div>
            </div>
            <h3 class="fw-extrabold mb-1" style="color: #6f42c1; font-size: 24px;">
                ${totalUsers} <span style="font-size: 16px; font-weight: 500;">tài khoản</span>
            </h3>
            <div class="d-flex align-items-center text-muted" style="font-size: 12.5px;">
                <i class="fa fa-user-check text-primary me-1"></i> Thành viên hệ thống
            </div>
        </div>
    </div>
</div>

<!-- Main Section: Recent Orders & Top Selling -->
<div class="row g-4">
    <!-- Recent Orders (Col 8) -->
    <div class="col-lg-8">
        <div class="admin-card mb-4">
            <div class="admin-card-header">
                <div>
                    <h5 class="fw-bold mb-0" style="color: #2c3e50;"><i class="fa-solid fa-clock-rotate-left text-primary me-2"></i> Đơn Hàng Mới Nhất</h5>
                    <small class="text-muted">Các đơn hàng vừa được khách đặt qua website</small>
                </div>
                <a href="${pageContext.request.contextPath}/admin-order" class="btn btn-outline-primary btn-sm rounded-pill px-3">
                    Xem tất cả <i class="fa fa-arrow-right ms-1"></i>
                </a>
            </div>
            <div class="table-responsive">
                <table class="table admin-table mb-0">
                    <thead>
                        <tr>
                            <th>Mã Đơn</th>
                            <th>Khách Hàng</th>
                            <th>Ngày Đặt</th>
                            <th>Tổng Tiền</th>
                            <th>Trạng Thái</th>
                            <th class="text-end">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty recentOrders}">
                                <c:forEach var="order" items="${recentOrders}">
                                    <tr>
                                        <td>
                                            <span class="fw-bold text-primary">#${order.orderId}</span>
                                        </td>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="rounded-circle bg-light d-flex align-items-center justify-content-center me-2" style="width: 30px; height: 30px; font-weight: 600; font-size: 12px; color: #555;">
                                                    U${order.userId}
                                                </div>
                                                <span class="small fw-semibold text-dark">User #${order.userId}</span>
                                            </div>
                                        </td>
                                        <td class="text-muted small">
                                            <i class="fa fa-calendar-days me-1"></i> <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
                                        </td>
                                        <td>
                                            <span class="fw-bold text-danger">
                                                <fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> đ
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.status eq 'completed'}">
                                                    <span class="badge bg-success-subtle text-success border border-success-subtle px-2 py-1 rounded-pill">
                                                        <i class="fa fa-check-circle me-1"></i> Hoàn thành
                                                    </span>
                                                </c:when>
                                                <c:when test="${order.status eq 'canceled'}">
                                                    <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2 py-1 rounded-pill">
                                                        <i class="fa fa-xmark me-1"></i> Đã hủy
                                                    </span>
                                                </c:when>
                                                <c:when test="${order.status eq 'pending_payment'}">
                                                    <span class="badge bg-info-subtle text-info border border-info-subtle px-2 py-1 rounded-pill">
                                                        <i class="fa fa-qrcode me-1"></i> Chờ TT QR
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-warning-subtle text-warning border border-warning-subtle px-2 py-1 rounded-pill">
                                                        <i class="fa fa-clock me-1"></i> Đang chờ xử lý
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-end">
                                            <c:if test="${order.status eq 'processing'}">
                                                <form action="${pageContext.request.contextPath}/admin-order" method="post" style="display: inline-block;">
                                                    <input type="hidden" name="orderId" value="${order.orderId}">
                                                    <button type="submit" name="action" value="confirm" class="btn btn-sm btn-success rounded-pill px-2 py-1" title="Duyệt đơn">
                                                        <i class="fa fa-check"></i> Duyệt
                                                    </button>
                                                    <button type="submit" name="action" value="cancel" class="btn btn-sm btn-outline-danger rounded-pill px-2 py-1" onclick="return confirm('Bạn có chắc muốn hủy đơn này?');" title="Hủy đơn">
                                                        <i class="fa fa-ban"></i>
                                                    </button>
                                                </form>
                                            </c:if>
                                            <c:if test="${order.status ne 'processing'}">
                                                <a href="${pageContext.request.contextPath}/admin-order?orderId=${order.orderId}" class="btn btn-sm btn-light border rounded-pill px-2 py-1 text-muted">
                                                    <i class="fa fa-eye"></i> Xem
                                                </a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="6" class="text-center py-4 text-muted">
                                        <i class="fa fa-box-open fa-2x mb-2 d-block text-secondary opacity-50"></i>
                                        Chưa có đơn hàng nào trong hệ thống
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Top Selling Products & Low stock (Col 4) -->
    <div class="col-lg-4">
        <!-- Top Selling -->
        <div class="admin-card mb-4">
            <div class="admin-card-header">
                <div>
                    <h6 class="fw-bold mb-0 text-dark"><i class="fa-solid fa-fire text-danger me-2"></i> Bán Chạy Nhất</h6>
                    <small class="text-muted">Top sản phẩm có lượng mua cao</small>
                </div>
            </div>
            <div class="p-3">
                <c:choose>
                    <c:when test="${not empty topSelling}">
                        <c:forEach var="item" items="${topSelling}">
                            <div class="d-flex align-items-center justify-content-between p-2 mb-2 rounded hover-bg" style="border: 1px solid #f2f2f2;">
                                <div class="d-flex align-items-center" style="gap: 12px; overflow: hidden;">
                                    <img src="${pageContext.request.contextPath}/template/web/images/products/${item.productImage}" 
                                         alt="${item.productName}" style="width: 44px; height: 44px; object-fit: contain; border-radius: 8px; border: 1px solid #eee; flex-shrink: 0;">
                                    <div style="min-width: 0;">
                                        <div class="fw-semibold text-truncate small" title="${item.productName}" style="color: #333;">${item.productName}</div>
                                        <div class="text-danger fw-bold" style="font-size: 13px;">
                                            <fmt:formatNumber value="${item.productPrice}" pattern="#,###" /> đ
                                        </div>
                                    </div>
                                </div>
                                <div class="text-end ps-2 flex-shrink-0">
                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill">
                                        Đã bán: ${item.productSoldQuantity}
                                    </span>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted text-center py-3 mb-0 small">Chưa có dữ liệu bán chạy</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Low Stock Alert -->
        <div class="admin-card">
            <div class="admin-card-header">
                <div>
                    <h6 class="fw-bold mb-0 text-dark"><i class="fa-solid fa-triangle-exclamation text-warning me-2"></i> Cảnh Báo Tồn Kho</h6>
                    <small class="text-muted">Sản phẩm sắp hết hàng (&lt; 10 sp)</small>
                </div>
            </div>
            <div class="p-3">
                <c:choose>
                    <c:when test="${not empty lowStockProducts}">
                        <c:forEach var="low" items="${lowStockProducts}" end="4">
                            <div class="d-flex align-items-center justify-content-between p-2 mb-2 rounded" style="background: #fff8f8; border: 1px solid #ffe5e5;">
                                <div class="small fw-semibold text-truncate me-2" title="${low.productName}">
                                    ${low.productName}
                                </div>
                                <span class="badge bg-danger rounded-pill flex-shrink-0">
                                    Còn ${low.productQuantity}
                                </span>
                            </div>
                        </c:forEach>
                        <div class="text-center mt-2">
                            <a href="${pageContext.request.contextPath}/admin-product" class="small text-decoration-none text-primary">Xem tất cả kho hàng &rarr;</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-success text-center py-3 mb-0 small"><i class="fa fa-circle-check me-1"></i> Tất cả sản phẩm đều đủ số lượng tồn kho!</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>
