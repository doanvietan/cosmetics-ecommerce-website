<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Yêu Thích - TheFace Cosmetics</title>
</head>
<body>
    <%@include file="/common/web/header.jsp"%>

    <div class="page-banner-section section bg-gray">
        <div class="container">
            <div class="row">
                <div class="col">
                    <div class="page-banner text-center">
                        <h1 style="margin: 0 !important;">Danh Sách Yêu Thích</h1>
                        <ul class="page-breadcrumb">
                            <li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                            <li>Yêu thích</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Wishlist section start -->
    <div class="cart-section section pt-50 pb-50">
        <div class="container">
            <div class="row">
                <div class="col-12" id="wishlist-container">
                    <c:choose>
                        <c:when test="${not empty wishlistProducts}">
                            <div class="cart-table table-responsive mb-30">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th class="pro-thumbnail">Hình ảnh</th>
                                            <th class="pro-title">Tên sản phẩm</th>
                                            <th class="pro-price">Đơn giá</th>
                                            <th class="pro-subtotal">Thao tác</th>
                                            <th class="pro-remove">Xóa</th>
                                        </tr>
                                    </thead>
                                    <tbody id="wishlist-tbody">
                                        <c:forEach var="prod" items="${wishlistProducts}">
                                            <tr id="wishlist-row-${prod.productId}" style="transition: all 0.3s ease;">
                                                <td class="pro-thumbnail">
                                                    <a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}">
                                                        <img src="${pageContext.request.contextPath}/template/web/images/products/${prod.productImage}"
                                                             alt="${prod.productName}" style="max-width: 80px; border-radius: 6px;">
                                                    </a>
                                                </td>
                                                <td class="pro-title">
                                                    <a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}">
                                                        <strong>${prod.productName}</strong>
                                                    </a>
                                                    <c:if test="${not empty prod.productBrand}">
                                                        <div class="text-muted small">${prod.productBrand}</div>
                                                    </c:if>
                                                </td>
                                                <td class="pro-price">
                                                    <span class="text-danger font-weight-bold">
                                                        <fmt:formatNumber value="${prod.productPrice}" pattern="#,###" /> VNĐ
                                                    </span>
                                                </td>
                                                <td class="pro-subtotal">
                                                    <a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}" 
                                                       class="btn btn-sm" style="background: #c8a27a; color: #fff; border-radius: 12px; font-weight: 700; padding: 7px 18px; border: none; box-shadow: 0 2px 6px rgba(200,162,122,0.3);">
                                                        CHI TIẾT
                                                    </a>
                                                </td>
                                                <td class="pro-remove">
                                                    <a href="javascript:void(0);"
                                                       onclick="return handleWishlistPageRemove(event, ${prod.productId});"
                                                       class="text-danger" style="font-size: 18px;" title="Xóa">
                                                        <i class="fa fa-trash-o"></i>
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fa fa-heart-o text-muted mb-3" style="font-size: 64px;"></i>
                                <h4>Danh sách yêu thích của bạn đang trống</h4>
                                <p class="text-muted">Hãy chọn những món mỹ phẩm bạn yêu thích để dễ dàng theo dõi và mua sắm sau nhé!</p>
                                <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3"
                                   style="background-color: #e83a6f; border-color: #e83a6f; border-radius: 25px; padding: 10px 25px;">
                                    Tiếp tục mua sắm
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
    <!-- Wishlist section end -->

    <script>
    function renderEmptyWishlist() {
        var emptyHtml = '<div class="text-center py-5">' +
            '<i class="fa fa-heart-o text-muted mb-3" style="font-size: 64px;"></i>' +
            '<h4>Danh sách yêu thích của bạn đang trống</h4>' +
            '<p class="text-muted">Hãy chọn những món mỹ phẩm bạn yêu thích để dễ dàng theo dõi và mua sắm sau nhé!</p>' +
            '<a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3" ' +
               'style="background-color: #e83a6f; border-color: #e83a6f; border-radius: 25px; padding: 10px 25px;">' +
                'Tiếp tục mua sắm' +
            '</a>' +
        '</div>';
        var container = document.getElementById('wishlist-container');
        if (container) container.innerHTML = emptyHtml;
    }

    function handleWishlistPageRemove(e, productId) {
        if (e) {
            e.preventDefault();
            e.stopPropagation();
        }
        if (!confirm('Bạn có chắc chắn muốn bỏ sản phẩm này khỏi danh sách yêu thích?')) {
            return false;
        }

        var row = document.getElementById('wishlist-row-' + productId);
        if (row) row.style.opacity = '0.5';

        var xhr = new XMLHttpRequest();
        xhr.open('GET', '${pageContext.request.contextPath}/wishlist?action=remove&productId=' + encodeURIComponent(productId) + '&ajax=true', true);
        xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (row) row.style.opacity = '1';
                if (xhr.status === 200) {
                    try {
                        var res = JSON.parse(xhr.responseText);
                        if (res.success) {
                            if (row && row.parentNode) {
                                row.parentNode.removeChild(row);
                            }
                            var tbody = document.getElementById('wishlist-tbody');
                            if (!tbody || tbody.children.length === 0) {
                                renderEmptyWishlist();
                            }
                            if (window.showAppToast) {
                                window.showAppToast('Đã xóa khỏi danh sách yêu thích!', 'info');
                            }
                        } else {
                            if (window.showAppToast) {
                                window.showAppToast(res.message || 'Không thể xóa!', 'warning');
                            }
                        }
                    } catch(err) {
                        console.error(err);
                    }
                } else {
                    if (window.showAppToast) {
                        window.showAppToast('Có lỗi xảy ra, vui lòng thử lại!', 'error');
                    }
                }
            }
        };
        xhr.send();
        return false;
    }
    </script>

    <%@include file="/common/web/footer.jsp"%>
</body>
</html>
