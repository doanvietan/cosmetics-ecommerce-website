<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="Quản Lý Người Dùng - TheFace Admin" />
</jsp:include>

<!-- Header & Actions -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
    <div>
        <h3 class="fw-bold mb-1" style="color: #2c3e50;">Quản Lý Người Dùng</h3>
        <p class="text-muted mb-0" style="font-size: 14px;">Quản lý danh sách tài khoản khách hàng và quản trị viên</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin-edit-user?action=add" class="btn btn-primary d-inline-flex align-items-center gap-2 px-3 py-2" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; border-radius: 8px; font-weight: 600; box-shadow: 0 4px 12px rgba(233,30,99,0.3);">
        <i class="fa fa-user-plus"></i> Thêm Người Dùng Mới
    </a>
</div>

<!-- Search Bar -->
<div class="admin-card mb-4 p-3">
    <form action="${pageContext.request.contextPath}/admin-user" method="get" class="row g-2 align-items-center">
        <div class="col-md-9">
            <div class="input-group">
                <span class="input-group-text bg-white border-end-0 text-muted"><i class="fa fa-search"></i></span>
                <input type="text" name="keyword" value="${keyword}" class="form-control border-start-0 ps-0" placeholder="Tìm theo tên đăng nhập, email, số điện thoại..." style="font-size: 14px;">
            </div>
        </div>
        <div class="col-md-3 d-flex gap-2">
            <button type="submit" class="btn btn-dark flex-fill" style="font-size: 14px; font-weight: 600;">
                <i class="fa fa-filter me-1"></i> Tìm Kiếm
            </button>
            <c:if test="${not empty keyword}">
                <a href="${pageContext.request.contextPath}/admin-user" class="btn btn-outline-secondary" style="font-size: 14px;">
                    <i class="fa fa-rotate-left"></i>
                </a>
            </c:if>
        </div>
    </form>
</div>

<!-- Users Table -->
<div class="admin-card">
    <div class="admin-card-header">
        <span class="fw-bold text-dark"><i class="fa-solid fa-users text-primary me-2"></i> Danh Sách Tài Khoản</span>
        <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3 py-1">Tổng cộng: ${UserList.size()} người dùng</span>
    </div>
    <div class="table-responsive">
        <table class="table admin-table mb-0">
            <thead>
                <tr>
                    <th style="width: 70px;">ID</th>
                    <th>Tài Khoản</th>
                    <th>Email</th>
                    <th>Số Điện Thoại</th>
                    <th>Địa Chỉ</th>
                    <th>Vai Trò</th>
                    <th class="text-end" style="width: 140px;">Thao Tác</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty UserList}">
                        <c:forEach var="user" items="${UserList}">
                            <tr>
                                <td class="fw-bold text-muted">#${user.userId}</td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div style="width: 36px; height: 36px; border-radius: 50%; background: ${user.role eq 'admin' ? 'linear-gradient(135deg, #e91e63, #ff4081)' : '#6c757d'}; color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 14px;">
                                            ${user.userName.substring(0, 1).toUpperCase()}
                                        </div>
                                        <div>
                                            <span class="fw-bold text-dark">${user.userName}</span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="text-muted"><i class="fa fa-envelope me-1 text-secondary" style="font-size: 12px;"></i> ${user.email}</span>
                                </td>
                                <td>
                                    <span class="text-muted">${user.phoneNumber != null ? user.phoneNumber : '-'}</span>
                                </td>
                                <td>
                                    <span class="text-muted small">${user.address != null ? user.address : '-'}</span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.role eq 'admin'}">
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2 py-1 rounded-pill">
                                                <i class="fa fa-shield-halved me-1"></i> Admin
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary-subtle text-secondary border border-secondary-subtle px-2 py-1 rounded-pill">
                                                <i class="fa fa-user me-1"></i> User
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-end">
                                    <div class="btn-group btn-group-sm">
                                        <a href="${pageContext.request.contextPath}/admin-edit-user?action=edit&userId=${user.userId}" class="btn btn-outline-warning" title="Chỉnh sửa">
                                            <i class="fa fa-pen-to-square"></i> Sửa
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin-user?action=delete&userId=${user.userId}" 
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản \'${user.userName}\'?');" 
                                           class="btn btn-outline-danger" title="Xóa">
                                            <i class="fa fa-trash-can"></i> Xóa
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted">
                                <i class="fa fa-users fa-3x mb-3 text-secondary opacity-50 d-block"></i>
                                Không tìm thấy người dùng nào phù hợp!
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>