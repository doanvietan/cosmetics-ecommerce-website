<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="${not empty product ? 'Chỉnh Sửa Sản Phẩm' : 'Thêm Mới Sản Phẩm'} - TheFace Admin" />
</jsp:include>

<div class="row justify-content-center">
    <div class="col-lg-10">
        <!-- Breadcrumb / Header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <a href="${pageContext.request.contextPath}/admin-product" class="text-decoration-none text-muted small">
                    <i class="fa fa-arrow-left me-1"></i> Quay lại danh sách
                </a>
                <h3 class="fw-bold mt-1" style="color: #2c3e50;">
                    ${not empty product ? 'Chỉnh Sửa Sản Phẩm' : 'Thêm Mới Sản Phẩm'}
                </h3>
            </div>
            <c:if test="${not empty product}">
                <span class="badge bg-info-subtle text-info border border-info-subtle px-3 py-2 rounded-pill">
                    Mã sản phẩm: #${product.productId}
                </span>
            </c:if>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                <i class="fa fa-triangle-exclamation me-2"></i> ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <div class="admin-card">
            <div class="admin-card-header">
                <span class="fw-bold text-dark"><i class="fa-solid fa-pen-nib text-primary me-2"></i> Thông Tin Sản Phẩm</span>
            </div>
            <div class="p-4">
                <form action="${pageContext.request.contextPath}/admin-edit-product" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="productId" value="${product != null ? product.productId : ''}">
                    <input type="hidden" name="existingImage" value="${product != null ? product.productImage : ''}">

                    <div class="row g-3">
                        <!-- Tên sản phẩm -->
                        <div class="col-md-8">
                            <label for="productName" class="form-label fw-bold small text-muted">TÊN SẢN PHẨM <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="productName" name="productName" value="${product.productName}" placeholder="Nhập tên sản phẩm..." required>
                        </div>

                        <!-- Danh mục -->
                        <div class="col-md-4">
                            <label for="categoryId" class="form-label fw-bold small text-muted">DANH MỤC <span class="text-danger">*</span></label>
                            <select class="form-select" id="categoryId" name="categoryId" required>
                                <option value="">-- Chọn danh mục --</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.categoryId}" ${product != null && product.categoryId == cat.categoryId ? 'selected' : ''}>
                                        ${cat.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <!-- Thương hiệu -->
                        <div class="col-md-4">
                            <label for="productBrand" class="form-label fw-bold small text-muted">THƯƠNG HIỆU</label>
                            <input type="text" class="form-control" id="productBrand" name="productBrand" value="${product.productBrand}" placeholder="VD: Innisfree, La Roche-Posay...">
                        </div>

                        <!-- Xuất xứ -->
                        <div class="col-md-4">
                            <label for="productOrigin" class="form-label fw-bold small text-muted">XUẤT XỨ</label>
                            <input type="text" class="form-control" id="productOrigin" name="productOrigin" value="${product.productOrigin}" placeholder="VD: Hàn Quốc, Pháp, Nhật Bản...">
                        </div>

                        <!-- Giảm giá % -->
                        <div class="col-md-4">
                            <label for="discountPercent" class="form-label fw-bold small text-muted">GIẢM GIÁ (%)</label>
                            <input type="number" min="0" max="100" class="form-control" id="discountPercent" name="discountPercent" value="${product != null ? product.discountPercent : '0'}">
                        </div>

                        <!-- Giá bán -->
                        <div class="col-md-6">
                            <label for="productPrice" class="form-label fw-bold small text-muted">ĐƠN GIÁ (VNĐ) <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" id="productPrice" name="productPrice" value="${product.productPrice}" placeholder="VD: 350000" min="0" required>
                        </div>

                        <!-- Số lượng trong kho -->
                        <div class="col-md-6">
                            <label for="productQuantity" class="form-label fw-bold small text-muted">SỐ LƯỢNG TỒN KHO <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" id="productQuantity" name="productQuantity" value="${product != null ? product.productQuantity : '100'}" min="0" required>
                        </div>

                        <!-- Mô tả chi tiết -->
                        <div class="col-12">
                            <label for="productDescription" class="form-label fw-bold small text-muted">MÔ TẢ SẢN PHẨM</label>
                            <textarea class="form-control" id="productDescription" name="productDescription" rows="4" placeholder="Mô tả công dụng, thành phần, cách sử dụng...">${product.productDescription}</textarea>
                        </div>

                        <!-- Hình ảnh sản phẩm -->
                        <div class="col-12">
                            <label for="productImage" class="form-label fw-bold small text-muted">HÌNH ẢNH SẢN PHẨM</label>
                            <div class="d-flex align-items-center gap-3">
                                <c:if test="${not empty product.productImage}">
                                    <div class="text-center p-2 border rounded bg-light" style="width: 100px; height: 100px;">
                                        <img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}" 
                                             alt="Ảnh hiện tại" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                                    </div>
                                </c:if>
                                <div class="flex-grow-1">
                                    <input type="file" class="form-control" id="productImage" name="productImage" accept="image/*">
                                    <small class="text-muted d-block mt-1">
                                        <c:choose>
                                            <c:when test="${not empty product.productImage}">
                                                Để trống nếu muốn giữ nguyên ảnh hiện tại (${product.productImage}).
                                            </c:when>
                                            <c:otherwise>
                                                Chọn hình ảnh định dạng PNG, JPG, JPEG hoặc WEBP.
                                            </c:otherwise>
                                        </c:choose>
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/admin-product" class="btn btn-light border px-4">Hủy bỏ</a>
                        <button type="submit" class="btn btn-primary px-4" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; font-weight: 600;">
                            <i class="fa fa-save me-1"></i> Lưu Sản Phẩm
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>