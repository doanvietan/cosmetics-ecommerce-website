<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cart</title>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<div class="page-banner-section section bg-gray">
		<div class="container">
			<div class="row">
				<div class="col">
					<div class="page-banner text-center">
						<h1>Shopping Cart</h1>
						<ul class="page-breadcrumb">
							<li><a href="index.html">Home</a></li>
							<li>Cart</li>
						</ul>
					</div>

				</div>
			</div>
		</div>
	</div>
	<!--Cart section start-->
	<div class="cart-section section pt-40 pb-70">
		<div class="container" id="cart-content-wrapper">
			<c:choose>
				<c:when test="${not empty ProductInCart}">
					<div class="row">
						<div class="col-12">
							<div class="cart-table table-responsive mb-30" style="background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); overflow: hidden; border: 1px solid #ebebeb;">
								<table class="table mb-0" style="vertical-align: middle;">
									<thead style="background: #fafafa;">
										<tr>
											<th class="pro-thumbnail text-center" style="font-weight: 700; width: 120px;">Hình ảnh</th>
											<th class="pro-title" style="font-weight: 700;">Sản phẩm</th>
											<th class="pro-price text-center" style="font-weight: 700;">Đơn giá</th>
											<th class="pro-quantity text-center" style="font-weight: 700;">Số lượng</th>
											<th class="pro-subtotal text-center" style="font-weight: 700;">Thành tiền</th>
											<th class="pro-remove text-center" style="font-weight: 700;">Xóa</th>
										</tr>
									</thead>
									<tbody>
										<c:set var="totalAmount" value="0" />
										<c:forEach var="pic" items="${ProductInCart}">
											<c:set var="subtotal" value="${pic.product.productPrice * pic.cartQuantity}" />
											<c:set var="totalAmount" value="${totalAmount + subtotal}" />
											<tr style="border-bottom: 1px solid #f0f0f0; transition: all 0.3s ease;" id="cart-row-${pic.product.productId}">
												<td class="pro-thumbnail text-center" style="vertical-align: middle;">
													<a href="${pageContext.request.contextPath}/single-product?productId=${pic.product.productId}">
														<img src="${pageContext.request.contextPath}/template/web/images/products/${pic.product.productImage}"
															alt="${pic.product.productName}" style="width: 80px; height: 80px; object-fit: contain; border-radius: 8px; border: 1px solid #eee;">
													</a>
												</td>
												<td class="pro-title" style="vertical-align: middle;">
													<h6 style="margin-bottom: 0; font-weight: 600;">
														<a href="${pageContext.request.contextPath}/single-product?productId=${pic.product.productId}" style="color: #333;">
															${pic.product.productName}
														</a>
													</h6>
												</td>
												<td class="pro-price text-center" style="vertical-align: middle; color: #555; font-weight: 600;">
													<fmt:formatNumber value="${pic.product.productPrice}" pattern="#,###" /> VNĐ
												</td>
												<td class="pro-quantity text-center" style="vertical-align: middle;">
													<div style="display: inline-flex; align-items: center; border: 1px solid #ddd; border-radius: 20px; overflow: hidden; background: #fff;">
														<a href="javascript:void(0);" onclick="return handleCartQty(event, 'dec', ${pic.product.productId});" class="btn-cart-qty" style="padding: 5px 12px; color: #333; text-decoration: none; font-weight: 700; background: #f7f7f7; user-select: none;">-</a>
														<span class="cart-item-qty" style="min-width: 35px; text-align: center; font-weight: 600; font-size: 14px;">${pic.cartQuantity}</span>
														<a href="javascript:void(0);" onclick="return handleCartQty(event, 'inc', ${pic.product.productId});" class="btn-cart-qty" style="padding: 5px 12px; color: #333; text-decoration: none; font-weight: 700; background: #f7f7f7; user-select: none;">+</a>
													</div>
												</td>
												<td class="pro-subtotal text-center" style="vertical-align: middle; color: #e91e63; font-weight: 700; font-size: 15px;">
													<span class="cart-item-subtotal"><fmt:formatNumber value="${subtotal}" pattern="#,###" /> VNĐ</span>
												</td>
												<td class="pro-remove text-center" style="vertical-align: middle;">
													<a href="javascript:void(0);" 
														onclick="return handleCartDelete(event, ${pic.product.productId});"
														class="btn-cart-remove"
														style="color: #999; font-size: 18px; transition: color 0.2s;" 
														onmouseover="this.style.color='#e91e63'" 
														onmouseout="this.style.color='#999'" 
														title="Xóa sản phẩm">
														<i class="fa fa-trash-o"></i>
													</a>
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</div>

						<!-- Cart Summary Card -->
						<div class="col-lg-5 ml-auto col-md-7 col-12">
							<div class="cart-summary p-4" style="background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #ebebeb;">
								<h4 style="font-weight: 700; margin-bottom: 20px; border-bottom: 2px solid #f0f0f0; padding-bottom: 10px;">Tổng Đơn Hàng</h4>
								<div class="d-flex justify-content-between mb-2">
									<span class="text-muted">Tạm tính:</span>
									<span style="font-weight: 600;" id="cart-summary-subtotal"><fmt:formatNumber value="${totalAmount}" pattern="#,###" /> VNĐ</span>
								</div>
								<div class="d-flex justify-content-between mb-3">
									<span class="text-muted">Phí vận chuyển:</span>
									<span class="text-success font-weight-bold">Miễn phí</span>
								</div>
								<div class="d-flex justify-content-between pt-3 border-top mb-4">
									<span style="font-weight: 700; font-size: 16px;">Tổng cộng:</span>
									<span style="font-weight: 800; font-size: 20px; color: #e91e63;" id="cart-summary-total">
										<fmt:formatNumber value="${totalAmount}" pattern="#,###" /> VNĐ
									</span>
								</div>
								<div class="cart-summary-button">
									<a class="btn" href="checkout" style="background: #e91e63; color: #fff; border: none; border-radius: 8px; width: 100%; padding: 12px; font-weight: 700; box-shadow: 0 4px 12px rgba(233,30,99,0.3); text-align: center; display: block;">
										Tiến hành thanh toán <i class="fa fa-arrow-right ml-1"></i>
									</a>
								</div>
							</div>
						</div>
					</div>
				</c:when>
				<c:otherwise>
					<div class="row">
						<div class="col-12 text-center py-5" style="background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #ebebeb;">
							<div style="font-size: 60px; color: #ddd; margin-bottom: 20px;">
								<i class="fa fa-shopping-basket"></i>
							</div>
							<h3 style="font-weight: 700; margin-bottom: 10px;">Giỏ hàng của bạn đang trống</h3>
							<p class="text-muted mb-4">Hãy khám phá thêm hàng ngàn sản phẩm làm đẹp chính hãng và nhận tư vấn từ AI!</p>
							<a href="${pageContext.request.contextPath}/home" class="btn" style="background: #e91e63; color: #fff; padding: 12px 30px; border-radius: 8px; font-weight: 600;">
								<i class="fa fa-shopping-bag mr-2"></i> Mua sắm ngay
							</a>
						</div>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</div>
	<!--Cart section end-->

	<script>
	function formatVND(amount) {
		return new Intl.NumberFormat('vi-VN').format(amount) + ' VNĐ';
	}

	function renderEmptyCart() {
		var emptyHtml = '<div class="row">' +
			'<div class="col-12 text-center py-5" style="background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #ebebeb;">' +
				'<div style="font-size: 60px; color: #ddd; margin-bottom: 20px;">' +
					'<i class="fa fa-shopping-basket"></i>' +
				'</div>' +
				'<h3 style="font-weight: 700; margin-bottom: 10px;">Giỏ hàng của bạn đang trống</h3>' +
				'<p class="text-muted mb-4">Hãy khám phá thêm hàng ngàn sản phẩm làm đẹp chính hãng và nhận tư vấn từ AI!</p>' +
				'<a href="${pageContext.request.contextPath}/home" class="btn" style="background: #e91e63; color: #fff; padding: 12px 30px; border-radius: 8px; font-weight: 600;">' +
					'<i class="fa fa-shopping-bag mr-2"></i> Mua sắm ngay' +
				'</a>' +
			'</div>' +
		'</div>';
		var wrapper = document.getElementById('cart-content-wrapper');
		if (wrapper) wrapper.innerHTML = emptyHtml;
	}

	var isCartUpdating = false;

	function executeCartAction(action, productId) {
		if (isCartUpdating) return false;
		isCartUpdating = true;

		var row = document.getElementById('cart-row-' + productId);
		if (row) row.style.opacity = '0.5';

		var xhr = new XMLHttpRequest();
		var url = '${pageContext.request.contextPath}/cart?action=' + encodeURIComponent(action) + 
		          '&productId=' + encodeURIComponent(productId) + 
		          '&ajax=true';

		xhr.open('GET', url, true);
		xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

		xhr.onreadystatechange = function() {
			if (xhr.readyState === 4) {
				isCartUpdating = false;
				if (row) row.style.opacity = '1';

				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (res.isEmpty) {
								renderEmptyCart();
							} else if (res.isDeleted) {
								if (row && row.parentNode) {
									row.parentNode.removeChild(row);
								}
								var subEl = document.getElementById('cart-summary-subtotal');
								var totEl = document.getElementById('cart-summary-total');
								if (subEl) subEl.textContent = formatVND(res.totalAmount);
								if (totEl) totEl.textContent = formatVND(res.totalAmount);
								if (window.showAppToast) {
									window.showAppToast('Đã xóa sản phẩm khỏi giỏ hàng!', 'info');
								}
							} else {
								if (row) {
									var qtyEl = row.querySelector('.cart-item-qty');
									var subtotalEl = row.querySelector('.cart-item-subtotal');
									if (qtyEl) qtyEl.textContent = res.quantity;
									if (subtotalEl) subtotalEl.textContent = formatVND(res.subtotal);
								}
								var subEl = document.getElementById('cart-summary-subtotal');
								var totEl = document.getElementById('cart-summary-total');
								if (subEl) subEl.textContent = formatVND(res.totalAmount);
								if (totEl) totEl.textContent = formatVND(res.totalAmount);
							}

							if (typeof res.totalItems !== 'undefined') {
								if (window.updateHeaderCartBadge) {
									window.updateHeaderCartBadge(res.totalItems);
								} else {
									var badge = document.querySelector('.header-cart a span');
									if (badge) {
										badge.textContent = res.totalItems;
										badge.style.display = res.totalItems > 0 ? 'inline-block' : 'none';
									}
								}
							}
						} else {
							if (window.showAppToast) {
								window.showAppToast(res.message || 'Có lỗi xảy ra, vui lòng thử lại!', 'warning');
							}
						}
					} catch(e) {
						console.error(e);
					}
				} else if (xhr.status === 401) {
					if (window.showAppToast) {
						window.showAppToast('Vui lòng đăng nhập!', 'warning');
					}
					setTimeout(function() {
						window.location.href = '${pageContext.request.contextPath}/login';
					}, 1500);
				} else {
					if (window.showAppToast) {
						window.showAppToast('Không thể kết nối đến máy chủ. Vui lòng thử lại!', 'error');
					}
				}
			}
		};
		xhr.send();
		return false;
	}

	function handleCartQty(e, action, productId) {
		if (e) {
			e.preventDefault();
			e.stopPropagation();
		}
		return executeCartAction(action, productId);
	}

	function handleCartDelete(e, productId) {
		if (e) {
			e.preventDefault();
			e.stopPropagation();
		}
		if (confirm('Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng?')) {
			return executeCartAction('delete', productId);
		}
		return false;
	}
	</script>

	<!--Brand section start-->
	<div
		class="brand-section section border-top pt-90 pt-lg-70 pt-md-65 pt-sm-55 pt-xs-40 pb-100 pb-lg-80 pb-md-70 pb-sm-60 pb-xs-50">
		<div class="container">
			<div class="row">

				<!--Brand Slider start-->
				<div class="tf-element-carousel section"
					data-slick-options='{
                "slidesToShow": 5,
                "slidesToScroll": 1,
                "infinite": true,
                "arrows": false,
                "autoplay": true
                }'
					data-slick-responsive='[
                {"breakpoint":1199, "settings": {
                "slidesToShow": 4
                }},
                {"breakpoint":992, "settings": {
                "slidesToShow": 4
                }},
                {"breakpoint":768, "settings": {
                "slidesToShow": 3
                }},
                {"breakpoint":576, "settings": {
                "slidesToShow": 1
                }}
                ]'>
					<div class="brand col">
						<a href="#"><img src="assets/images/brands/brand-1.png" alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img src="assets/images/brands/brand-2.png" alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img src="assets/images/brands/brand-3.png" alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img src="assets/images/brands/brand-4.png" alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img src="assets/images/brands/brand-5.png" alt=""></a>
					</div>
				</div>
				<!--Brand Slider end-->

			</div>
		</div>
	</div>
	<!--Brand section end-->

	<%@include file="/common/web/footer.jsp"%>
</body>
</html>