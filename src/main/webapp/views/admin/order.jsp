<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="Quản Lý Đơn Hàng - TheFace Admin" />
</jsp:include>

<!-- Header & Title -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
    <div>
        <h3 class="fw-bold mb-1" style="color: #2c3e50;">Quản Lý Đơn Hàng</h3>
        <p class="text-muted mb-0" style="font-size: 14px;">Theo dõi, xét duyệt và xử lý các đơn đặt hàng mỹ phẩm từ khách hàng</p>
    </div>
</div>

<!-- Filter and Search Bar -->
<div class="admin-card mb-4 p-3">
    <div class="row g-2 align-items-center">
        <!-- Status Filter Tabs -->
        <div class="col-lg-7">
            <div class="d-flex flex-wrap gap-2">
                <a href="${pageContext.request.contextPath}/admin-order?status=all" 
                   class="btn btn-sm ${empty selectedStatus or selectedStatus eq 'all' ? 'btn-dark' : 'btn-outline-secondary'} rounded-pill px-3">
                    Tất cả đơn
                </a>
                <a href="${pageContext.request.contextPath}/admin-order?status=processing" 
                   class="btn btn-sm ${selectedStatus eq 'processing' ? 'btn-warning text-dark' : 'btn-outline-warning text-dark'} rounded-pill px-3">
                    <i class="fa fa-clock me-1"></i> Chờ xử lý
                </a>
                <a href="${pageContext.request.contextPath}/admin-order?status=pending_payment" 
                   class="btn btn-sm ${selectedStatus eq 'pending_payment' ? 'btn-info text-white' : 'btn-outline-info'} rounded-pill px-3">
                    <i class="fa fa-qrcode me-1"></i> Chờ TT QR
                </a>
                <a href="${pageContext.request.contextPath}/admin-order?status=completed" 
                   class="btn btn-sm ${selectedStatus eq 'completed' ? 'btn-success' : 'btn-outline-success'} rounded-pill px-3">
                    <i class="fa fa-circle-check me-1"></i> Hoàn thành
                </a>
                <a href="${pageContext.request.contextPath}/admin-order?status=canceled" 
                   class="btn btn-sm ${selectedStatus eq 'canceled' ? 'btn-danger' : 'btn-outline-danger'} rounded-pill px-3">
                    <i class="fa fa-xmark me-1"></i> Đã hủy
                </a>
            </div>
        </div>

        <!-- Search Order ID -->
        <div class="col-lg-5">
            <form action="${pageContext.request.contextPath}/admin-order" method="get" class="d-flex gap-2">
                <c:if test="${not empty selectedStatus}">
                    <input type="hidden" name="status" value="${selectedStatus}">
                </c:if>
                <div class="input-group">
                    <span class="input-group-text bg-white border-end-0 text-muted"><i class="fa fa-search"></i></span>
                    <input type="number" name="orderId" value="${searchOrderId}" class="form-control border-start-0 ps-0" placeholder="Nhập mã đơn hàng hoặc User ID..." style="font-size: 14px;">
                </div>
                <button type="submit" class="btn btn-dark" style="font-size: 14px; font-weight: 600;">Tìm</button>
            </form>
        </div>
    </div>
</div>

<!-- Orders List -->
<div class="admin-card">
    <div class="admin-card-header">
        <span class="fw-bold text-dark"><i class="fa-solid fa-receipt text-primary me-2"></i> Danh Sách Đơn Hàng</span>
        <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3 py-1">Tìm thấy: ${Order.size()} đơn</span>
    </div>

    <div class="p-3">
        <c:choose>
            <c:when test="${not empty Order}">
                <div class="accordion" id="ordersAccordion">
                    <c:forEach var="order" items="${Order}" varStatus="loop">
                        <div class="accordion-item mb-3 border rounded shadow-sm overflow-hidden" style="border-color: #ebebeb !important;">
                            <!-- Order Header / Bar -->
                            <div class="accordion-header p-3 bg-white d-flex flex-wrap justify-content-between align-items-center gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <button class="btn btn-light btn-sm rounded-circle p-0 d-flex align-items-center justify-content-center" 
                                            type="button" data-bs-toggle="collapse" data-bs-target="#collapseOrder${order.orderId}" aria-expanded="false"
                                            style="width: 32px; height: 32px; border: 1px solid #ddd;">
                                        <i class="fa fa-chevron-down text-muted" style="font-size: 12px;"></i>
                                    </button>
                                    <div>
                                        <span class="fw-extrabold text-primary" style="font-size: 16px;">Đơn Hàng #${order.orderId}</span>
                                        <span class="text-muted small ms-2"><i class="fa fa-user me-1"></i> Khách hàng #${order.userId}</span>
                                    </div>
                                </div>

                                <div class="d-flex align-items-center flex-wrap gap-3">
                                    <span class="text-muted small">
                                        <i class="fa fa-calendar-alt me-1"></i> <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </span>

                                    <span class="badge bg-light text-dark border px-2 py-1">
                                        <i class="fa fa-credit-card me-1"></i> ${order.paymentMethod != null ? order.paymentMethod : 'COD'}
                                    </span>

                                    <span class="fw-bold text-danger" style="font-size: 16px;">
                                        <fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> đ
                                    </span>

                                    <!-- Status Badge -->
                                    <c:choose>
                                        <c:when test="${order.status eq 'completed'}">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2 rounded-pill">
                                                <i class="fa fa-check-circle me-1"></i> Hoàn thành
                                            </span>
                                        </c:when>
                                        <c:when test="${order.status eq 'canceled'}">
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-3 py-2 rounded-pill">
                                                <i class="fa fa-ban me-1"></i> Đã hủy
                                            </span>
                                        </c:when>
                                        <c:when test="${order.status eq 'pending_payment'}">
                                            <span class="badge bg-info-subtle text-info border border-info-subtle px-3 py-2 rounded-pill">
                                                <i class="fa fa-qrcode me-1"></i> Chờ thanh toán QR
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle px-3 py-2 rounded-pill">
                                                <i class="fa fa-clock me-1"></i> Đang chờ xử lý
                                            </span>
                                        </c:otherwise>
                                    </c:choose>

                                    <!-- Quick Actions -->
                                    <c:if test="${order.status eq 'processing'}">
                                        <form action="${pageContext.request.contextPath}/admin-order" method="post" class="d-inline-flex gap-1 mb-0">
                                            <input type="hidden" name="orderId" value="${order.orderId}">
                                            <button type="submit" name="action" value="confirm" class="btn btn-sm btn-success rounded-pill px-3" title="Xác nhận hoàn thành">
                                                <i class="fa fa-check me-1"></i> Giao thành công
                                            </button>
                                            <button type="submit" name="action" value="cancel" class="btn btn-sm btn-outline-danger rounded-pill px-3" onclick="return confirm('Bạn có chắc muốn hủy đơn hàng này?');" title="Hủy đơn">
                                                <i class="fa fa-xmark me-1"></i> Hủy đơn
                                            </button>
                                        </form>
                                    </c:if>
                                    <c:if test="${order.status ne 'processing'}">
                                        <form action="${pageContext.request.contextPath}/admin-order" method="post" class="d-inline-flex gap-1 mb-0">
                                            <input type="hidden" name="orderId" value="${order.orderId}">
                                            <button type="submit" name="action" value="reset" class="btn btn-sm btn-outline-secondary rounded-pill px-2 py-1" onclick="return confirm('Đặt lại đơn này về trạng thái chờ xử lý?');" title="Đặt lại trạng thái">
                                                <i class="fa fa-rotate-left"></i>
                                            </button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>

                            <!-- Order Details Collapse Content -->
                            <div id="collapseOrder${order.orderId}" class="accordion-collapse collapse ${loop.first ? 'show' : ''}" data-bs-parent="#ordersAccordion">
                                <div class="accordion-body bg-light p-3 border-top">
                                    <h6 class="fw-bold mb-3 text-secondary small text-transform-uppercase">
                                        <i class="fa fa-box-open me-1"></i> Danh Sách Mặt Hàng Trong Đơn (#${order.orderId}):
                                    </h6>
                                    <div class="table-responsive bg-white rounded border">
                                        <table class="table table-sm mb-0 admin-table">
                                            <thead>
                                                <tr>
                                                    <th style="width: 70px;">Ảnh</th>
                                                    <th>Tên sản phẩm</th>
                                                    <th class="text-center" style="width: 100px;">Số lượng</th>
                                                    <th class="text-end" style="width: 140px;">Đơn giá</th>
                                                    <th class="text-end" style="width: 160px;">Thành tiền</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="item" items="${order.orderItem}">
                                                    <tr>
                                                        <td>
                                                            <img src="${pageContext.request.contextPath}/template/web/images/products/${item.productImage}" 
                                                                 alt="${item.productName}" 
                                                                 style="width: 45px; height: 45px; object-fit: contain; border-radius: 6px; border: 1px solid #eee;">
                                                        </td>
                                                        <td>
                                                            <span class="fw-semibold text-dark">${item.productName}</span>
                                                        </td>
                                                        <td class="text-center">
                                                            <span class="badge bg-light text-dark border px-2 py-1">${item.quantity}</span>
                                                        </td>
                                                        <td class="text-end text-muted">
                                                            <fmt:formatNumber value="${item.price}" pattern="#,###" /> đ
                                                        </td>
                                                        <td class="text-end fw-bold text-danger">
                                                            <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###" /> đ
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                            <tfoot>
                                                <tr class="bg-light">
                                                    <td colspan="4" class="text-end fw-bold">Tổng Giá Trị Đơn Hàng:</td>
                                                    <td class="text-end fw-extrabold text-danger" style="font-size: 15px;">
                                                        <fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> VNĐ
                                                    </td>
                                                </tr>
                                            </tfoot>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5 text-muted">
                    <i class="fa fa-receipt fa-3x mb-3 text-secondary opacity-50 d-block"></i>
                    Không tìm thấy đơn hàng nào phù hợp!
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>