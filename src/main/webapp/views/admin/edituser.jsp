<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="${not empty user ? 'Chỉnh Sửa Người Dùng' : 'Thêm Mới Người Dùng'} - TheFace Admin" />
</jsp:include>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <!-- Breadcrumb / Header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <a href="${pageContext.request.contextPath}/admin-user" class="text-decoration-none text-muted small">
                    <i class="fa fa-arrow-left me-1"></i> Quay lại danh sách người dùng
                </a>
                <h3 class="fw-bold mt-1" style="color: #2c3e50;">
                    ${not empty user ? 'Chỉnh Sửa Tài Khoản' : 'Thêm Mới Tài Khoản'}
                </h3>
            </div>
            <c:if test="${not empty user}">
                <span class="badge bg-info-subtle text-info border border-info-subtle px-3 py-2 rounded-pill">
                    Mã người dùng: #${user.userId}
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
                <span class="fw-bold text-dark"><i class="fa-solid fa-user-pen text-primary me-2"></i> Thông Tin Tài Khoản</span>
            </div>
            <div class="p-4">
                <form action="${pageContext.request.contextPath}/admin-edit-user" method="post">
                    <input type="hidden" name="userId" value="${user != null ? user.userId : ''}">

                    <div class="row g-3">
                        <!-- Tên đăng nhập -->
                        <div class="col-md-6">
                            <label for="userName" class="form-label fw-bold small text-muted">TÊN ĐĂNG NHẬP <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="userName" name="userName" value="${user.userName}" placeholder="Nhập tên đăng nhập..." required>
                        </div>

                        <!-- Email -->
                        <div class="col-md-6">
                            <label for="email" class="form-label fw-bold small text-muted">ĐỊA CHỈ EMAIL <span class="text-danger">*</span></label>
                            <input type="email" class="form-control" id="email" name="email" value="${user.email}" placeholder="example@email.com" required>
                        </div>

                        <!-- Mật khẩu -->
                        <div class="col-md-6">
                            <label for="passWord" class="form-label fw-bold small text-muted">MẬT KHẨU ${empty user ? '<span class="text-danger">*</span>' : ''}</label>
                            <input type="password" class="form-control" id="passWord" name="passWord" placeholder="${not empty user ? 'Để trống nếu không muốn đổi mật khẩu' : 'Nhập mật khẩu (mặc định: 123456)'}" ${empty user ? 'required' : ''}>
                        </div>

                        <!-- Vai trò -->
                        <div class="col-md-6">
                            <label for="role" class="form-label fw-bold small text-muted">VAI TRÒ / QUYỀN <span class="text-danger">*</span></label>
                            <select class="form-select" id="role" name="role" required>
                                <option value="user" ${user != null && user.role eq 'user' ? 'selected' : ''}>User (Khách hàng thông thường)</option>
                                <option value="admin" ${user != null && user.role eq 'admin' ? 'selected' : ''}>Admin (Quản trị viên toàn quyền)</option>
                            </select>
                        </div>

                        <!-- Số điện thoại -->
                        <div class="col-md-6">
                            <label for="phoneNumber" class="form-label fw-bold small text-muted">SỐ ĐIỆN THOẠI</label>
                            <input type="text" class="form-control" id="phoneNumber" name="phoneNumber" value="${user.phoneNumber}" placeholder="VD: 0912345678">
                        </div>

                        <!-- Địa chỉ -->
                        <div class="col-md-6">
                            <label for="address" class="form-label fw-bold small text-muted">ĐỊA CHỈ GIAO HÀNG</label>
                            <input type="text" class="form-control" id="address" name="address" value="${user.address}" placeholder="Số nhà, đường, quận/huyện, tỉnh/thành phố...">
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/admin-user" class="btn btn-light border px-4">Hủy bỏ</a>
                        <button type="submit" class="btn btn-primary px-4" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; font-weight: 600;">
                            <i class="fa fa-save me-1"></i> Lưu Người Dùng
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>
