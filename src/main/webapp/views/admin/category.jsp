<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<jsp:include page="/common/admin/header.jsp">
    <jsp:param name="title" value="Quản Lý Danh Mục - TheFace Admin" />
</jsp:include>

<!-- Header & Actions -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
    <div>
        <h3 class="fw-bold mb-1" style="color: #2c3e50;">Quản Lý Danh Mục</h3>
        <p class="text-muted mb-0" style="font-size: 14px;">Phân loại các dòng sản phẩm mỹ phẩm trên hệ thống</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin-edit-category?action=add" class="btn btn-primary d-inline-flex align-items-center gap-2 px-3 py-2" style="background: linear-gradient(135deg, #e91e63, #ff4081); border: none; border-radius: 8px; font-weight: 600; box-shadow: 0 4px 12px rgba(233,30,99,0.3);">
        <i class="fa fa-plus"></i> Thêm Danh Mục Mới
    </a>
</div>

<!-- Category Table -->
<div class="admin-card">
    <div class="admin-card-header">
        <span class="fw-bold text-dark"><i class="fa-solid fa-tags text-primary me-2"></i> Danh Sách Danh Mục Sản Phẩm</span>
        <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3 py-1">Tổng cộng: ${Category.size()} danh mục</span>
    </div>
    <div class="table-responsive">
        <table class="table admin-table mb-0">
            <thead>
                <tr>
                    <th style="width: 80px;">Mã</th>
                    <th style="width: 250px;">Tên Danh Mục</th>
                    <th>Mô Tả Chi Tiết</th>
                    <th class="text-end" style="width: 140px;">Thao Tác</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty Category}">
                        <c:forEach var="cat" items="${Category}">
                            <tr>
                                <td class="fw-bold text-muted">#${cat.categoryId}</td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div style="width: 34px; height: 34px; border-radius: 8px; background: rgba(233,30,99,0.1); color: #e91e63; display: flex; align-items: center; justify-content: center; font-weight: 700;">
                                            <i class="fa-solid fa-tag" style="font-size: 14px;"></i>
                                        </div>
                                        <span class="fw-bold text-dark" style="font-size: 14.5px;">${cat.name}</span>
                                    </div>
                                </td>
                                <td>
                                    <span class="text-muted">${cat.description != null ? cat.description : 'Chưa có mô tả'}</span>
                                </td>
                                <td class="text-end">
                                    <div class="btn-group btn-group-sm">
                                        <a href="${pageContext.request.contextPath}/admin-edit-category?action=edit&categoryId=${cat.categoryId}" class="btn btn-outline-warning" title="Chỉnh sửa">
                                            <i class="fa fa-pen-to-square"></i> Sửa
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin-edit-category?action=delete&categoryId=${cat.categoryId}" 
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục \'${cat.name}\'? Các sản phẩm thuộc danh mục này có thể bị ảnh hưởng.');" 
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
                            <td colspan="4" class="text-center py-5 text-muted">
                                <i class="fa fa-tags fa-3x mb-3 text-secondary opacity-50 d-block"></i>
                                Chưa có danh mục nào trong hệ thống!
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/common/admin/footer.jsp" %>