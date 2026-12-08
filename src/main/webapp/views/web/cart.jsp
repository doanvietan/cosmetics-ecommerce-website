<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Giỏ Hàng Của Bạn - TheFace Cosmetics</title>
<style>
.ct-qty-ctrl {
	display: inline-flex;
	align-items: center;
	border: 1.5px solid var(--tf-border-strong);
	border-radius: 10px;
	overflow: hidden;
	background: #fff;
}
.ct-qty-btn {
	width: 34px;
	height: 34px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	color: var(--tf-ink) !important;
	background: #f9fafb;
	font-weight: 700;
	font-size: 15px;
	text-decoration: none !important;
	user-select: none;
	transition: background 0.15s ease, color 0.15s ease;
}
.ct-qty-btn:hover {
	background: var(--tf-primary-soft);
	color: var(--tf-primary) !important;
}
.ct-qty-val {
	min-width: 38px;
	text-align: center;
	font-weight: 700;
	font-size: 14px;
	color: var(--tf-ink);
}
.ct-remove-btn {
	width: 36px;
	height: 36px;
	border-radius: 8px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	color: var(--tf-muted) !important;
	text-decoration: none !important;
	transition: background 0.18s ease, color 0.18s ease;
}
.ct-remove-btn:hover {
	background: var(--tf-danger-soft);
	color: var(--tf-danger) !important;
}
.ct-summary-sticky {
	position: sticky;
	top: 100px;
	padding: 24px;
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="tf-page">
		<div class="container">
			<div class="tf-page-head">
				<div>
					<h1>Giỏ hàng của bạn</h1>
					<p>Kiểm tra lại danh sách sản phẩm trước khi tiến hành đặt hàng.</p>
				</div>
				<ul class="tf-breadcrumb">
					<li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
					<li>/</li>
					<li>Giỏ hàng</li>
				</ul>
			</div>

			<div id="cart-content-wrapper">
				<c:choose>
					<c:when test="${not empty ProductInCart}">
						<div class="row">
							<div class="col-lg-8 mb-4 mb-lg-0">
								<div class="tf-card" style="overflow: hidden;">
									<div class="table-responsive">
										<table class="tf-table">
											<thead>
												<tr>
													<th style="width: 96px;" class="text-center">Sản phẩm</th>
													<th>Thông tin</th>
													<th class="text-center">Đơn giá</th>
													<th class="text-center">Số lượng</th>
													<th class="text-right">Thành tiền</th>
													<th class="text-center" style="width: 64px;">Xóa</th>
												</tr>
											</thead>
											<tbody>
												<c:set var="totalAmount" value="0" />
												<c:forEach var="pic" items="${ProductInCart}">
													<c:set var="subtotal" value="${pic.product.productPrice * pic.cartQuantity}" />
													<c:set var="totalAmount" value="${totalAmount + subtotal}" />
													<tr id="cart-row-${pic.product.productId}" style="transition: opacity 0.25s ease;">
														<td class="text-center">
															<a href="${pageContext.request.contextPath}/single-product?productId=${pic.product.productId}">
																<img src="${pageContext.request.contextPath}/template/web/images/products/${pic.product.productImage}"
																	alt="<c:out value='${pic.product.productName}'/>"
																	style="width: 68px; height: 68px; object-fit: contain; border-radius: 10px; border: 1px solid var(--tf-border); background: #fafafa; padding: 3px;">
															</a>
														</td>
														<td>
															<a href="${pageContext.request.contextPath}/single-product?productId=${pic.product.productId}"
															   style="font-weight: 700; color: var(--tf-ink); text-decoration: none; line-height: 1.4; display: block;">
																<c:out value="${pic.product.productName}" />
															</a>
														</td>
														<td class="text-center" style="color: var(--tf-ink-2); font-weight: 600; white-space: nowrap;">
															<fmt:formatNumber value="${pic.product.productPrice}" pattern="#,###" /> VNĐ
														</td>
														<td class="text-center">
															<div class="ct-qty-ctrl">
																<a href="javascript:void(0);" onclick="return handleCartQty(event, 'dec', ${pic.product.productId});" class="ct-qty-btn" aria-label="Giảm số lượng">−</a>
																<span class="ct-qty-val cart-item-qty">${pic.cartQuantity}</span>
																<a href="javascript:void(0);" onclick="return handleCartQty(event, 'inc', ${pic.product.productId});" class="ct-qty-btn" aria-label="Tăng số lượng">+</a>
															</div>
														</td>
														<td class="text-right" style="color: var(--tf-primary); font-weight: 800; white-space: nowrap;">
															<span class="cart-item-subtotal"><fmt:formatNumber value="${subtotal}" pattern="#,###" /> VNĐ</span>
														</td>
														<td class="text-center">
															<a href="javascript:void(0);"
															   onclick="return handleCartDelete(event, ${pic.product.productId});"
															   class="ct-remove-btn" title="Xóa sản phẩm" aria-label="Xóa sản phẩm">
																<i class="fa fa-trash-o" style="font-size: 17px;"></i>
															</a>
														</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</div>
								</div>
							</div>

							<div class="col-lg-4">
								<aside class="tf-card ct-summary-sticky">
									<h2 style="font-size: 17.5px; font-weight: 700; margin: 0 0 18px 0; padding-bottom: 14px; border-bottom: 1px solid var(--tf-border);">
										Tóm tắt đơn hàng
									</h2>
									<div class="d-flex justify-content-between mb-2" style="font-size: 14px;">
										<span style="color: var(--tf-muted);">Tạm tính</span>
										<strong id="cart-summary-subtotal"><fmt:formatNumber value="${totalAmount}" pattern="#,###" /> VNĐ</strong>
									</div>
									<div class="d-flex justify-content-between mb-3" style="font-size: 14px;">
										<span style="color: var(--tf-muted);">Phí vận chuyển</span>
										<strong style="color: var(--tf-success);">Miễn phí</strong>
									</div>
									<div class="d-flex justify-content-between align-items-baseline pt-3 border-top mb-4">
										<span style="font-weight: 700; font-size: 15.5px;">Tổng cộng</span>
										<span style="font-weight: 800; font-size: 22px; color: var(--tf-primary);" id="cart-summary-total">
											<fmt:formatNumber value="${totalAmount}" pattern="#,###" /> VNĐ
										</span>
									</div>
									<a class="tf-btn-primary" href="${pageContext.request.contextPath}/checkout" style="width: 100%; height: 46px;">
										<span>Tiến hành thanh toán</span>
										<i class="fa fa-arrow-right"></i>
									</a>
									<a class="tf-btn-outline mt-2" href="${pageContext.request.contextPath}/home#shop-products" style="width: 100%;">
										Tiếp tục chọn sản phẩm
									</a>
								</aside>
							</div>
						</div>
					</c:when>
					<c:otherwise>
						<div class="tf-card tf-empty">
							<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-shopping-basket"></i></div>
							<h3>Giỏ hàng của bạn đang trống</h3>
							<p>Hãy khám phá các dòng mỹ phẩm chính hãng và nhận gợi ý chăm sóc da cá nhân hóa từ AI.</p>
							<a href="${pageContext.request.contextPath}/home" class="tf-btn-primary">
								<i class="fa fa-shopping-bag"></i> Khám phá sản phẩm
							</a>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</main>

	<script>
	function formatVND(amount) {
		return new Intl.NumberFormat('vi-VN').format(amount) + ' VNĐ';
	}

	function renderEmptyCart() {
		var wrapper = document.getElementById('cart-content-wrapper');
		if (!wrapper) return;
		wrapper.innerHTML =
			'<div class="tf-card tf-empty">' +
				'<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-shopping-basket"></i></div>' +
				'<h3>Giỏ hàng của bạn đang trống</h3>' +
				'<p>Hãy khám phá các dòng mỹ phẩm chính hãng và nhận gợi ý chăm sóc da cá nhân hóa từ AI.</p>' +
				'<a href="${pageContext.request.contextPath}/home" class="tf-btn-primary"><i class="fa fa-shopping-bag"></i> Khám phá sản phẩm</a>' +
			'</div>';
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
								if (row && row.parentNode) row.parentNode.removeChild(row);
								var subEl = document.getElementById('cart-summary-subtotal');
								var totEl = document.getElementById('cart-summary-total');
								if (subEl) subEl.textContent = formatVND(res.totalAmount);
								if (totEl) totEl.textContent = formatVND(res.totalAmount);
								if (window.showAppToast) window.showAppToast('Đã xóa sản phẩm khỏi giỏ hàng!', 'info');
							} else {
								if (row) {
									var qtyEl = row.querySelector('.cart-item-qty');
									var subtotalEl = row.querySelector('.cart-item-subtotal');
									if (qtyEl) qtyEl.textContent = res.quantity;
									if (subtotalEl) subtotalEl.textContent = formatVND(res.subtotal);
								}
								var subEl2 = document.getElementById('cart-summary-subtotal');
								var totEl2 = document.getElementById('cart-summary-total');
								if (subEl2) subEl2.textContent = formatVND(res.totalAmount);
								if (totEl2) totEl2.textContent = formatVND(res.totalAmount);
							}

							if (typeof res.totalItems !== 'undefined' && window.updateHeaderCartBadge) {
								window.updateHeaderCartBadge(res.totalItems);
							}
						} else if (window.showAppToast) {
							window.showAppToast(res.message || 'Có lỗi xảy ra, vui lòng thử lại!', 'warning');
						}
					} catch(err) {
						console.error(err);
					}
				} else if (xhr.status === 401) {
					window.location.href = '${pageContext.request.contextPath}/login';
				}
			}
		};
		xhr.send();
		return false;
	}

	function handleCartQty(e, action, productId) {
		if (e) { e.preventDefault(); e.stopPropagation(); }
		return executeCartAction(action, productId);
	}

	function handleCartDelete(e, productId) {
		if (e) { e.preventDefault(); e.stopPropagation(); }
		if (confirm('Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng?')) {
			return executeCartAction('delete', productId);
		}
		return false;
	}
	</script>

	<%@include file="/common/web/footer.jsp"%>
</body>
</html>
