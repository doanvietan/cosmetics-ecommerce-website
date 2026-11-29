<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="Quản Lý Sản Phẩm - TheFace Admin" />
</jsp:include>

<!-- Header & Actions -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
    <div>
        <h3 class="fw-bold mb-1" style="color: #2c3e50;">Quản Lý Sản Phẩm</h3>
        <p class="text-muted mb-0" style="font-size: 14px;">Quản lý kho hàng, thông tin chi tiết và danh mục mỹ phẩm</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin-edit-product?action=add" class="btn btn-primary d-inline-flex align-items-center gap-2 px-3 py-2" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; border-radius: 8px; font-weight: 600; box-shadow: 0 4px 12px rgba(233,30,99,0.3);">
        <i class="fa fa-plus"></i> Thêm Sản Phẩm Mới
    </a>
</div>

<!-- Filter and Search Bar -->
<div class="admin-card mb-4 p-3">
    <form action="${pageContext.request.contextPath}/admin-product" method="get" class="row g-2 align-items-center">
        <div class="col-md-5">
            <div class="input-group">
                <span class="input-group-text bg-white border-end-0 text-muted"><i class="fa fa-search"></i></span>
                <input type="text" name="keyword" value="${keyword}" class="form-control border-start-0 ps-0" placeholder="Tìm theo tên sản phẩm, thương hiệu..." style="font-size: 14px;">
            </div>
        </div>
        <div class="col-md-4">
            <select name="categoryId" class="form-select" style="font-size: 14px;">
                <option value="">-- Tất cả danh mục --</option>
                <c:forEach var="cat" items="${categories}">
                    <option value="${cat.categoryId}" ${selectedCategoryId == cat.categoryId ? 'selected' : ''}>
                        ${cat.name}
                    </option>
                </c:forEach>
            </select>
        </div>
        <div class="col-md-3 d-flex gap-2">
            <button type="submit" class="btn btn-dark flex-fill" style="font-size: 14px; font-weight: 600;">
                <i class="fa fa-filter me-1"></i> Lọc
            </button>
            <c:if test="${not empty keyword or not empty selectedCategoryId}">
                <a href="${pageContext.request.contextPath}/admin-product" class="btn btn-outline-secondary" style="font-size: 14px;">
                    <i class="fa fa-rotate-left"></i>
                </a>
            </c:if>
        </div>
    </form>
</div>

<!-- Product Table -->
<div class="admin-card">
    <div class="admin-card-header">
        <span class="fw-bold text-dark"><i class="fa-solid fa-boxes-stacked text-primary me-2"></i> Danh Sách Sản Phẩm</span>
        <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3 py-1">Tổng cộng: ${Product.size()} sản phẩm</span>
    </div>
    <div class="table-responsive">
        <table class="table admin-table mb-0">
            <thead>
                <tr>
                    <th style="width: 60px;">ID</th>
                    <th style="width: 80px;">Hình ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Đơn giá</th>
                    <th>Tồn kho</th>
                    <th>Đã bán</th>
                    <th class="text-end" style="width: 140px;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty Product}">
                        <c:forEach var="product" items="${Product}">
                            <tr>
                                <td class="fw-bold text-muted">#${product.productId}</td>
                                <td>
                                    <img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}" 
                                         alt="${product.productName}" 
                                         style="width: 55px; height: 55px; object-fit: contain; border-radius: 8px; border: 1px solid #eee; background: #fff;">
                                </td>
                                <td>
                                    <div class="fw-bold text-dark" style="font-size: 14px;">${product.productName}</div>
                                    <c:if test="${not empty product.productBrand}">
                                        <small class="text-muted"><i class="fa fa-tag me-1"></i>${product.productBrand}</small>
                                    </c:if>
                                </td>
                                <td>
                                    <span class="badge bg-light text-dark border px-2 py-1 rounded-pill">
                                        <c:choose>
                                            <c:when test="${not empty categoryMap[product.categoryId]}">
                                                ${categoryMap[product.categoryId]}
                                            </c:when>
                                            <c:otherwise>
                                                Danh mục #${product.categoryId}
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </td>
                                <td>
                                    <span class="fw-bold text-danger">
                                        <fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> đ
                                    </span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${product.productQuantity < 10}">
                                            <span class="badge bg-danger rounded-pill px-2 py-1" title="Cảnh báo sắp hết hàng">
                                                <i class="fa fa-triangle-exclamation"></i> ${product.productQuantity}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2 py-1">
                                                ${product.productQuantity}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <span class="text-muted fw-semibold">${product.productSoldQuantity}</span>
                                </td>
                                <td class="text-end">
                                    <div class="btn-group btn-group-sm">
                                        <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" target="_blank" class="btn btn-outline-secondary" title="Xem trên web">
                                            <i class="fa fa-eye"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin-edit-product?action=edit&productId=${product.productId}" class="btn btn-outline-warning" title="Chỉnh sửa">
                                            <i class="fa fa-pen-to-square"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin-edit-product?action=delete&productId=${product.productId}" 
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm \'${product.productName}\' không? Hành động này không thể hoàn tác.');" 
                                           class="btn btn-outline-danger" title="Xóa">
                                            <i class="fa fa-trash-can"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="8" class="text-center py-5 text-muted">
                                <i class="fa fa-boxes-stacked fa-3x mb-3 text-secondary opacity-50 d-block"></i>
                                Không tìm thấy sản phẩm nào phù hợp!
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>