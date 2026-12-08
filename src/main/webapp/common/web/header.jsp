<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Google Fonts: Plus Jakarta Sans -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<!-- FontAwesome -->
<script src="https://kit.fontawesome.com/8c204d0fdf.js" crossorigin="anonymous"></script>

<!-- CSS files -->
<link rel="stylesheet" href="<c:url value='/template/web/css/bootstrap.min.css'/>">
<link rel="stylesheet" href="<c:url value='/template/web/css/iconfont.min.css'/>">
<link rel="stylesheet" href="<c:url value='/template/web/css/plugins.css'/>">
<link rel="stylesheet" href="<c:url value='/template/web/css/helper.css'/>">
<link rel="stylesheet" href="<c:url value='/template/web/css/style.css?v=20261209'/>">
<link rel="stylesheet" href="<c:url value='/template/web/css/theface-pro.css?v=20261209'/>">

<!-- jQuery -->
<script src="<c:url value='/template/web/js/vendor/jquery-1.12.4.min.js'/>"></script>

<c:set var="currentUri" value="${requestScope['jakarta.servlet.forward.request_uri'] != null ? requestScope['jakarta.servlet.forward.request_uri'] : pageContext.request.requestURI}" />
<c:set var="ctxPath" value="${pageContext.request.contextPath}" />
<header class="header header-sticky">
	<div class="header-top">
		<div class="container">
			<div class="row align-items-center justify-content-between flex-nowrap">
				<div class="col-auto d-flex align-items-center">
					<div class="header-top-links">
						<ul>
							<li><a href="tel:0868421280"><i class="fa fa-phone"></i> <span>0868 421 280</span></a></li>
							<li class="d-none d-sm-inline-flex"><a href="mailto:dadep@gmail.com"><i class="fa fa-envelope-open-o"></i> <span>dadep@gmail.com</span></a></li>
						</ul>
					</div>
				</div>
				<div class="col-auto">
					<div class="ht-right d-flex justify-content-end align-items-center">
						<ul class="ht-us-menu d-flex align-items-center">
							<c:choose>
								<c:when test="${not empty sessionScope.userId}">
									<li class="has-dropdown">
										<a href="javascript:void(0);" aria-haspopup="true">
											<i class="fa fa-user-circle-o"></i>
											<span><c:out value="${sessionScope.userName}"/></span>
											<i class="fa fa-angle-down tf-caret"></i>
										</a>
										<ul class="ht-dropdown right">
											<li><a href="<c:url value='/skin-profile'/>"><i class="fa fa-magic"></i> Hồ sơ da AI</a></li>
											<li><a href="<c:url value='/wishlist'/>"><i class="fa fa-heart-o"></i> Yêu thích</a></li>
											<li><a href="<c:url value='/order'/>"><i class="fa fa-shopping-bag"></i> Đơn mua của tôi</a></li>
											<c:if test="${sessionScope.userRole == 'admin'}">
												<li><a href="<c:url value='/admin-dashboard'/>" style="color: #d97706 !important; font-weight: 700 !important;"><i class="fa fa-tachometer"></i> Quản trị hệ thống</a></li>
											</c:if>
											<li><a href="<c:url value='/home?action=logout'/>" style="color: #e91e63 !important; font-weight: 600 !important;"><i class="fa fa-sign-out"></i> Đăng xuất</a></li>
										</ul>
									</li>
								</c:when>
								<c:otherwise>
									<li><a href="<c:url value='/login'/>"><i class="fa fa-sign-in"></i> <span>Đăng nhập / Đăng ký</span></a></li>
								</c:otherwise>
							</c:choose>
						</ul>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="header-bottom menu-right">
		<div class="container">
			<div class="row align-items-center">
				<!-- Logo -->
				<div class="col-lg-3 col-6">
					<div class="logo">
						<a href="<c:url value='/home'/>">
							<img src="<c:url value='/template/web/images/img_1.png'/>"
								alt="TheFace Cosmetics"
								style="max-height: 48px !important; max-width: 156px !important; height: 48px; width: auto; object-fit: contain; display: block;">
						</a>
					</div>
				</div>

				<!-- Main Navigation -->
				<div class="col-lg-6 d-none d-lg-flex justify-content-center">
					<nav class="main-menu" aria-label="Điều hướng chính">
						<ul>
							<li><a href="<c:url value='/home'/>" class="${fn:endsWith(currentUri, '/home') || fn:endsWith(currentUri, '/home.jsp') || currentUri == ctxPath || currentUri == ctxPath.concat('/') ? 'is-active' : ''}">Trang chủ</a></li>
							<li><a href="<c:url value='/skin-profile'/>" class="${fn:contains(currentUri, 'skin-profile') ? 'is-active' : ''}">Hồ sơ da</a></li>
							<li><a href="<c:url value='/wishlist'/>" class="${fn:contains(currentUri, 'wishlist') ? 'is-active' : ''}">Yêu thích</a></li>
							<li><a href="<c:url value='/order'/>" class="${fn:contains(currentUri, '/order') && !fn:contains(currentUri, 'admin') ? 'is-active' : ''}">Đơn mua</a></li>
						</ul>
					</nav>
				</div>

				<!-- Search & Cart -->
				<div class="col-lg-3 col-6 d-flex justify-content-end align-items-center">
					<div class="header-search">
						<button class="header-search-toggle" type="button" aria-label="Tìm kiếm mỹ phẩm" title="Tìm kiếm">
							<i class="fa fa-search"></i>
						</button>
						<div class="header-search-form">
							<form action="<c:url value='/home'/>" method="get">
								<input type="text" name="q" value="<c:out value='${param.q}'/>" placeholder="Tìm tên sản phẩm, thương hiệu..." aria-label="Từ khóa tìm kiếm">
								<button type="submit" aria-label="Thực hiện tìm kiếm">
									<i class="fa fa-search"></i>
								</button>
							</form>
						</div>
					</div>
					<div class="header-cart">
						<a href="<c:url value='/cart'/>" class="${fn:contains(currentUri, '/cart') ? 'is-active' : ''}" title="Giỏ hàng" aria-label="Giỏ hàng">
							<i class="fa fa-shopping-cart"></i>
							<span id="header-cart-badge" style="${empty cartItemCount || cartItemCount == 0 ? 'display:none;' : ''}">${not empty cartItemCount ? cartItemCount : 0}</span>
						</a>
					</div>
				</div>
			</div>

			<!-- Mobile Menu -->
			<div class="row">
				<div class="col-12 d-flex d-lg-none">
					<div class="mobile-menu"></div>
				</div>
			</div>
		</div>
	</div>
</header>
