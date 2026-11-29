<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>
	
	<!-- Page Banner Section Start -->
	<div class="page-banner-section section bg-gray">
		<div class="container">
			<div class="row">
				<div class="col">
					<div class="page-banner text-center">
						<h1>Login Register</h1>
						<ul class="page-breadcrumb">
							<li><a href="${pageContext.request.contextPath}/index">Home</a></li>
							<li>Login Register</li>
						</ul>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- Page Banner Section End -->

	<!--Login Register section start-->
	<div
		class="login-register-section section pt-30 pt-lg-80 pt-md-70 pt-sm-60 pt-xs-50 pb-70 pb-lg-50 pb-md-40 pb-sm-30 pb-xs-20">
		<div class="container">
			<!-- Alert Messages -->
			<c:if test="${not empty param.message && param.message == 'register_success'}">
				<div class="alert alert-success alert-dismissible fade show" role="alert" style="border-radius: 8px;">
					<strong>🎉 Đăng ký thành công!</strong> Tài khoản của bạn đã được tạo. Vui lòng đăng nhập để bắt đầu trải nghiệm mua sắm và nhận tư vấn AI.
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>
			<c:if test="${not empty errorMessage}">
				<div class="alert alert-danger alert-dismissible fade show" role="alert" style="border-radius: 8px;">
					<strong>⚠️ Đăng nhập thất bại:</strong> ${errorMessage}
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>
			<c:if test="${not empty registerError}">
				<div class="alert alert-danger alert-dismissible fade show" role="alert" style="border-radius: 8px;">
					<strong>⚠️ Đăng ký thất bại:</strong> ${registerError}
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>

			<div class="row">
				<!--Login Form Start-->
				<div class="col-md-6 col-sm-6">
					<div class="customer-login-register" style="box-shadow: 0 4px 15px rgba(0,0,0,0.06); padding: 30px; border-radius: 12px; background: #fff; height: 100%;">
						<div class="form-login-title mb-25">
							<h2 style="font-weight: 700; color: #222;">Đăng nhập</h2>
							<p style="color: #777; font-size: 13.5px; margin-top: 5px;">Chào mừng bạn quay lại với TheFace Cosmetics</p>
						</div>
						<div class="login-form">
							<form action="login" method="post">
								<div class="form-fild">
									<p>
										<label style="font-weight: 600;">Tên đăng nhập, Email hoặc SĐT <span class="required" style="color: #e91e63;">*</span></label>
									</p>
									<input name="username" value="${param.username}" type="text" placeholder="Nhập tên đăng nhập hoặc email" required style="border-radius: 6px;">
								</div>
								<div class="form-fild">
									<p>
										<label style="font-weight: 600;">Mật khẩu <span class="required" style="color: #e91e63;">*</span></label>
									</p>
									<input name="password" value="" type="password" placeholder="Nhập mật khẩu" required style="border-radius: 6px;">
								</div>
								<div class="login-submit" style="display: flex; align-items: center; justify-content: space-between; margin-top: 20px;">
									<button type="submit" class="btn" style="background: #e91e63; color: #fff; border: none; padding: 10px 28px; border-radius: 6px; font-weight: 600;">Đăng nhập</button>
									<label style="margin: 0; font-size: 13px; color: #666; cursor: pointer;">
										<input class="checkbox" name="rememberme" value="true" type="checkbox"> <span>Ghi nhớ đăng nhập</span>
									</label>
								</div>
								<div class="lost-password mt-20" style="font-size: 13px;">
									<a href="#" style="color: #e91e63;">Quên mật khẩu?</a>
								</div>
							</form>
						</div>
					</div>
				</div>
				<!--Login Form End-->

				<!--Register Form Start-->
				<div class="col-md-6 col-sm-6">
					<div class="customer-login-register register-pt-0" style="box-shadow: 0 4px 15px rgba(0,0,0,0.06); padding: 30px; border-radius: 12px; background: #fff; height: 100%;">
						<div class="form-register-title mb-25">
							<h2 style="font-weight: 700; color: #222;">Đăng ký tài khoản</h2>
							<p style="color: #777; font-size: 13.5px; margin-top: 5px;">Tạo tài khoản để cá nhân hóa tư vấn da liễu bằng AI</p>
						</div>
						<div class="register-form">
							<form action="register" method="post">
								<div class="form-fild">
									<p>
										<label style="font-weight: 600;">Tên tài khoản <span class="required" style="color: #e91e63;">*</span></label>
									</p>
									<input name="username" value="${regUsername}" type="text" placeholder="Ví dụ: nguyenvan_a" required style="border-radius: 6px;">
								</div>
								<div class="form-fild">
									<p>
										<label style="font-weight: 600;">Địa chỉ Email <span class="required" style="color: #e91e63;">*</span></label>
									</p>
									<input name="email" value="${regEmail}" type="email" placeholder="Ví dụ: email@domain.com" required style="border-radius: 6px;">
								</div>
								<div class="row">
									<div class="col-md-6">
										<div class="form-fild">
											<p>
												<label style="font-weight: 600;">Mật khẩu <span class="required" style="color: #e91e63;">*</span></label>
											</p>
											<input name="password" value="" type="password" placeholder="Tối thiểu 6 ký tự" required style="border-radius: 6px;">
										</div>
									</div>
									<div class="col-md-6">
										<div class="form-fild">
											<p>
												<label style="font-weight: 600;">Nhập lại mật khẩu <span class="required" style="color: #e91e63;">*</span></label>
											</p>
											<input name="confirmPassword" value="" type="password" placeholder="Khớp với mật khẩu trên" required style="border-radius: 6px;">
										</div>
									</div>
								</div>
								<div class="row">
									<div class="col-md-6">
										<div class="form-fild">
											<p>
												<label style="font-weight: 600;">Số điện thoại</label>
											</p>
											<input name="phone" value="${regPhone}" type="text" placeholder="Ví dụ: 0912345678" style="border-radius: 6px;">
										</div>
									</div>
									<div class="col-md-6">
										<div class="form-fild">
											<p>
												<label style="font-weight: 600;">Địa chỉ giao hàng</label>
											</p>
											<input name="address" value="${regAddress}" type="text" placeholder="Số nhà, đường, quận/huyện" style="border-radius: 6px;">
										</div>
									</div>
								</div>
								<div class="register-submit mt-10">
									<button type="submit" class="btn" style="background: #333; color: #fff; border: none; padding: 10px 28px; border-radius: 6px; font-weight: 600; width: 100%;">Tạo tài khoản ngay</button>
								</div>
							</form>
						</div>
					</div>
				</div>
				<!--Register Form End-->
			</div>
		</div>
	</div>
	<!--Login Register section end-->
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
						<a href="#"><img
							src="${pageContext.request.contextPath}/assets/images/brands/brand-1.png"
							alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img
							src="${pageContext.request.contextPath}/assets/images/brands/brand-2.png"
							alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img
							src="${pageContext.request.contextPath}/assets/images/brands/brand-3.png"
							alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img
							src="${pageContext.request.contextPath}/assets/images/brands/brand-4.png"
							alt=""></a>
					</div>
					<div class="brand col">
						<a href="#"><img
							src="${pageContext.request.contextPath}/assets/images/brands/brand-5.png"
							alt=""></a>
					</div>
				</div>
				<!--Brand Slider end-->
			</div>
		</div>
	</div>



	<%@include file="/common/web/footer.jsp"%>
</body>
</html>