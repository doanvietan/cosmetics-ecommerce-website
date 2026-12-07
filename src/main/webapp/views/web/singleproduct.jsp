<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Single-Product</title>
</head>
<style>
.wishlist-compare-btn a.wishlist-btn::before,
.wishlist-compare-btn a.wishlist-btn:before {
	content: none !important;
	display: none !important;
}
.wishlist-compare-btn a.wishlist-btn {
	display: inline-flex !important;
	align-items: center;
	justify-content: center;
	gap: 8px;
	width: auto !important;
	min-width: 180px;
	padding: 0 20px;
	border-radius: 6px;
}
</style>
<body>
<body>
	<%@include file="/common/web/header.jsp"%>

	<div class="page-banner-section section bg-gray">
		<div class="container">
			<div class="row">
				<div class="col">
					<div class="page-banner text-center">
						<h1 style="margin: 0 !important;">Sản phẩm</h1>
						<ul class="page-breadcrumb">
							<li><a href="index.html">Home</a></li>
							<li>Sản phẩm</li>
						</ul>
					</div>

				</div>
			</div>
		</div>
	</div>
	<!-- Single Product Section Start -->
	<!-- Single Product Section Start -->
	<div
		class="single-product-section section pt-30 pt-lg-80 pt-md-70 pt-sm-60 pt-xs-50 pb-100 pb-lg-80 pb-md-70 pb-sm-30 pb-xs-20">
		<div class="container">
			<div class="row">
				<div class="col-md-5">
					<!-- Product Details Left -->
					<!--Product Details Left -->
					<img
						src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}"
						alt="${product.productName}">
				</div>
				<div class="col-md-7">
					<!--Product Details Content Start-->
					<div class="product-details-content">
						<h2>${product.productName}</h2>
						<div class="single-product-reviews d-flex align-items-center" id="top-product-stars" style="gap: 8px; margin-bottom: 12px;">
							<span class="top-stars-icons" style="color: #ffb400; font-size: 16px; letter-spacing: 1px;">
								<c:forEach var="i" begin="1" end="5">
									<c:choose>
										<c:when test="${averageRating >= i - 0.25}">
											<i class="fa fa-star"></i>
										</c:when>
										<c:when test="${averageRating >= i - 0.75}">
											<i class="fa fa-star-half-o"></i>
										</c:when>
										<c:otherwise>
											<i class="fa fa-star-o"></i>
										</c:otherwise>
									</c:choose>
								</c:forEach>
							</span>
							<span id="top-rating-summary" style="font-size: 14px; color: #555; font-weight: 600;">
								<c:choose>
									<c:when test="${reviewCount > 0}">
										<strong style="color: #e91e63;">${averageRatingFormatted}</strong>/5 (<span class="review-count-number">${reviewCount}</span> đánh giá)
									</c:when>
									<c:otherwise>
										Chưa có đánh giá
									</c:otherwise>
								</c:choose>
							</span>
						</div>
						<div class="single-product-price">
							<span class="price new-price" style="color: #e91e63; font-size: 24px; font-weight: 700;">
								<fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
							</span>
						</div>
						<div class="product-description">
							<p>${product.productDescription}</p>
						</div>
						<div class="single-product-quantity">
							<form class="add-quantity" id="form-add-to-cart" action="single-product" method="post" onsubmit="return handleAddToCartAjax(event);">
							 <input type="hidden" name="actionType" value="addToCart">
								<div class="product-quantity">
									<input type="hidden" name="productId" value="${productId}">
									<input name="quantity" id="cart-quantity-input" value="1" min="1" type="number">
								</div>
								<div class="add-to-link">
									<button class="product-add-btn" id="btn-add-to-cart" type="submit" data-text="add to cart">Add to Cart</button>
								</div>
							</form>
						</div>
						<div class="wishlist-compare-btn">
							<a href="${pageContext.request.contextPath}/wishlist?action=${isWishlisted ? 'remove' : 'add'}&productId=${productId}"
							   class="wishlist-btn btn-wishlist-ajax"
							   data-product-id="${productId}"
							   data-wishlisted="${isWishlisted}"
							   onclick="return handleWishlistGlobal(event, this, '${productId}');">
								<i class="fa ${isWishlisted ? 'fa-heart' : 'fa-heart-o'}" style="${isWishlisted ? 'color: #e91e63;' : ''}"></i>
								<span>${isWishlisted ? 'Đã yêu thích' : 'Thêm vào yêu thích'}</span>
							</a>
						</div>
						<div class="product-meta">
							<span class="posted-in"> Categories: <a href="#">Accessories</a>,
								<a href="#">Electronics</a>
							</span>
						</div>
					</div>
					<!--Product Details Content End-->
				</div>
			</div>
		</div>
	</div>
	<!--Product Description Review Section Start-->
	<div class="product-description-review-section section">
		<div class="container">
			<div class="row">
				<div class="col-md-12">
					<div class="product-review-tab">

						<!--Review And Description Tab Content Start-->
						<div class="tab-content product-review-content-tab" id="myTabContent-4">
							<div class="tab-pane fade active show" id="reviews">
								<div class="review-page-comment mt-30">
									<!-- Review Stats Summary -->
									<div class="row mb-40">
										<div class="col-md-4 text-center p-4 border rounded" style="background: #fafafa;">
											<h1 style="font-size: 48px; font-weight: 800; color: #e91e63; margin-bottom: 0;" id="rating-avg-number">${averageRatingFormatted}</h1>
											<div class="rating my-2" style="color: #ffb400; font-size: 18px;" id="rating-avg-stars">
												<c:forEach var="i" begin="1" end="5">
													<c:choose>
														<c:when test="${averageRating >= i - 0.25}">
															<i class="fa fa-star"></i>
														</c:when>
														<c:when test="${averageRating >= i - 0.75}">
															<i class="fa fa-star-half-o"></i>
														</c:when>
														<c:otherwise>
															<i class="fa fa-star-o"></i>
														</c:otherwise>
													</c:choose>
												</c:forEach>
											</div>
											<p class="text-muted mb-0">Dựa trên <span class="review-count-number">${reviewCount}</span> lượt đánh giá</p>
										</div>
										<div class="col-md-8 pl-md-4 mt-3 mt-md-0 d-flex flex-column justify-content-center">
											<h4 style="font-weight: 700;">Đánh giá từ khách hàng</h4>
											<p class="text-muted">Chia sẻ trải nghiệm thực tế của bạn khi sử dụng sản phẩm này để giúp cộng đồng làm đẹp có thêm thông tin hữu ích.</p>
										</div>
									</div>

									<div class="row">
										<!-- Review List -->
										<div class="col-lg-7 col-md-12">
											<h4 class="mb-25" style="font-weight: 700; border-bottom: 2px solid #e91e63; display: inline-block; padding-bottom: 5px;">
												Nhận xét (<span class="review-count-number">${reviewCount}</span>)
											</h4>
											<div id="no-review-placeholder" class="alert alert-light text-center p-4 border" style="border-radius: 8px; ${not empty reviews ? 'display: none;' : ''}">
												<i class="fa fa-commenting-o fa-3x text-muted mb-3 d-block"></i>
												Chưa có đánh giá nào cho sản phẩm này. Hãy là người đầu tiên chia sẻ cảm nhận!
											</div>
											<ul class="list-unstyled" id="review-items-container">
												<c:forEach var="review" items="${reviews}">
													<li class="media mb-25 p-3 rounded" style="background: #fff; border: 1px solid #ebebeb; box-shadow: 0 2px 6px rgba(0,0,0,0.03);">
														<div class="mr-3" style="width: 48px; height: 48px; border-radius: 50%; background: linear-gradient(135deg, #e91e63, #ff4081); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 18px; flex-shrink: 0;">
															${fn:substring(review.userName, 0, 1)}
														</div>
														<div class="media-body">
															<div class="d-flex justify-content-between align-items-center mb-1">
																<h6 class="mt-0 mb-0" style="font-weight: 700; color: #222;">${review.userName}</h6>
																<small class="text-muted">
																	<i class="fa fa-calendar-o"></i> <fmt:formatDate value="${review.reviewDate}" pattern="dd/MM/yyyy" />
																</small>
															</div>
															<div class="rating mb-2" style="color: #ffb400; font-size: 13px;">
																<c:forEach var="i" begin="1" end="5">
																	<i class="fa ${i <= review.rating ? 'fa-star' : 'fa-star-o'}"></i>
																</c:forEach>
															</div>
															<p style="color: #555; line-height: 1.6; margin: 0; font-size: 14px;">${review.comment}</p>
														</div>
													</li>
												</c:forEach>
											</ul>
										</div>

										<!-- Review Form -->
										<div class="col-lg-5 col-md-12 mt-4 mt-lg-0">
											<div class="card border-0" style="background: #fafafa; border-radius: 12px; padding: 25px; box-shadow: 0 4px 15px rgba(0,0,0,0.05);">
												<h4 class="mb-20" style="font-weight: 700; color: #222;">Viết đánh giá của bạn</h4>
												<c:choose>
													<c:when test="${not empty sessionScope.userId}">
														<form id="form-add-review" action="single-product" method="post" onsubmit="return submitReviewAjax(event);">
															<input type="hidden" name="actionType" value="addReview">
															<input type="hidden" name="productId" value="${productId}">

															<div class="form-group mb-20">
																<label style="font-weight: 600; color: #444;">Chọn mức độ hài lòng:</label>
																<select class="form-control" name="rating" id="review-rating" required style="border-radius: 8px; height: 42px;">
																	<option value="5">★★★★★ - Tuyệt vời (5 sao)</option>
																	<option value="4">★★★★☆ - Hài lòng (4 sao)</option>
																	<option value="3">★★★☆☆ - Bình thường (3 sao)</option>
																	<option value="2">★★☆☆☆ - Kém (2 sao)</option>
																	<option value="1">★☆☆☆☆ - Rất thất vọng (1 sao)</option>
																</select>
															</div>

															<div class="form-group mb-20">
																<label style="font-weight: 600; color: #444;">Cảm nhận chi tiết:</label>
																<textarea class="form-control" name="comment" id="review-comment" rows="4" 
																	placeholder="Mùi hương, kết cấu, hiệu quả dưỡng da, độ lành tính..." 
																	required style="border-radius: 8px; font-size: 13.5px;"></textarea>
															</div>

															<div id="review-alert-msg" style="display: none;" class="mb-3"></div>

															<button type="submit" id="btn-submit-review" class="btn" style="background: #e91e63; color: #fff; font-weight: 600; border-radius: 8px; width: 100%; padding: 12px; border: none; box-shadow: 0 4px 10px rgba(233,30,99,0.3); transition: all 0.3s ease;">
																<i class="fa fa-paper-plane mr-1"></i> Gửi đánh giá ngay
															</button>
														</form>
													</c:when>
													<c:otherwise>
														<div class="text-center py-4">
															<i class="fa fa-lock fa-3x text-muted mb-3 d-block"></i>
															<p class="text-muted">Bạn cần đăng nhập để gửi nhận xét và đánh giá sản phẩm.</p>
															<a href="${pageContext.request.contextPath}/login" class="btn" style="background: #e91e63; color: #fff; font-weight: 600; border-radius: 8px; padding: 10px 24px;">Đăng nhập ngay</a>
														</div>
													</c:otherwise>
												</c:choose>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
						<!--Review And Description Tab Content End-->
					</div>
				</div>
			</div>
		</div>
	</div>
	<!--Product Description Review Section Start-->



	<!-- Similar Products Section Start -->
	<c:if test="${not empty similarProducts}">
		<div class="product-section section pt-50 pb-50">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="section-title text-center mb-40">
							<span class="sub-title" style="color: #e83a6f; font-weight: 600;"><i class="fa fa-magic"></i></span>
							<h2>Sản Phẩm Tương Tự</h2>
						</div>
					</div>
				</div>
				<div class="row">
					<c:forEach var="simProd" items="${similarProducts}">
						<div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30">
							<div class="single-product p-3" style="background: #fff; height: 100%; display: flex; flex-direction: column; justify-content: space-between; border-radius: 12px; border: 1px solid #ebebeb; box-shadow: 0 4px 15px rgba(0,0,0,0.03);">
								<div>
									<div class="product-img mb-2" style="position: relative; overflow: hidden; border-radius: 8px;">
										<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}">
											<img src="${pageContext.request.contextPath}/template/web/images/products/${simProd.productImage}" 
											     alt="${simProd.productName}" style="height: 180px; width: 100%; object-fit: contain; border-radius: 6px;">
										</a>
										<span style="position: absolute; top: 8px; right: 8px; background: #e91e63; color: #fff; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 12px; box-shadow: 0 2px 6px rgba(233,30,99,0.35);">AI Pick</span>
									</div>
									<h6 class="text-truncate text-center mb-2" title="${simProd.productName}" style="font-size: 14px; font-weight: 600; color: #444;">
										<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}" style="color: inherit; text-decoration: none;">
											${simProd.productName}
										</a>
									</h6>
									<div class="text-center font-weight-bold mb-3" style="color: #ff2d55; font-size: 15.5px;">
										<fmt:formatNumber value="${simProd.productPrice}" pattern="#,###" /> VNĐ
									</div>
								</div>
								<div class="d-flex justify-content-center align-items-center" style="gap: 8px;">
									<a href="${pageContext.request.contextPath}/single-product?productId=${simProd.productId}" 
									   style="background: #c8a27a; color: #fff; border-radius: 12px; padding: 8px 20px; font-weight: 700; font-size: 13px; text-decoration: none; border: none; letter-spacing: 0.5px; flex: 1; text-align: center; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;"
									   onmouseover="this.style.background='#b89168'"
									   onmouseout="this.style.background='#c8a27a'">
										CHI TIẾT
									</a>
									<a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${simProd.productId}" 
									   onclick="return handleWishlistGlobal(event, this, ${simProd.productId});"
									   style="background: #c8a27a; color: #fff; border-radius: 12px; width: 42px; height: 36px; display: inline-flex; align-items: center; justify-content: center; font-size: 15px; text-decoration: none; border: none; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;" 
									   onmouseover="this.style.background='#b89168'"
									   onmouseout="this.style.background='#c8a27a'"
									   title="Thêm vào yêu thích">
										<i class="fa fa-heart-o"></i>
									</a>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</div>
		</div>
	</c:if>
	<!-- Similar Products Section End -->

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
				alertEl.innerHTML = '<i class="fa fa-exclamation-circle mr-1"></i> Vui lòng nhập nội dung đánh giá!';
			}
			return false;
		}

		if (btn) {
			btn.disabled = true;
			btn.innerHTML = '<i class="fa fa-spinner fa-spin mr-1"></i> Đang gửi...';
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
					btn.innerHTML = '<i class="fa fa-paper-plane mr-1"></i> Gửi đánh giá ngay';
				}
				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (alertEl) {
								alertEl.className = 'alert alert-success';
								alertEl.style.display = 'block';
								alertEl.innerHTML = '<i class="fa fa-check-circle mr-1"></i> Cảm ơn bạn! Đánh giá của bạn đã được đăng thành công.';
								setTimeout(function() {
									alertEl.style.display = 'none';
								}, 5000);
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
							li.className = 'media mb-25 p-3 rounded';
							li.style.cssText = 'background: #fff; border: 1px solid #ebebeb; box-shadow: 0 2px 6px rgba(0,0,0,0.03); animation: fadeIn 0.4s ease-in;';

							var userNode = document.createElement('div');
							userNode.textContent = userName;
							var commentNode = document.createElement('p');
							commentNode.textContent = res.comment;
							commentNode.style.cssText = 'color: #555; line-height: 1.6; margin: 0; font-size: 14px;';

							li.innerHTML = 
								'<div class="mr-3" style="width: 48px; height: 48px; border-radius: 50%; background: linear-gradient(135deg, #e91e63, #ff4081); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 18px; flex-shrink: 0;">' +
									firstChar +
								'</div>' +
								'<div class="media-body">' +
									'<div class="d-flex justify-content-between align-items-center mb-1">' +
										'<h6 class="mt-0 mb-0" style="font-weight: 700; color: #222;">' + userNode.innerHTML + '</h6>' +
										'<small class="text-muted"><i class="fa fa-calendar-o"></i> ' + (res.reviewDate || '') + '</small>' +
									'</div>' +
									'<div class="rating mb-2" style="color: #ffb400; font-size: 13px;">' +
										stars +
									'</div>' +
									commentNode.outerHTML +
								'</div>';

							var container = document.getElementById('review-items-container');
							if (container) {
								container.insertBefore(li, container.firstChild);
							}

							var countEls = document.querySelectorAll('.review-count-number');
							countEls.forEach(function(el) { el.textContent = res.reviewCount; });

							var avgVal = parseFloat(res.averageRating);
							if (isNaN(avgVal)) avgVal = parseFloat(res.roundedRating) || 0;
							var avgFormatted = res.averageRating || avgVal.toFixed(1);

							var avgNum = document.getElementById('rating-avg-number');
							if (avgNum) avgNum.textContent = avgFormatted;

							var avgStars = '';
							for (var s = 1; s <= 5; s++) {
								if (avgVal >= s - 0.25) {
									avgStars += '<i class="fa fa-star"></i> ';
								} else if (avgVal >= s - 0.75) {
									avgStars += '<i class="fa fa-star-half-o"></i> ';
								} else {
									avgStars += '<i class="fa fa-star-o"></i> ';
								}
							}
							var avgStarsEl = document.getElementById('rating-avg-stars');
							if (avgStarsEl) avgStarsEl.innerHTML = avgStars;
							var topStarsIcons = document.querySelector('#top-product-stars .top-stars-icons');
							if (topStarsIcons) topStarsIcons.innerHTML = avgStars;
							var topRatingSummary = document.getElementById('top-rating-summary');
							if (topRatingSummary) {
								topRatingSummary.innerHTML = '<strong style="color: #e91e63;">' + avgFormatted + '</strong>/5 (<span class="review-count-number">' + res.reviewCount + '</span> đánh giá)';
							}

							if (window.showAppToast) {
								window.showAppToast('Gửi đánh giá thành công!', 'success');
							}
						} else {
							if (alertEl) {
								alertEl.className = 'alert alert-danger';
								alertEl.style.display = 'block';
								alertEl.innerHTML = '<i class="fa fa-exclamation-circle mr-1"></i> ' + (res.message || 'Có lỗi xảy ra, vui lòng thử lại!');
							}
						}
					} catch(e) {
						console.error(e);
					}
				} else if (xhr.status === 401) {
					if (alertEl) {
						alertEl.className = 'alert alert-warning';
						alertEl.style.display = 'block';
						alertEl.innerHTML = '<i class="fa fa-lock mr-1"></i> Vui lòng đăng nhập để gửi đánh giá!';
					}
					if (window.showAppToast) {
						window.showAppToast('Vui lòng đăng nhập để gửi đánh giá!', 'warning');
					}
				} else {
					if (alertEl) {
						alertEl.className = 'alert alert-danger';
						alertEl.style.display = 'block';
						alertEl.innerHTML = '<i class="fa fa-exclamation-circle mr-1"></i> Có lỗi xảy ra khi gửi đánh giá. Vui lòng thử lại!';
					}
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
			btn.textContent = 'Đang thêm...';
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
					btn.textContent = 'Add to Cart';
				}
				if (xhr.status === 200) {
					try {
						var res = JSON.parse(xhr.responseText);
						if (res.success) {
							if (window.showAppToast) {
								window.showAppToast('Đã thêm ' + quantity + ' sản phẩm vào giỏ hàng!', 'success');
							}
							if (typeof res.totalItems !== 'undefined' && window.updateHeaderCartBadge) {
								window.updateHeaderCartBadge(res.totalItems);
							} else {
								var cartBadge = document.getElementById('header-cart-badge') || document.querySelector('.header-cart a span');
								if (cartBadge) {
									var currentCount = parseInt(cartBadge.textContent) || 0;
									var nextCount = currentCount + parseInt(quantity);
									cartBadge.textContent = nextCount;
									cartBadge.style.display = nextCount > 0 ? 'inline-block' : 'none';
								}
							}
						} else {
							if (window.showAppToast) {
								window.showAppToast(res.message || 'Không thể thêm vào giỏ hàng!', 'warning');
							}
						}
					} catch(e) {
						if (window.showAppToast) {
							window.showAppToast('Đã thêm sản phẩm vào giỏ hàng!', 'success');
						}
					}
				} else if (xhr.status === 401) {
					if (window.showAppToast) {
						window.showAppToast('Vui lòng đăng nhập để mua hàng!', 'warning');
					}
					setTimeout(function() {
						window.location.href = '${pageContext.request.contextPath}/login';
					}, 1500);
				} else {
					if (window.showAppToast) {
						window.showAppToast('Lỗi kết nối máy chủ. Vui lòng thử lại!', 'error');
					}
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