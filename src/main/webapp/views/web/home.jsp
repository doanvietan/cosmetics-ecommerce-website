<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>TheFace Cosmetics - Mỹ Phẩm Chính Hãng &amp; Tư Vấn AI</title>
<style>
.tf-hero-overlay {
	position: relative;
}
.tf-hero-box {
	max-width: 580px;
	padding: 28px 0;
}
.tf-hero-eyebrow {
	display: inline-block;
	background: rgba(233, 30, 99, 0.18);
	border: 1px solid rgba(244, 114, 182, 0.45);
	color: #fbcfe8;
	font-size: 12px;
	font-weight: 700;
	letter-spacing: 1px;
	text-transform: uppercase;
	padding: 6px 14px;
	border-radius: 999px;
	margin-bottom: 14px;
}
.tf-hero-title {
	font-size: 42px;
	font-weight: 800;
	color: #ffffff;
	line-height: 1.2;
	margin: 0 0 14px 0;
}
.tf-hero-sub {
	font-size: 15.5px;
	color: rgba(255, 255, 255, 0.86);
	line-height: 1.6;
	margin: 0 0 24px 0;
}
.tf-hero-ctas {
	display: flex;
	flex-wrap: wrap;
	gap: 12px;
}
.tf-hero-btn-ghost {
	height: 44px;
	padding: 0 22px;
	border-radius: 10px;
	border: 1.5px solid rgba(255, 255, 255, 0.55);
	color: #ffffff !important;
	background: rgba(255, 255, 255, 0.08);
	font-size: 14px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	text-decoration: none !important;
	transition: background 0.2s ease, border-color 0.2s ease;
}
.tf-hero-btn-ghost:hover {
	background: rgba(255, 255, 255, 0.2);
	border-color: #ffffff;
}

.tf-perks-strip {
	background: #ffffff;
	border-bottom: 1px solid var(--tf-border);
	padding: 26px 0;
}
.tf-perk-item {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 8px 10px;
}
.tf-perk-icon {
	width: 46px;
	height: 46px;
	border-radius: 12px;
	background: var(--tf-primary-soft);
	color: var(--tf-primary);
	font-size: 19px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}
.tf-perk-item h3 {
	font-size: 15px;
	font-weight: 700;
	color: var(--tf-ink);
	margin: 0 0 3px 0;
}
.tf-perk-item p {
	font-size: 13px;
	color: var(--tf-muted);
	margin: 0;
}

.tf-section-head {
	text-align: center;
	max-width: 620px;
	margin: 0 auto 32px;
}
.tf-section-kicker {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	font-size: 12px;
	font-weight: 700;
	text-transform: uppercase;
	letter-spacing: 1px;
	color: var(--tf-primary);
	background: var(--tf-primary-soft);
	padding: 5px 12px;
	border-radius: 999px;
	margin-bottom: 10px;
}
.tf-section-head h2 {
	font-size: 28px;
	font-weight: 800;
	color: var(--tf-ink);
	margin: 0 0 8px 0;
}
.tf-section-head p {
	font-size: 14.5px;
	color: var(--tf-muted);
	margin: 0;
}

.tf-filter-bar {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 14px;
	margin-bottom: 26px;
	background: #fff;
	border: 1px solid var(--tf-border);
	border-radius: 14px;
	padding: 12px 16px;
}
.tf-filter-tabs {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
}
.tf-filter-tab {
	height: 38px;
	padding: 0 16px;
	border-radius: 999px;
	border: 1.5px solid transparent;
	background: #f3f4f6;
	color: var(--tf-ink-2);
	font-size: 13.5px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.18s ease;
}
.tf-filter-tab:hover {
	color: var(--tf-primary);
	background: var(--tf-primary-soft);
}
.tf-filter-tab.is-active {
	background: var(--tf-primary);
	color: #fff;
}
.tf-quick-search {
	position: relative;
	min-width: 250px;
	flex: 0 1 300px;
}
.tf-quick-search input {
	width: 100%;
	height: 38px;
	padding: 0 14px 0 36px;
	border: 1.5px solid var(--tf-border-strong);
	border-radius: 999px;
	font-size: 13.5px;
	color: var(--tf-ink);
	outline: none;
}
.tf-quick-search input:focus {
	border-color: var(--tf-primary);
}
.tf-quick-search i {
	position: absolute;
	left: 13px;
	top: 50%;
	transform: translateY(-50%);
	color: var(--tf-muted);
	font-size: 13px;
}

@media (max-width: 767px) {
	.tf-hero-title {
		font-size: 28px;
	}
	.tf-quick-search {
		flex: 1 1 100%;
	}
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<!-- Hero Slider Section -->
	<div class="hero-section section position-relative">
		<div class="tf-element-carousel slider-nav" data-slick-options='{
			"slidesToShow": 1,
			"slidesToScroll": 1,
			"infinite": true,
			"arrows": true,
			"dots": true
		}' data-slick-responsive='[
			{"breakpoint":768, "settings": {"slidesToShow": 1}},
			{"breakpoint":575, "settings": {"slidesToShow": 1, "arrows": false, "autoplay": true}}
		]'>
			<div class="hero-item bg-image tf-hero-overlay" data-bg="${pageContext.request.contextPath}/template/web/images/hero/hero-2.jpg">
				<div class="container">
					<div class="row">
						<div class="col-12">
							<div class="tf-hero-box">
								<span class="tf-hero-eyebrow">TheFace AI Skincare</span>
								<h1 class="tf-hero-title">Chăm Sóc Làn Da Chuẩn Khoa Học Cùng AI</h1>
								<p class="tf-hero-sub">Phân tích loại da, sàng lọc thành phần kích ứng và nhận gợi ý mỹ phẩm chính hãng phù hợp nhất cho riêng bạn.</p>
								<div class="tf-hero-ctas">
									<a href="#shop-products" class="tf-btn-primary">Khám phá sản phẩm</a>
									<a href="${pageContext.request.contextPath}/skin-profile" class="tf-hero-btn-ghost">Thiết lập Hồ sơ da</a>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="hero-item bg-image tf-hero-overlay" data-bg="${pageContext.request.contextPath}/template/web/images/hero/hero-9.jpg">
				<div class="container">
					<div class="row">
						<div class="col-12">
							<div class="tf-hero-box">
								<span class="tf-hero-eyebrow">Bộ Sưu Tập Chính Hãng</span>
								<h1 class="tf-hero-title">Dược Mỹ Phẩm Dịu Nhẹ Cho Mọi Làn Da</h1>
								<p class="tf-hero-sub">Quy tụ các dòng chăm sóc da &amp; trang điểm được yêu thích từ La Roche-Posay, Hada Labo, DHC và Lemonade.</p>
								<div class="tf-hero-ctas">
									<a href="#shop-products" class="tf-btn-primary">Mua sắm ngay</a>
									<a href="javascript:void(0);" onclick="if(window.openAIChat) window.openAIChat();" class="tf-hero-btn-ghost">Tư vấn trực tuyến AI</a>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Brand Trust Perks -->
	<section class="tf-perks-strip">
		<div class="container">
			<div class="row">
				<div class="col-lg-4 col-md-4 mb-2 mb-md-0">
					<div class="tf-perk-item">
						<span class="tf-perk-icon" aria-hidden="true"><i class="fa fa-shield"></i></span>
						<div>
							<h3>Mỹ phẩm chính hãng 100%</h3>
							<p>Minh bạch thành phần, nguồn gốc xuất xứ rõ ràng</p>
						</div>
					</div>
				</div>
				<div class="col-lg-4 col-md-4 mb-2 mb-md-0">
					<div class="tf-perk-item">
						<span class="tf-perk-icon" aria-hidden="true"><i class="fa fa-magic"></i></span>
						<div>
							<h3>Cá nhân hóa bằng AI 24/7</h3>
							<p>Tự động lọc thành phần dị ứng theo hồ sơ làn da</p>
						</div>
					</div>
				</div>
				<div class="col-lg-4 col-md-4">
					<div class="tf-perk-item">
						<span class="tf-perk-icon" aria-hidden="true"><i class="fa fa-truck"></i></span>
						<div>
							<h3>Miễn phí giao hàng &amp; VietQR</h3>
							<p>Thanh toán nhanh gọn, hỗ trợ đổi trả trong 7 ngày</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- AI Recommendations Section -->
	<c:if test="${not empty aiRecommendations.products}">
		<section id="ai-recommendations" class="section pt-60 pb-40" style="background: var(--tf-bg-rose); border-bottom: 1px solid #fce7f3;">
			<div class="container">
				<div class="tf-section-head">
					<span class="tf-section-kicker"><i class="fa fa-magic"></i> Cá nhân hóa bởi TheFace AI</span>
					<h2>Gợi Ý Dành Riêng Cho Làn Da Của Bạn</h2>
					<p>Được tuyển chọn dựa trên hồ sơ làn da và xu hướng chăm sóc da phù hợp nhất với bạn.</p>
				</div>
				<div class="row">
					<c:forEach var="p" items="${aiRecommendations.products}" end="7">
						<div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30">
							<article class="tf-product-card">
								<div>
									<div class="tf-product-thumb">
										<a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}">
											<img src="${pageContext.request.contextPath}/template/web/images/products/${p.productImage}"
												alt="<c:out value='${p.productName}'/>" loading="lazy">
										</a>
										<c:if test="${p.discountPercent > 0}">
											<span class="tf-tag-sale">-${p.discountPercent}%</span>
										</c:if>
										<span class="tf-tag-ai">AI Đề Xuất</span>
									</div>
									<c:if test="${not empty p.productBrand}">
										<div class="tf-product-brand"><c:out value="${p.productBrand}" /></div>
									</c:if>
									<h3 class="tf-product-title" title="<c:out value='${p.productName}'/>">
										<a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}">
											<c:out value="${p.productName}" />
										</a>
									</h3>
								</div>
								<div>
									<div class="tf-product-price">
										<fmt:formatNumber value="${p.productPrice}" pattern="#,###" /> VNĐ
									</div>
									<div class="tf-product-actions">
										<a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}" class="tf-btn-detail">
											Xem chi tiết
										</a>
										<a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${p.productId}"
										   onclick="return handleWishlistGlobal(event, this, ${p.productId});"
										   class="tf-btn-wish" title="Thêm vào yêu thích" aria-label="Thêm vào yêu thích">
											<i class="fa fa-heart-o"></i>
										</a>
									</div>
								</div>
							</article>
						</div>
					</c:forEach>
				</div>
			</div>
		</section>
	</c:if>

	<!-- All Products Catalog Section -->
	<section id="shop-products" class="section pt-60 pb-70" style="background: var(--tf-bg);">
		<div class="container">
			<div class="tf-section-head">
				<span class="tf-section-kicker">Kho mỹ phẩm TheFace</span>
				<h2>Khám Phá Sản Phẩm Nổi Bật</h2>
				<p>Lựa chọn từ các dòng sữa rửa mặt, tinh chất, kem dưỡng, chống nắng và trang điểm chính hãng.</p>
			</div>

			<div class="tf-filter-bar">
				<div class="tf-filter-tabs" role="tablist" aria-label="Phân loại sản phẩm">
					<button type="button" class="tf-filter-tab is-active" data-filter="all">Tất cả (${fn:length(Product)})</button>
					<button type="button" class="tf-filter-tab" data-filter="bestseller">Bán chạy nhất</button>
					<button type="button" class="tf-filter-tab" data-filter="sale">Đang ưu đãi</button>
				</div>
				<div class="tf-quick-search">
					<i class="fa fa-search" aria-hidden="true"></i>
					<input type="search" id="home-product-search" value="<c:out value='${param.q}'/>"
						placeholder="Lọc nhanh theo tên, thương hiệu..." aria-label="Lọc nhanh sản phẩm">
				</div>
			</div>

			<div class="row" id="home-product-grid">
				<c:forEach var="product" items="${Product}">
					<div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30 js-product-item"
						 data-sold="${product.productSoldQuantity}"
						 data-discount="${product.discountPercent}"
						 data-search="${fn:toLowerCase(product.productName)} ${fn:toLowerCase(product.productBrand)}">
						<article class="tf-product-card">
							<div>
								<div class="tf-product-thumb">
									<a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}">
										<img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}"
											alt="<c:out value='${product.productName}'/>" loading="lazy">
									</a>
									<c:if test="${product.discountPercent > 0}">
										<span class="tf-tag-sale">-${product.discountPercent}%</span>
									</c:if>
								</div>
								<c:if test="${not empty product.productBrand}">
									<div class="tf-product-brand"><c:out value="${product.productBrand}" /></div>
								</c:if>
								<h3 class="tf-product-title" title="<c:out value='${product.productName}'/>">
									<a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}">
										<c:out value="${product.productName}" />
									</a>
								</h3>
							</div>
							<div>
								<div class="tf-product-price">
									<fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
								</div>
								<div class="tf-product-actions">
									<a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" class="tf-btn-detail">
										Xem chi tiết
									</a>
									<a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${product.productId}"
									   onclick="return handleWishlistGlobal(event, this, ${product.productId});"
									   class="tf-btn-wish" title="Thêm vào yêu thích" aria-label="Thêm vào yêu thích">
										<i class="fa fa-heart-o"></i>
									</a>
								</div>
							</div>
						</article>
					</div>
				</c:forEach>
			</div>

			<div id="home-empty-search" class="tf-card tf-empty" style="display: none;">
				<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-search"></i></div>
				<h3>Không tìm thấy sản phẩm phù hợp</h3>
				<p>Thử tìm với từ khóa khác hoặc nhờ Tư vấn viên AI gợi ý sản phẩm theo tình trạng da của bạn.</p>
				<button type="button" class="tf-btn-outline" onclick="resetHomeFilter()">Xem tất cả sản phẩm</button>
			</div>
		</div>
	</section>

	<%@include file="/common/web/footer.jsp"%>

	<script>
	var activeHomeTab = 'all';

	function applyHomeFilter() {
		var searchInput = document.getElementById('home-product-search');
		var q = searchInput ? (searchInput.value || '').trim().toLowerCase() : '';
		var items = document.querySelectorAll('#home-product-grid .js-product-item');
		var visibleCount = 0;

		items.forEach(function(item) {
			var sold = parseInt(item.getAttribute('data-sold'), 10) || 0;
			var discount = parseInt(item.getAttribute('data-discount'), 10) || 0;
			var hay = item.getAttribute('data-search') || '';

			var matchTab = true;
			if (activeHomeTab === 'bestseller') matchTab = sold >= 90;
			else if (activeHomeTab === 'sale') matchTab = discount > 0;

			var matchQuery = !q || hay.indexOf(q) !== -1;

			if (matchTab && matchQuery) {
				item.style.display = '';
				visibleCount++;
			} else {
				item.style.display = 'none';
			}
		});

		var emptyEl = document.getElementById('home-empty-search');
		if (emptyEl) emptyEl.style.display = visibleCount === 0 ? 'block' : 'none';
	}

	function resetHomeFilter() {
		activeHomeTab = 'all';
		var searchInput = document.getElementById('home-product-search');
		if (searchInput) searchInput.value = '';
		document.querySelectorAll('.tf-filter-tab').forEach(function(b) {
			b.classList.toggle('is-active', b.getAttribute('data-filter') === 'all');
		});
		applyHomeFilter();
	}

	document.addEventListener('DOMContentLoaded', function() {
		var tabs = document.querySelectorAll('.tf-filter-tab');
		tabs.forEach(function(tab) {
			tab.addEventListener('click', function() {
				activeHomeTab = tab.getAttribute('data-filter') || 'all';
				tabs.forEach(function(b) { b.classList.toggle('is-active', b === tab); });
				applyHomeFilter();
			});
		});

		var searchInput = document.getElementById('home-product-search');
		if (searchInput) {
			searchInput.addEventListener('input', applyHomeFilter);
			if (searchInput.value.trim() !== '') {
				applyHomeFilter();
				var sec = document.getElementById('shop-products');
				if (sec) sec.scrollIntoView({ behavior: 'smooth', block: 'start' });
			}
		}
	});
	</script>
</body>
</html>
