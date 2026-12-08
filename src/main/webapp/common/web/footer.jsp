<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<footer class="tf-footer">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4">
                <h4>TheFace Cosmetics</h4>
                <p>Hệ thống mỹ phẩm chính hãng tích hợp trí tuệ nhân tạo AI giúp phân tích hồ sơ làn da, lọc thành phần kích ứng và đề xuất chu trình dưỡng da chuẩn khoa học cho riêng bạn.</p>
                <div style="display: flex; gap: 10px; margin-top: 16px;">
                    <a href="javascript:void(0);" onclick="if(window.openAIChat) window.openAIChat();" class="tf-btn-primary" style="height: 38px; padding: 0 16px; font-size: 13px;">
                        <i class="fa fa-comments"></i> Chat với Tư vấn viên AI
                    </a>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 col-6 mb-4">
                <h4>Khám phá</h4>
                <ul class="tf-footer-links">
                    <li><a href="<c:url value='/home'/>">Trang chủ</a></li>
                    <li><a href="<c:url value='/home#shop-products'/>">Sản phẩm mới</a></li>
                    <li><a href="<c:url value='/skin-profile'/>">Hồ sơ làn da AI</a></li>
                    <li><a href="<c:url value='/wishlist'/>">Danh sách yêu thích</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6 col-6 mb-4">
                <h4>Tài khoản &amp; Đơn hàng</h4>
                <ul class="tf-footer-links">
                    <li><a href="<c:url value='/cart'/>">Giỏ hàng của tôi</a></li>
                    <li><a href="<c:url value='/order'/>">Tra cứu đơn mua</a></li>
                    <li><a href="<c:url value='/login'/>">Đăng nhập / Đăng ký</a></li>
                    <li><a href="javascript:void(0);" onclick="if(window.openAIChat) window.openAIChat('Hướng dẫn tôi chọn sản phẩm phù hợp với làn da');">Hỗ trợ chọn mỹ phẩm</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6 mb-4">
                <h4>Thông tin liên hệ</h4>
                <ul class="tf-footer-links">
                    <li><i class="fa fa-map-marker mr-2" style="color: #f472b6;"></i> TP. Huế &amp; Đà Nẵng, Việt Nam</li>
                    <li><a href="tel:0868421280"><i class="fa fa-phone mr-2" style="color: #f472b6;"></i> 0868 421 280</a></li>
                    <li><a href="mailto:dadep@gmail.com"><i class="fa fa-envelope-o mr-2" style="color: #f472b6;"></i> dadep@gmail.com</a></li>
                    <li><i class="fa fa-clock-o mr-2" style="color: #f472b6;"></i> Hỗ trợ trực tuyến: 08:00 – 22:00</li>
                </ul>
            </div>
        </div>

        <div class="tf-footer-bottom">
            <span>&copy; 2026 <strong style="color: #fff;">TheFace Cosmetics</strong>. Mỹ phẩm chính hãng &amp; Tư vấn chăm sóc da AI.</span>
            <span>Thanh toán an toàn qua COD &amp; VietQR Napas 247</span>
        </div>
    </div>
</footer>

<!-- JS files -->
<script src="<c:url value='/template/web/js/popper.min.js'/>"></script>
<script src="<c:url value='/template/web/js/bootstrap.min.js'/>"></script>
<script src="<c:url value='/template/web/js/plugins.js'/>"></script>
<script src="<c:url value='/template/web/js/main.js'/>"></script>

<%@include file="/common/web/chatwidget.jsp"%>

<!-- Global App Toast Notification Container -->
<div id="app-toast-container" style="position: fixed; top: 25px; right: 25px; z-index: 999999; display: flex; flex-direction: column; gap: 10px; pointer-events: none;"></div>

<script>
window.showAppToast = function(message, type) {
    type = type || 'success';
    var bg = type === 'success' ? '#059669' : (type === 'error' ? '#dc2626' : '#d97706');
    var icon = type === 'success' ? 'fa-check-circle' : (type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle');
    var toast = document.createElement('div');
    toast.style.cssText = 'background: ' + bg + '; color: #fff; padding: 12px 18px; border-radius: 10px; box-shadow: 0 8px 24px rgba(17,24,39,0.22); font-weight: 600; font-size: 13.5px; display: flex; align-items: center; gap: 10px; pointer-events: auto; opacity: 0; transform: translateY(-10px); transition: all 0.25s ease; max-width: 360px;';
    toast.innerHTML = '<i class="fa ' + icon + '" style="font-size: 17px;"></i><span>' + message + '</span>';

    var container = document.getElementById('app-toast-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'app-toast-container';
        container.style.cssText = 'position: fixed; top: 25px; right: 25px; z-index: 999999; display: flex; flex-direction: column; gap: 10px; pointer-events: none;';
        document.body.appendChild(container);
    }
    container.appendChild(toast);

    setTimeout(function() {
        toast.style.opacity = '1';
        toast.style.transform = 'translateY(0)';
    }, 10);

    setTimeout(function() {
        toast.style.opacity = '0';
        toast.style.transform = 'translateY(-10px)';
        setTimeout(function() {
            if (toast.parentNode) toast.parentNode.removeChild(toast);
        }, 280);
    }, 3400);
};

window.updateHeaderCartBadge = function(count) {
    var badge = document.getElementById('header-cart-badge') || document.querySelector('.header-cart a span');
    if (!badge) return;
    var num = parseInt(count, 10) || 0;
    badge.textContent = num;
    badge.style.display = num > 0 ? 'inline-block' : 'none';
};

window.handleWishlistGlobal = function(event, element, productId) {
    if (event) {
        event.preventDefault();
        event.stopPropagation();
    }
    var ctx = '${pageContext.request.contextPath}';
    var xhr = new XMLHttpRequest();
    xhr.open('GET', ctx + '/wishlist?action=add&productId=' + encodeURIComponent(productId) + '&ajax=true', true);
    xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');
    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
            if (xhr.status === 200) {
                try {
                    var res = JSON.parse(xhr.responseText);
                    if (res.success) {
                        window.showAppToast(res.message || 'Đã thêm vào danh sách yêu thích!', 'success');
                        if (element) {
                            var icon = element.querySelector('i');
                            if (icon) {
                                icon.className = 'fa fa-heart';
                                icon.style.color = '#e91e63';
                            }
                            var labelSpan = element.querySelector('span');
                            if (labelSpan && (element.classList.contains('wishlist-btn') || element.classList.contains('tf-wish-full'))) {
                                labelSpan.textContent = 'Đã yêu thích';
                            }
                        }
                    } else {
                        window.showAppToast(res.message || 'Không thể thêm sản phẩm!', 'warning');
                    }
                } catch(e) {
                    window.showAppToast('Đã thêm vào danh sách yêu thích!', 'success');
                }
            } else if (xhr.status === 401) {
                window.showAppToast('Vui lòng đăng nhập để lưu sản phẩm yêu thích!', 'warning');
                setTimeout(function() {
                    window.location.href = ctx + '/login';
                }, 1400);
            } else {
                window.showAppToast('Có lỗi xảy ra, vui lòng thử lại sau!', 'error');
            }
        }
    };
    xhr.send();
    return false;
};
</script>
