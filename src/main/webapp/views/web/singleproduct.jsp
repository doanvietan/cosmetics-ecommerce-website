<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title><c:out value="${product.productName}" /> - TheFace Cosmetics</title>
<style>
.sp-main-card {
	padding: 32px;
	margin-bottom: 28px;
}
.sp-gallery-box {
	position: relative;
	background: #fafafa;
	border: 1px solid var(--tf-border);
	border-radius: 16px;
	padding: 28px;
	display: flex;
	align-items: center;
	justify-content: center;
	min-height: 360px;
}
.sp-gallery-box img {
	max-height: 320px;
	width: 100%;
	object-fit: contain;
}
.sp-meta-pills {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	margin-bottom: 10px;
}
.sp-meta-pill {
	font-size: 12px;
	font-weight: 700;
	padding: 4px 11px;
	border-radius: 999px;
	background: #f3f4f6;
	color: var(--tf-ink-2);
}
.sp-meta-pill.is-brand {
	background: var(--tf-primary-soft);
	color: var(--tf-primary);
}
.sp-title {
	font-size: 26px;
	font-weight: 800;
	color: var(--tf-ink);
	line-height: 1.3;
	margin: 0 0 12px 0;
}
.sp-price-box {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 12px;
	padding: 14px 18px;
	background: var(--tf-bg-rose);
	border: 1px solid #fce7f3;
	border-radius: 12px;
	margin: 16px 0 18px;
}
.sp-price-val {
	font-size: 26px;
	font-weight: 800;
	color: var(--tf-primary);
}
.sp-stock-badge {
	font-size: 12.5px;
	font-weight: 700;
	padding: 4px 10px;
	border-radius: 999px;
}
.sp-desc {
	font-size: 14.5px;
	color: var(--tf-ink-2);
	line-height: 1.7;
	margin-bottom: 22px;
}
.sp-buy-row {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 12px;
	margin-bottom: 20px;
}
.sp-qty-input {
	width: 88px;
	height: 46px;
	border: 1.5px solid var(--tf-border-strong);
	border-radius: 10px;
	text-align: center;
	font-size: 15px;
	font-weight: 700;
	color: var(--tf-ink);
}
.sp-add-btn {
	height: 46px;
	padding: 0 28px;
	border-radius: 10px;
	border: none;
	background: var(--tf-primary);
	color: #fff;
	font-size: 14.5px;
	font-weight: 700;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	box-shadow: 0 6px 16px rgba(233, 30, 99, 0.28);
	transition: background 0.2s ease, transform 0.15s ease;
}
.sp-add-btn:hover:not(:disabled) {
	background: var(--tf-primary-hover);
	transform: translateY(-1px);
}
.sp-wish-btn {
	height: 46px;
	padding: 0 18px;
	border-radius: 10px;
	border: 1.5px solid var(--tf-border-strong);
	background: #fff;
	color: var(--tf-ink-2) !important;
	font-size: 14px;
	font-weight: 600;
	text-decoration: none !important;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	transition: all 0.2s ease;
}
.sp-wish-btn:hover {
	border-color: var(--tf-primary);
	color: var(--tf-primary) !important;
	background: var(--tf-primary-soft);
}
.sp-guarantees {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
	gap: 10px;
	padding-top: 18px;
	border-top: 1px solid var(--tf-border);
	font-size: 13px;
	color: var(--tf-muted);
}
.sp-guarantees div {
	display: flex;
	align-items: center;
	gap: 8px;
}
.sp-guarantees i {
	color: var(--tf-success);
}
.sp-review-card {
	padding: 28px;
	margin-bottom: 32px;
}
@media (max-width: 767px) {
	.sp-main-card, .sp-review-card {
		padding: 20px 16px;
	}
	.sp-title {
		font-size: 21px;
	}
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="tf-page">
		<div class="container">
			<!-- Breadcrumb -->
			<div class="tf-page-head" style="margin-bottom: 18px;">
				<ul class="tf-breadcrumb">
					<li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
					<li>/</li>
					<li>Chi tiết sản phẩm</li>
				</ul>
			</div>

			<!-- Main Product Detail Card -->
			<section class="tf-card sp-main-card">
				<div class="row align-items-center">
					<div class="col-lg-5 mb-4 mb-lg-0">
						<div class="sp-gallery-box">
							<c:if test="${product.discountPercent > 0}">
								<span class="tf-tag-sale">Giảm ${product.discountPercent}%</span>
							</c:if>
							<img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}"
								 alt="<c:out value='${product.productName}'/>">
						</div>
					</div>

					<div class="col-lg-7">
						<div class="sp-meta-pills">
							<c:if test="${not empty product.productBrand}">
								<span class="sp-meta-pill is-brand"><c:out value="${product.productBrand}" /></span>
							</c:if>
							<c:if test="${not empty product.productOrigin}">
								<span class="sp-meta-pill">Xuất xứ: <c:out value="${product.productOrigin}" /></span>
							</c:if>
							<c:if test="${product.productSoldQuantity > 0}">
								<span class="sp-meta-pill">Đã bán: ${product.productSoldQuantity}</span>
							</c:if>
						</div>

						<h1 class="sp-title"><c:out value="${product.productName}" /></h1>

						<div class="single-product-reviews d-flex align-items-center" id="top-product-stars" style="gap: 8px;">
							<span class="top-stars-icons" style="color: #ffb400; font-size: 16px; letter-spacing: 1px;">
								<c:forEach var="i" begin="1" end="5">
									<c:choose>
										<c:when test="${averageRating >= i - 0.25}"><i class="fa fa-star"></i></c:when>
										<c:when test="${averageRating >= i - 0.75}"><i class="fa fa-star-half-o"></i></c:when>
										<c:otherwise><i class="fa fa-star-o"></i></c:otherwise>
									</c:choose>
								</c:forEach>
							</span>
							<span id="top-rating-summary" style="font-size: 14px; color: var(--tf-ink-2); font-weight: 600;">
								<c:choose>
									<c:when test="${reviewCount > 0}">
										<strong style="color: var(--tf-primary);">${averageRatingFormatted}</strong>/5 (<span class="review-count-number">${reviewCount}</span> đánh giá)
									</c:when>
									<c:otherwise>Chưa có đánh giá</c:otherwise>
								</c:choose>
							</span>
						</div>

						<div class="sp-price-box">
							<span class="sp-price-val">
								<fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
							</span>
							<c:choose>
								<c:when test="${product.productQuantity > 0}">
									<span class="sp-stock-badge tf-status-completed">Còn hàng (${product.productQuantity})</span>
								</c:when>
								<c:otherwise>
									<span class="sp-stock-badge tf-status-canceled">Tạm hết hàng</span>
								</c:otherwise>
							</c:choose>
						</div>

						<p class="sp-desc"><c:out value="${product.productDescription}" /></p>

						<form id="form-add-to-cart" action="${pageContext.request.contextPath}/single-product" method="post" onsubmit="return handleAddToCartAjax(event);">
							<input type="hidden" name="actionType" value="addToCart">
							<input type="hidden" name="productId" value="${productId}">
							<div class="sp-buy-row">
								<input class="sp-qty-input" name="quantity" id="cart-quantity-input" value="1" min="1" max="${product.productQuantity > 0 ? product.productQuantity : 99}" type="number" aria-label="Số lượng">
								<button class="sp-add-btn" id="btn-add-to-cart" type="submit" ${product.productQuantity <= 0 ? 'disabled' : ''}>
									<i class="fa fa-shopping-bag"></i>
									<span>Thêm vào giỏ hàng</span>
								</button>
								<a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${productId}"
								   class="sp-wish-btn wishlist-btn tf-wish-full"
								   data-product-id="${productId}"
								   onclick="return handleWishlistGlobal(event, this, '${productId}');">
									<i class="fa ${isWishlisted ? 'fa-heart' : 'fa-heart-o'}" style="${isWishlisted ? 'color: #e91e63;' : ''}"></i>
									<span>${isWishlisted ? 'Đã yêu thích' : 'Yêu thích'}</span>
								</a>
							</div>
						</form>

						<div class="sp-guarantees">
							<div><i class="fa fa-check-circle"></i> Cam kết chính hãng 100%</div>
							<div><i class="fa fa-truck"></i> Miễn phí giao hàng toàn quốc</div>
							<div><i class="fa fa-comments"></i> <a href="javascript:void(0);" onclick="if(window.openAIChat) window.openAIChat('Sản phẩm ${fn:escapeXml(product.productName)} có hợp với da của tôi không?');" style="color: var(--tf-primary); font-weight: 600; text-decoration: none;">Hỏi AI về sản phẩm này</a></div>
						</div>
					</div>
				</div>
			</section>

			<!-- Reviews Section -->
			<section class="tf-card sp-review-card">
				<div class="row mb-4 align-items-center">
					<div class="col-md-4 text-center p-4 rounded" style="background: var(--tf-bg); border: 1px solid var(--tf-border);">
						<div style="font-size: 46px; font-weight: 800; color: var(--tf-primary); line-height: 1;" id="rating-avg-number">${averageRatingFormatted}</div>
						<div class="rating my-2" style="color: #ffb400; font-size: 18px;" id="rating-avg-stars">
							<c:forEach var="i" begin="1" end="5">
								<c:choose>
									<c:when test="${averageRating >= i - 0.25}"><i class="fa fa-star"></i></c:when>
									<c:when test="${averageRating >= i - 0.75}"><i class="fa fa-star-half-o"></i></c:when>
									<c:otherwise><i class="fa fa-star-o"></i></c:otherwise>
								</c:choose>
							</c:forEach>
						</div>
						<p class="mb-0" style="color: var(--tf-muted); font-size: 13.5px;">Dựa trên <span class="review-count-number">${reviewCount}</span> lượt đánh giá</p>
					</div>
					<div class="col-md-8 pl-md-4 mt-3 mt-md-0">
						<h2 style="font-size: 20px; font-weight: 700; margin-bottom: 6px;">Đánh giá thực tế từ khách hàng</h2>
						<p style="color: var(--tf-muted); font-size: 14px; margin: 0;">Chia sẻ cảm nhận về kết cấu, mùi hương và hiệu quả trên làn da của bạn để giúp cộng đồng mua sắm chuẩn xác hơn.</p>
					</div>
				</div>

				<div class="row">
					<div class="col-lg-7 col-md-12">
						<h3 style="font-size: 16.5px; font-weight: 700; margin-bottom: 18px;">
							Nhận xét (<span class="review-count-number">${reviewCount}</span>)
						</h3>
						<div id="no-review-placeholder" class="alert alert-light text-center p-4 border" style="border-radius: 12px; ${not empty reviews ? 'display: none;' : ''}">
							Chưa có đánh giá nào cho sản phẩm này. Hãy là người đầu tiên chia sẻ cảm nhận!
						</div>
						<ul class="list-unstyled mb-0" id="review-items-container">
							<c:forEach var="review" items="${reviews}">
								<li class="media mb-3 p-3" style="background: #fff; border: 1px solid var(--tf-border); border-radius: 12px;">
									<div class="mr-3" style="width: 44px; height: 44px; border-radius: 50%; background: var(--tf-primary-soft); color: var(--tf-primary); display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; flex-shrink: 0;">
										${fn:toUpperCase(fn:substring(review.userName, 0, 1))}
									</div>
									<div class="media-body">
										<div class="d-flex justify-content-between align-items-center mb-1">
											<strong style="font-size: 14px; color: var(--tf-ink);"><c:out value="${review.userName}" /></strong>
											<small style="color: var(--tf-muted);">
												<fmt:formatDate value="${review.reviewDate}" pattern="dd/MM/yyyy" />
											</small>
										</div>
										<div class="mb-2" style="color: #ffb400; font-size: 13px;">
											<c:forEach var="i" begin="1" end="5">
												<i class="fa ${i <= review.rating ? 'fa-star' : 'fa-star-o'}"></i>
											</c:forEach>
										</div>
										<p style="color: var(--tf-ink-2); line-height: 1.55; margin: 0; font-size: 14px;"><c:out value="${review.comment}" /></p>
									</div>
								</li>
							</c:forEach>
						</ul>
					</div>

					<div class="col-lg-5 col-md-12 mt-4 mt-lg-0">
						<div style="background: var(--tf-bg); border: 1px solid var(--tf-border); border-radius: 14px; padding: 22px;">
							<h3 style="font-size: 16.5px; font-weight: 700; margin-bottom: 16px;">Viết đánh giá của bạn</h3>
							<c:choose>
								<c:when test="${not empty sessionScope.userId}">
									<form id="form-add-review" action="${pageContext.request.contextPath}/single-product" method="post" onsubmit="return submitReviewAjax(event);">
										<input type="hidden" name="actionType" value="addReview">
										<input type="hidden" name="productId" value="${productId}">

										<div class="form-group mb-3">
											<label for="review-rating" style="font-weight: 600; font-size: 13.5px;">Mức độ hài lòng</label>
											<select class="form-control" name="rating" id="review-rating" required style="border-radius: 10px; height: 42px; font-size: 14px;">
												<option value="5">★★★★★ - Tuyệt vời (5 sao)</option>
												<option value="4">★★★★☆ - Hài lòng (4 sao)</option>
												<option value="3">★★★☆☆ - Bình thường (3 sao)</option>
												<option value="2">★★☆☆☆ - Chưa ưng ý (2 sao)</option>
												<option value="1">★☆☆☆☆ - Không phù hợp (1 sao)</option>
											</select>
										</div>

										<div class="form-group mb-3">
											<label for="review-comment" style="font-weight: 600; font-size: 13.5px;">Cảm nhận chi tiết</label>
											<textarea class="form-control" name="comment" id="review-comment" rows="4"
												placeholder="Chia sẻ trải nghiệm thực tế của bạn về sản phẩm..."
												required style="border-radius: 10px; font-size: 13.5px;"></textarea>
										</div>

										<div id="review-alert-msg" style="display: none;" class="mb-3"></div>

										<button type="submit" id="btn-submit-review" class="tf-btn-primary" style="width: 100%;">
											<i class="fa fa-paper-plane"></i> Gửi đánh giá
										</button>
									</form>
								</c:when>
								<c:otherwise>
									<div class="text-center py-3">
										<p style="color: var(--tf-muted); font-size: 13.5px; margin-bottom: 14px;">Đăng nhập để gửi nhận xét và chấm điểm cho sản phẩm này.</p>
										<a href="${pageContext.request.contextPath}/login" class="tf-btn-primary">Đăng nhập ngay</a>
									</div>
								</c:otherwise>
							</c:choose>
						</div>
					</div>
				</div>
			</section>

			<!-- Similar Products -->
			<c:if test="${not empty similarProducts}">
				<section class="pt-10">
					<div class="tf-page-head">
						<div>
							<h2 style="font-size: 22px; font-weight: 800; margin: 0 0 4px 0;">Sản phẩm tương tự</h2>
							<p>Gợi ý các sản phẩm cùng nhóm công dụng từ hệ thống AI</p>
						</div>
					</div>
					<div class="row">
						<c:forEach var="simProd" items="${similarProducts}">
							<div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30">
								<article class="tf-product-card">
									<div>
										<div class="tf-product-thumb">
											<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}">
												<img src="${pageContext.request.contextPath}/template/web/images/products/${simProd.productImage}"
													 alt="<c:out value='${simProd.productName}'/>" loading="lazy">
											</a>
											<c:if test="${simProd.discountPercent > 0}">
												<span class="tf-tag-sale">-${simProd.discountPercent}%</span>
											</c:if>
										</div>
										<c:if test="${not empty simProd.productBrand}">
											<div class="tf-product-brand"><c:out value="${simProd.productBrand}" /></div>
										</c:if>
										<h3 class="tf-product-title" title="<c:out value='${simProd.productName}'/>">
											<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}">
												<c:out value="${simProd.productName}" />
											</a>
										</h3>
									</div>
									<div>
										<div class="tf-product-price">
											<fmt:formatNumber value="${simProd.productPrice}" pattern="#,###" /> VNĐ
										</div>
										<div class="tf-product-actions">
											<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}" class="tf-btn-detail">
												Xem chi tiết
											</a>
											<a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${simProd.productId}"
											   onclick="return handleWishlistGlobal(event, this, ${simProd.productId});"
											   class="tf-btn-wish" title="Thêm vào yêu thích" aria-label="Thêm vào yêu thích">
												<i class="fa fa-heart-o"></i>
											</a>
										</div>
									</div>
								</article>
							</div>
						</c:forEach>
					</div>
				</section>
			</c:if>
		</div>
	</main>

	<script>
	function submitReviewAjax(e) {
		if (e) {
			e.preventDefault();
			e.stopPropagation();
		}
		var commentEl = document.getElementById('review-comment');
		var ratingEl = document.getElementById('review-rating');
		var alertEl = document.getElementById('review-alert-msg');
		var btn = document.getElementById('btn-submit-review');

		var comment = commentEl ? commentEl.value.trim() : '';
		var rating = ratingEl ? ratingEl.value : '5';
		var productId = '${productId}';

		if (!comment) {
			if (alertEl) {
				alertEl.className = 'alert alert-danger';
				alertEl.style.display = 'block';
				alertEl.innerHTML = 'Vui lòng nhập nội dung đánh giá!';
			}
			return false;
		}

		if (btn) {
			btn.disabled = true;
			btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i> Đang gửi...';
		}

		var formData = 'actionType=addReview&productId=' + encodeURIComponent(productId) +
		               '&rating=' + encodeURIComponent(rating) +
		               '&comment=' + encodeURIComponent(comment) +
		               '&ajax=true';

		var xhr = new XMLHttpRequest();
		xhr.open('POST', '${pageContext.request.contextPath}/single-product', true);
		xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded; charset=UTF-8');
		xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

		xhr.onreadystatechange = function() {
			if (xhr.readyState === 4) {
				if (btn) {
					btn.disabled = false;
					btn.innerHTML = '<i class="fa fa-paper-plane"></i> Gửi đánh giá';
				}
				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (alertEl) {
								alertEl.className = 'alert alert-success';
								alertEl.style.display = 'block';
								alertEl.innerHTML = 'Cảm ơn bạn! Đánh giá đã được đăng thành công.';
								setTimeout(function() { alertEl.style.display = 'none'; }, 4500);
							}
							if (commentEl) commentEl.value = '';

							var placeholder = document.getElementById('no-review-placeholder');
							if (placeholder) placeholder.style.display = 'none';

							var userName = res.userName || 'Khách hàng';
							var firstChar = userName.charAt(0).toUpperCase();
							var stars = '';
							for (var i = 1; i <= 5; i++) {
								stars += '<i class="fa ' + (i <= res.rating ? 'fa-star' : 'fa-star-o') + '"></i> ';
							}

							var li = document.createElement('li');
							li.className = 'media mb-3 p-3';
							li.style.cssText = 'background: #fff; border: 1px solid #e5e7eb; border-radius: 12px;';

							var userNode = document.createElement('div');
							userNode.textContent = userName;
							var commentNode = document.createElement('p');
							commentNode.textContent = res.comment;
							commentNode.style.cssText = 'color: #374151; line-height: 1.55; margin: 0; font-size: 14px;';

							li.innerHTML =
								'<div class="mr-3" style="width: 44px; height: 44px; border-radius: 50%; background: #fff0f5; color: #e91e63; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; flex-shrink: 0;">' +
									firstChar +
								'</div>' +
								'<div class="media-body">' +
									'<div class="d-flex justify-content-between align-items-center mb-1">' +
										'<strong style="font-size: 14px; color: #111827;">' + userNode.innerHTML + '</strong>' +
										'<small style="color: #6b7280;">' + (res.reviewDate || '') + '</small>' +
									'</div>' +
									'<div class="mb-2" style="color: #ffb400; font-size: 13px;">' + stars + '</div>' +
									commentNode.outerHTML +
								'</div>';

							var container = document.getElementById('review-items-container');
							if (container) container.insertBefore(li, container.firstChild);

							document.querySelectorAll('.review-count-number').forEach(function(el) {
								el.textContent = res.reviewCount;
							});

							var avgVal = parseFloat(res.averageRating);
							if (isNaN(avgVal)) avgVal = parseFloat(res.roundedRating) || 0;
							var avgFormatted = res.averageRating || avgVal.toFixed(1);

							var avgNum = document.getElementById('rating-avg-number');
							if (avgNum) avgNum.textContent = avgFormatted;

							var avgStars = '';
							for (var s = 1; s <= 5; s++) {
								if (avgVal >= s - 0.25) avgStars += '<i class="fa fa-star"></i> ';
								else if (avgVal >= s - 0.75) avgStars += '<i class="fa fa-star-half-o"></i> ';
								else avgStars += '<i class="fa fa-star-o"></i> ';
							}
							var avgStarsEl = document.getElementById('rating-avg-stars');
							if (avgStarsEl) avgStarsEl.innerHTML = avgStars;
							var topStarsIcons = document.querySelector('#top-product-stars .top-stars-icons');
							if (topStarsIcons) topStarsIcons.innerHTML = avgStars;
							var topRatingSummary = document.getElementById('top-rating-summary');
							if (topRatingSummary) {
								topRatingSummary.innerHTML = '<strong style="color: #e91e63;">' + avgFormatted + '</strong>/5 (<span class="review-count-number">' + res.reviewCount + '</span> đánh giá)';
							}

							if (window.showAppToast) window.showAppToast('Gửi đánh giá thành công!', 'success');
						}
					} catch(err) {
						console.error(err);
					}
				} else if (xhr.status === 401) {
					if (window.showAppToast) window.showAppToast('Vui lòng đăng nhập để gửi đánh giá!', 'warning');
				}
			}
		};
		xhr.send(formData);
		return false;
	}

	function handleAddToCartAjax(e) {
		if (e) {
			e.preventDefault();
			e.stopPropagation();
		}
		var qtyInput = document.getElementById('cart-quantity-input');
		var quantity = qtyInput ? qtyInput.value : 1;
		var productId = '${productId}';
		var btn = document.getElementById('btn-add-to-cart');

		if (btn) {
			btn.disabled = true;
			btn.innerHTML = '<i class="fa fa-spinner fa-spin"></i><span>Đang thêm...</span>';
		}

		var formData = 'actionType=addToCart&productId=' + encodeURIComponent(productId) +
		               '&quantity=' + encodeURIComponent(quantity) +
		               '&ajax=true';

		var xhr = new XMLHttpRequest();
		xhr.open('POST', '${pageContext.request.contextPath}/single-product', true);
		xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded; charset=UTF-8');
		xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

		xhr.onreadystatechange = function() {
			if (xhr.readyState === 4) {
				if (btn) {
					btn.disabled = false;
					btn.innerHTML = '<i class="fa fa-shopping-bag"></i><span>Thêm vào giỏ hàng</span>';
				}
				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (window.showAppToast) window.showAppToast('Đã thêm ' + quantity + ' sản phẩm vào giỏ hàng!', 'success');
							if (typeof res.totalItems !== 'undefined' && window.updateHeaderCartBadge) {
								window.updateHeaderCartBadge(res.totalItems);
							}
						} else if (window.showAppToast) {
							window.showAppToast(res.message || 'Không thể thêm vào giỏ hàng!', 'warning');
						}
					} catch(err) {
						if (window.showAppToast) window.showAppToast('Đã thêm sản phẩm vào giỏ hàng!', 'success');
					}
				} else if (xhr.status === 401) {
					if (window.showAppToast) window.showAppToast('Vui lòng đăng nhập để mua hàng!', 'warning');
					setTimeout(function() { window.location.href = '${pageContext.request.contextPath}/login'; }, 1400);
				} else if (window.showAppToast) {
					window.showAppToast('Lỗi kết nối máy chủ. Vui lòng thử lại!', 'error');
				}
			}
		};
		xhr.send(formData);
		return false;
	}
	</script>

	<%@include file="/common/web/footer.jsp"%>
</body>
</html>
