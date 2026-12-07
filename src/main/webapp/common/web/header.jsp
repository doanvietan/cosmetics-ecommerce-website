<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="">

<!-- Favicon (nếu dùng) -->
<!-- <link href="<c:url value='/assets/images/favicon.ico' />" type="image/x-icon" rel="shortcut icon"> -->

<!-- FontAwesome -->
<script src="https://kit.fontawesome.com/8c204d0fdf.js" crossorigin="anonymous"></script>

<!-- CSS files -->
<link rel="stylesheet"
	href="<c:url value='/template/web/css/bootstrap.min.css'/>">
<link rel="stylesheet"
	href="<c:url value='/template/web/css/iconfont.min.css'/>">
<link rel="stylesheet"
	href="<c:url value='/template/web/css/plugins.css'/>">
<link rel="stylesheet"
	href="<c:url value='/template/web/css/helper.css'/>">
<link rel="stylesheet"
	href="<c:url value='/template/web/css/style.css?v=20261208'/>">

<!-- Modernizr -->
<script src="<c:url value='/assets/js/vendor/modernizr-2.8.3.min.js'/>"></script>
<!-- jQuery (loaded in head for early availability in all views) -->
<script src="<c:url value='/template/web/js/vendor/jquery-1.12.4.min.js'/>"></script>

<title>TheFace - Mỹ phẩm chính hãng & AI</title>
</head>
<body>
	<header class="header header-transparent header-sticky">
		<div class="header-top">
			<div class="container">
				<div class="row align-items-center">
					<div
						class="col-xl-6 col-lg-8 d-flex flex-wrap justify-content-lg-start justify-content-center align-items-center">
						<!--Links start-->
						<div class="header-top-links">
							<ul>
								<li><a href="#"><i class="fa fa-phone"></i>0868421280</a></li>
								<li><a href="#"><i class="fa fa-envelope-open-o"></i>dadep@gmail.com</a></li>
							</ul>
						</div>
						<!--Links end-->
					</div>
					<div class="col-xl-6 col-lg-4">
						<div
							class="ht-right d-flex justify-content-lg-end justify-content-center">
							<ul class="ht-us-menu d-flex">
								<c:choose>
									<c:when test="${not empty sessionScope.userId}">
										<li><a href="#"><i class="fa fa-user-circle-o"></i> ${sessionScope.userName}</a>
											<ul class="ht-dropdown right">
												<li><a href="<c:url value='/skin-profile'/>"><i class="fa fa-magic"></i> Hồ sơ da</a></li>
												<li><a href="<c:url value='/wishlist'/>"><i class="fa fa-heart-o"></i> Yêu thích</a></li>
												<li><a href="<c:url value='/order'/>"><i class="fa fa-shopping-bag"></i> Đơn mua</a></li>
												<c:if test="${sessionScope.userRole == 'admin'}">
													<li><a href="<c:url value='/admin-dashboard'/>" style="color: #ff9800; font-weight: 600;"><i class="fa fa-tachometer"></i> Trang Quản trị</a></li>
												</c:if>
												<li><a href="<c:url value='/home?action=logout'/>" style="color: #e91e63;"><i class="fa fa-sign-out"></i> Đăng xuất</a></li>
											</ul>
										</li>
									</c:when>
									<c:otherwise>
										<li><a href="<c:url value='/login'/>"><i class="fa fa-sign-in"></i> Đăng nhập / Đăng ký</a></li>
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

					<!--Logo start-->
					<div class="col-lg-3 col-md-3 col-6 order-lg-1 order-md-1 order-1">
						<div class="logo">
							<a href="<c:url value='/home'/>"><img
								src="<c:url value='/template/web/images/img_1.png'/>"
								alt="TheFace Cosmetics"
								style="max-height: 52px !important; max-width: 160px !important; height: 52px; width: auto; object-fit: contain; display: block;"></a>
						</div>
					</div>
					<!--Logo end-->

					<!--Menu start-->
					<div
						class="col-lg-6 col-md-6 col-12 order-lg-2 order-md-2 order-3 d-flex justify-content-center">
						<nav class="main-menu">
							<ul>
								<li><a href="<c:url value='/home'/>">Home</a></li>
								<li><a href="<c:url value='/skin-profile'/>">Hồ sơ da</a></li>
								<li><a href="<c:url value='/wishlist'/>">Yêu thích</a></li>
								<li><a href="<c:url value='/order'/>">Order</a></li>
							</ul>
						</nav>
					</div>
					<!--Menu end-->

					<!--Search Cart Start-->
					<div
						class="col-lg-3 col-md-3 col-6 order-lg-3 order-md-3 order-2 d-flex justify-content-end">
						<div class="header-search">
							<button class="header-search-toggle">
								<i class="fa fa-search"></i>
							</button>
							<div class="header-search-form">
								<form action="#">
									<input type="text" placeholder="Type and hit enter">
									<button>
										<i class="fa fa-search"></i>
									</button>
								</form>
							</div>
						</div>
						<div class="header-cart">
							<a href="<c:url value='/cart'/>" title="Giỏ hàng"><i
								class="fa fa-shopping-cart"></i><span id="header-cart-badge" style="${empty cartItemCount || cartItemCount == 0 ? 'display:none;' : ''}">${not empty cartItemCount ? cartItemCount : 0}</span></a>
						</div>
					</div>
					<!--Search Cart End-->
				</div>

				<!--Mobile Menu start-->
				<div class="row">
					<div class="col-12 d-flex d-lg-none">
						<div class="mobile-menu"></div>
					</div>
				</div>
				<!--Mobile Menu end-->
			</div>
		</div>
	</header>
</body>