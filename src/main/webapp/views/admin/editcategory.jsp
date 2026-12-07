<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="${not empty category ? 'Chỉnh Sửa Danh Mục' : 'Thêm Mới Danh Mục'} - TheFace Admin" />
</jsp:include>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <!-- Breadcrumb / Header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <a href="${pageContext.request.contextPath}/admin-category" class="text-decoration-none text-muted small">
                    <i class="fa fa-arrow-left me-1"></i> Quay lại danh sách danh mục
                </a>
                <h3 class="fw-bold mt-1" style="color: #2c3e50;">
                    ${not empty category ? 'Chỉnh Sửa Danh Mục' : 'Thêm Mới Danh Mục'}
                </h3>
            </div>
            <c:if test="${not empty category}">
                <span class="badge bg-info-subtle text-info border border-info-subtle px-3 py-2 rounded-pill">
                    Mã danh mục: #${category.categoryId}
                </span>
            </c:if>
        </div>

        <div class="admin-card">
            <div class="admin-card-header">
                <span class="fw-bold text-dark"><i class="fa-solid fa-tag text-primary me-2"></i> Thông Tin Danh Mục</span>
            </div>
            <div class="p-4">
                <form action="${pageContext.request.contextPath}/admin-edit-category" method="post">
                    <input type="hidden" name="categoryId" value="${category != null ? category.categoryId : ''}">

                    <div class="mb-3">
                        <label for="name" class="form-label fw-bold small text-muted">TÊN DANH MỤC <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="name" name="name" value="${category.name}" placeholder="VD: Chăm sóc da mặt, Son môi..." required>
                    </div>

                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold small text-muted">MÔ TẢ CHI TIẾT</label>
                        <textarea class="form-control" id="description" name="description" rows="4" placeholder="Mô tả nhóm sản phẩm thuộc danh mục này...">${category.description}</textarea>
                    </div>

                    <!-- Actions -->
                    <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/admin-category" class="btn btn-light border px-4">Hủy bỏ</a>
                        <button type="submit" class="btn btn-primary px-4" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; font-weight: 600;">
                            <i class="fa fa-save me-1"></i> Lưu Danh Mục
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>
