
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="footer-section section bg-dark">

    <!--Footer Top start-->
    <div class="footer-top section pt-100 pt-lg-80 pt-md-70 pt-sm-60 pt-xs-50 pb-45 pb-lg-25 pb-md-15 pb-sm-5 pb-xs-0">
        <div class="container">
            <div class="row row-25">

                <!--Footer Widget start-->
                <div class="footer-widget col-lg-3 col-md-6 col-sm-6 col-12 mb-40 mb-xs-35">
                    <h4 class="title"><span class="text">About TheFace</span></h4>
                    <p>Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat</p>
                    <div class="footer-social">
                        <a href="#"><i class="fa fa-twitter"></i></a>
                        <a href="#"><i class="fa fa-facebook"></i></a>
                        <a href="#"><i class="fa fa-google-plus"></i></a>
                        <a href="#"><i class="fa fa-instagram"></i></a>
                        <a href="#"><i class="fa fa-pinterest-p"></i></a>
                        <a href="#"><i class="fa fa-vimeo"></i></a>
                    </div>
                </div>
                <!--Footer Widget end-->

                <!--Footer Widget start-->
                <div class="footer-widget col-lg-3 col-md-6 col-sm-6 col-12 mb-40 mb-xs-35">
                    <h4 class="title"><span class="text">Information</span></h4>
                    <ul class="ft-menu">
                        <li><a href="#">Returns</a></li>
                        <li><a href="#">Delivery</a></li>
                        <li><a href="#">Service</a></li>
                        <li><a href="#">Gift Cards</a></li>
                        <li><a href="#">Mobile</a></li>
                        <li><a href="#">Gift Cards</a></li>
                        <li><a href="#">Unsubscribe Notification</a></li>
                    </ul>
                </div>
                <!--Footer Widget end-->

                <!--Footer Widget start-->
                <div class="footer-widget col-lg-3 col-md-6 col-sm-6 col-12 mb-40 mb-xs-35">
                    <h4 class="title"><span class="text">Our Offers</span></h4>
                    <ul class="ft-menu">
                        <li><a href="#">New products</a></li>
                        <li><a href="#">Top sellers</a></li>
                        <li><a href="#">Specials</a></li>
                        <li><a href="#">Manufacturers</a></li>
                        <li><a href="#">Suppliers</a></li>
                        <li><a href="#">Specials</a></li>
                        <li><a href="#">Service</a></li>
                    </ul>
                </div>
                <!--Footer Widget end-->

                <!--Footer Widget start-->
                <div class="footer-widget col-lg-3 col-md-6 col-sm-6 col-12 mb-40 mb-xs-35">
                    <h4 class="title"><span class="text">Contact us</span></h4>
                    <ul class="address">
                        <li><i class="fa fa-home"></i><span>HH2 BacHa building, Tohuu Street Hanoi, Vietnam</span></li>
                        <li><i class="fa fa-phone"></i><span><a href="#">(08) 123 456 7890</a></span></li>
                        <li><i class="fa fa-envelope-o"></i><span><a href="#">yourmail@domain.com</a></span></li>
                    </ul>
                    <div class="payment-box mt-15 mb-15">
                        <a href="#"><img src="<c:url value='/template/web/images/payment.png'/>" alt=""></a>
                    </div>
                </div>
                <!--Footer Widget end-->
            </div>
        </div>
    </div>
    <!--Footer Top end-->

    <!--Footer bottom start-->
    <div class="footer-bottom section">
        <div class="container ft-border pt-40 pb-40 pt-xs-20 pb-xs-20">
            <div class="row justify-content-between align-items-center">
                <div class="col-lg-6 col-md-6 col-sm-8">
                    <div class="copyright text-left">
                        <p>Copyright &copy;2019 <a href="#">Theface</a>. All rights reserved.</p>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 col-sm-4">
                    <div class="footer-logo text-right">
                        <a href="<c:url value='/index.html'/>"><img src="<c:url value='/template/web/images/logofoo.png'/>" alt=""></a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!--Footer bottom end-->
</footer>

<!-- JS files with JSTL -->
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
    var bg = type === 'success' ? '#28a745' : (type === 'error' ? '#dc3545' : '#ff9800');
    var icon = type === 'success' ? 'fa-check-circle' : (type === 'error' ? 'fa-exclamation-circle' : 'fa-info-circle');
    var toast = document.createElement('div');
    toast.style.cssText = 'background: ' + bg + '; color: #fff; padding: 12px 20px; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.25); font-weight: 600; font-size: 14px; display: flex; align-items: center; gap: 10px; pointer-events: auto; opacity: 0; transform: translateY(-10px); transition: all 0.3s ease; max-width: 360px;';
    toast.innerHTML = '<i class="fa ' + icon + '" style="font-size: 18px;"></i><span>' + message + '</span>';
    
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
        }, 300);
    }, 3500);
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
    var isCurrentlyWishlisted = element && element.getAttribute('data-wishlisted') === 'true';
    var action = isCurrentlyWishlisted ? 'remove' : 'add';
    var xhr = new XMLHttpRequest();
    xhr.open('GET', ctx + '/wishlist?action=' + action + '&productId=' + encodeURIComponent(productId) + '&ajax=true', true);
    xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');
    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4) {
            if (xhr.status === 200) {
                try {
                    var res = JSON.parse(xhr.responseText);
                    if (res.success) {
                        var added = (res.action !== 'remove');
                        window.showAppToast(res.message || (added ? 'Đã thêm vào danh sách yêu thích!' : 'Đã xóa khỏi danh sách yêu thích!'), added ? 'success' : 'info');
                        if (element) {
                            element.setAttribute('data-wishlisted', added ? 'true' : 'false');
                            var icon = element.querySelector('i');
                            if (icon) {
                                icon.className = added ? 'fa fa-heart' : 'fa fa-heart-o';
                                icon.style.color = added ? '#e91e63' : '';
                            }
                            var labelSpan = element.querySelector('span');
                            if (labelSpan && element.classList.contains('wishlist-btn')) {
                                labelSpan.textContent = added ? 'Đã yêu thích' : 'Thêm vào yêu thích';
                            }
                        }
                    } else {
                        window.showAppToast(res.message || 'Không thể cập nhật danh sách yêu thích!', 'warning');
                    }
                } catch(e) {
                    window.showAppToast('Đã cập nhật danh sách yêu thích!', 'success');
                }
            } else if (xhr.status === 401) {
                window.showAppToast('Vui lòng đăng nhập để lưu sản phẩm yêu thích!', 'warning');
                setTimeout(function() {
                    window.location.href = ctx + '/login';
                }, 1500);
            } else {
                window.showAppToast('Có lỗi xảy ra, vui lòng thử lại sau!', 'error');
            }
        }
    };
    xhr.send();
    return false;
};
</script>
