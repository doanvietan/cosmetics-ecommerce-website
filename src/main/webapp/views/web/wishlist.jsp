<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Sản Phẩm Yêu Thích - TheFace Cosmetics</title>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="tf-page">
		<div class="container">
			<div class="tf-page-head">
				<div>
					<h1>Danh sách yêu thích</h1>
					<p>Các sản phẩm làm đẹp bạn đã lưu lại để tiện theo dõi và mua sắm.</p>
				</div>
				<ul class="tf-breadcrumb">
					<li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
					<li>/</li>
					<li>Yêu thích</li>
				</ul>
			</div>

			<div id="wishlist-container">
				<c:choose>
					<c:when test="${not empty wishlistProducts}">
						<div class="row" id="wishlist-grid">
							<c:forEach var="prod" items="${wishlistProducts}">
								<div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30 js-wish-card" id="wishlist-row-${prod.productId}" style="transition: opacity 0.25s ease, transform 0.25s ease;">
									<article class="tf-product-card">
										<div>
											<div class="tf-product-thumb">
												<a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}">
													<img src="${pageContext.request.contextPath}/template/web/images/products/${prod.productImage}"
														 alt="<c:out value='${prod.productName}'/>" loading="lazy">
												</a>
												<c:if test="${prod.discountPercent > 0}">
													<span class="tf-tag-sale">-${prod.discountPercent}%</span>
												</c:if>
											</div>
											<c:if test="${not empty prod.productBrand}">
												<div class="tf-product-brand"><c:out value="${prod.productBrand}" /></div>
											</c:if>
											<h3 class="tf-product-title" title="<c:out value='${prod.productName}'/>">
												<a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}">
													<c:out value="${prod.productName}" />
												</a>
											</h3>
										</div>
										<div>
											<div class="tf-product-price">
												<fmt:formatNumber value="${prod.productPrice}" pattern="#,###" /> VNĐ
											</div>
											<div class="tf-product-actions">
												<a href="${pageContext.request.contextPath}/single-product?productId=${prod.productId}" class="tf-btn-detail">
													Xem chi tiết
												</a>
												<a href="javascript:void(0);"
												   onclick="return handleWishlistPageRemove(event, ${prod.productId});"
												   class="tf-btn-wish" style="color: var(--tf-danger) !important; border-color: #fecaca;"
												   title="Bỏ khỏi yêu thích" aria-label="Bỏ khỏi yêu thích">
													<i class="fa fa-trash-o"></i>
												</a>
											</div>
										</div>
									</article>
								</div>
							</c:forEach>
						</div>
					</c:when>
					<c:otherwise>
						<div class="tf-card tf-empty">
							<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-heart-o"></i></div>
							<h3>Danh sách yêu thích đang trống</h3>
							<p>Nhấn vào biểu tượng trái tim trên sản phẩm bất kỳ để lưu vào bộ sưu tập cá nhân của bạn.</p>
							<a href="${pageContext.request.contextPath}/home#shop-products" class="tf-btn-primary">
								Khám phá mỹ phẩm
							</a>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</main>

	<script>
	function renderEmptyWishlist() {
		var container = document.getElementById('wishlist-container');
		if (!container) return;
		container.innerHTML =
			'<div class="tf-card tf-empty">' +
				'<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-heart-o"></i></div>' +
				'<h3>Danh sách yêu thích đang trống</h3>' +
				'<p>Nhấn vào biểu tượng trái tim trên sản phẩm bất kỳ để lưu vào bộ sưu tập cá nhân của bạn.</p>' +
				'<a href="${pageContext.request.contextPath}/home#shop-products" class="tf-btn-primary">Khám phá mỹ phẩm</a>' +
			'</div>';
	}

	function handleWishlistPageRemove(e, productId) {
		if (e) { e.preventDefault(); e.stopPropagation(); }

		var card = document.getElementById('wishlist-row-' + productId);
		if (card) card.style.opacity = '0.45';

		var xhr = new XMLHttpRequest();
		xhr.open('GET', '${pageContext.request.contextPath}/wishlist?action=remove&productId=' + encodeURIComponent(productId) + '&ajax=true', true);
		xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

		xhr.onreadystatechange = function() {
			if (xhr.readyState === 4) {
				if (card) card.style.opacity = '1';
				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (card && card.parentNode) card.parentNode.removeChild(card);
							var remaining = document.querySelectorAll('#wishlist-grid .js-wish-card');
							if (!remaining || remaining.length === 0) renderEmptyWishlist();
							if (window.showAppToast) window.showAppToast('Đã bỏ sản phẩm khỏi danh sách yêu thích!', 'info');
						}
					} catch(err) {
						console.error(err);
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
