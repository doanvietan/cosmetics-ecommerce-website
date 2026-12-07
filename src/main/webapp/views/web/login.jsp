<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Đăng Nhập & Đăng Ký - TheFace Cosmetics</title>
<style>
.auth-section {
	background: #f8f9fb;
	padding: 40px 0 70px;
}

.auth-card {
	background: #ffffff;
	border: 1px solid #e5e7eb;
	border-radius: 14px;
	padding: 32px;
	box-shadow: 0 6px 24px rgba(17, 24, 39, 0.05);
	height: 100%;
}

.auth-card-title {
	margin-bottom: 24px;
}

.auth-card-title h2 {
	font-size: 22px;
	font-weight: 700;
	color: #111827;
	margin: 0 0 6px 0;
}

.auth-card-title p {
	font-size: 13.5px;
	color: #6b7280;
	margin: 0;
}

.auth-field {
	margin-bottom: 16px;
}

.auth-field label {
	display: block;
	font-size: 13.5px;
	font-weight: 600;
	color: #374151;
	margin-bottom: 6px;
}

.auth-field .req {
	color: #e91e63;
}

.auth-input-wrap {
	position: relative;
}

.auth-input {
	width: 100%;
	height: 44px;
	padding: 0 14px;
	border: 1.5px solid #d1d5db;
	border-radius: 8px;
	font-size: 14px;
	color: #111827;
	background: #fff;
	outline: none;
	transition: border-color 0.2s ease, box-shadow 0.2s ease;
	box-sizing: border-box;
}

.auth-input.has-toggle {
	padding-right: 42px;
}

.auth-input:focus {
	border-color: #e91e63;
	box-shadow: 0 0 0 3px rgba(233, 30, 99, 0.1);
}

.auth-input.is-invalid {
	border-color: #dc2626;
}

.auth-input.is-valid {
	border-color: #10b981;
}

.auth-pw-toggle {
	position: absolute;
	right: 10px;
	top: 50%;
	transform: translateY(-50%);
	background: none;
	border: none;
	color: #6b7280;
	cursor: pointer;
	padding: 4px 6px;
	font-size: 15px;
	outline: none;
}

.auth-pw-toggle:hover {
	color: #111827;
}

.auth-hint {
	font-size: 12px;
	color: #6b7280;
	margin-top: 4px;
	display: block;
}

.auth-error-msg {
	font-size: 12px;
	color: #dc2626;
	margin-top: 4px;
	display: none;
	font-weight: 500;
}

.auth-match-msg {
	font-size: 12px;
	margin-top: 4px;
	display: none;
	font-weight: 500;
}

.pw-strength-wrap {
	margin-top: 6px;
	display: none;
}

.pw-strength-bar-bg {
	height: 5px;
	background: #e5e7eb;
	border-radius: 999px;
	overflow: hidden;
}

.pw-strength-bar {
	height: 100%;
	width: 0;
	border-radius: 999px;
	transition: width 0.25s ease, background-color 0.25s ease;
}

.pw-strength-text {
	font-size: 11.5px;
	margin-top: 3px;
	font-weight: 600;
}

.auth-btn-primary {
	background: #e91e63;
	color: #fff;
	border: none;
	height: 44px;
	padding: 0 28px;
	border-radius: 8px;
	font-size: 14.5px;
	font-weight: 600;
	cursor: pointer;
	transition: background 0.2s ease, transform 0.15s ease;
	box-shadow: 0 4px 12px rgba(233, 30, 99, 0.25);
}

.auth-btn-primary:hover {
	background: #d81b60;
	transform: translateY(-1px);
}

.auth-btn-dark {
	background: #1f2937;
	color: #fff;
	border: none;
	height: 46px;
	width: 100%;
	border-radius: 8px;
	font-size: 14.5px;
	font-weight: 600;
	cursor: pointer;
	transition: background 0.2s ease, transform 0.15s ease;
}

.auth-btn-dark:hover {
	background: #111827;
	transform: translateY(-1px);
}

.auth-security-note {
	font-size: 12px;
	color: #6b7280;
	margin-top: 12px;
	text-align: center;
}

.auth-security-note i {
	color: #10b981;
	margin-right: 4px;
}

@media (max-width: 767px) {
	.auth-card {
		padding: 22px 18px;
	}
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<!-- Page Banner Section Start -->
	<div class="page-banner-section section bg-gray" style="padding: 36px 0;">
		<div class="container">
			<div class="row">
				<div class="col">
					<div class="page-banner text-center">
						<h1 style="font-size: 32px; margin-bottom: 8px;">Đăng Nhập & Đăng Ký</h1>
						<ul class="page-breadcrumb">
							<li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
							<li>Tài khoản</li>
						</ul>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- Page Banner Section End -->

	<!--Login Register section start-->
	<div class="auth-section section">
		<div class="container">
			<!-- Alert Messages -->
			<c:if test="${not empty param.message && param.message == 'register_success'}">
				<div class="alert alert-success alert-dismissible fade show mb-4" role="alert" style="border-radius: 10px;">
					<strong><i class="fa fa-check-circle mr-1"></i> Đăng ký thành công!</strong> Tài khoản của bạn đã được tạo và mật khẩu đã được mã hóa bảo mật. Vui lòng đăng nhập để bắt đầu mua sắm.
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>
			<c:if test="${not empty errorMessage}">
				<div class="alert alert-danger alert-dismissible fade show mb-4" role="alert" style="border-radius: 10px;">
					<strong><i class="fa fa-exclamation-circle mr-1"></i> Đăng nhập thất bại:</strong> <c:out value="${errorMessage}" />
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>
			<c:if test="${not empty registerError}">
				<div class="alert alert-danger alert-dismissible fade show mb-4" role="alert" style="border-radius: 10px;">
					<strong><i class="fa fa-exclamation-circle mr-1"></i> Đăng ký thất bại:</strong> <c:out value="${registerError}" />
					<button type="button" class="close" data-dismiss="alert" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
			</c:if>

			<div class="row">
				<!-- Login Form Start -->
				<div class="col-lg-5 col-md-6 mb-4 mb-md-0">
					<div class="auth-card">
						<div class="auth-card-title">
							<h2>Đăng nhập</h2>
							<p>Chào mừng bạn quay lại với TheFace Cosmetics</p>
						</div>
						<form action="${pageContext.request.contextPath}/login" method="post">
							<div class="auth-field">
								<label for="login-username">Tên đăng nhập, Email hoặc SĐT <span class="req">*</span></label>
								<input id="login-username" name="username" value="<c:out value='${param.username}'/>"
									type="text" class="auth-input" placeholder="Nhập tên đăng nhập, email hoặc SĐT" required autocomplete="username">
							</div>
							<div class="auth-field">
								<label for="login-password">Mật khẩu <span class="req">*</span></label>
								<div class="auth-input-wrap">
									<input id="login-password" name="password" value=""
										type="password" class="auth-input has-toggle" placeholder="Nhập mật khẩu" required autocomplete="current-password">
									<button type="button" class="auth-pw-toggle" onclick="togglePasswordVisibility('login-password', this)" aria-label="Hiện/ẩn mật khẩu">
										<i class="fa fa-eye"></i>
									</button>
								</div>
							</div>
							<div style="display: flex; align-items: center; justify-content: space-between; margin: 22px 0 14px;">
								<button type="submit" class="auth-btn-primary">Đăng nhập</button>
								<label style="margin: 0; font-size: 13px; color: #4b5563; cursor: pointer; display: inline-flex; align-items: center; gap: 6px;">
									<input name="rememberme" value="true" type="checkbox"> <span>Ghi nhớ đăng nhập</span>
								</label>
							</div>
						</form>
					</div>
				</div>
				<!-- Login Form End -->

				<!-- Register Form Start -->
				<div class="col-lg-7 col-md-6">
					<div class="auth-card">
						<div class="auth-card-title">
							<h2>Đăng ký tài khoản</h2>
							<p>Tạo tài khoản mới để lưu hồ sơ da và nhận tư vấn mỹ phẩm từ AI</p>
						</div>
						<form id="register-form" action="${pageContext.request.contextPath}/register" method="post" novalidate>
							<div class="row">
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-username">Tên tài khoản <span class="req">*</span></label>
										<input id="reg-username" name="username" value="<c:out value='${regUsername}'/>"
											type="text" class="auth-input" placeholder="Ví dụ: nguyenvan_a" required autocomplete="username">
										<span class="auth-hint">3-30 ký tự, không chứa khoảng trắng</span>
										<span class="auth-error-msg" id="err-username"></span>
									</div>
								</div>
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-email">Địa chỉ Email <span class="req">*</span></label>
										<input id="reg-email" name="email" value="<c:out value='${regEmail}'/>"
											type="email" class="auth-input" placeholder="Ví dụ: email@domain.com" required autocomplete="email">
										<span class="auth-error-msg" id="err-email"></span>
									</div>
								</div>
							</div>

							<div class="row">
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-password">Mật khẩu <span class="req">*</span></label>
										<div class="auth-input-wrap">
											<input id="reg-password" name="password" value=""
												type="password" class="auth-input has-toggle" placeholder="Tối thiểu 6 ký tự" required autocomplete="new-password">
											<button type="button" class="auth-pw-toggle" onclick="togglePasswordVisibility('reg-password', this)" aria-label="Hiện/ẩn mật khẩu">
												<i class="fa fa-eye"></i>
											</button>
										</div>
										<div class="pw-strength-wrap" id="pw-strength-wrap">
											<div class="pw-strength-bar-bg">
												<div class="pw-strength-bar" id="pw-strength-bar"></div>
											</div>
											<div class="pw-strength-text" id="pw-strength-text"></div>
										</div>
										<span class="auth-error-msg" id="err-password"></span>
									</div>
								</div>
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-confirm-password">Nhập lại mật khẩu <span class="req">*</span></label>
										<div class="auth-input-wrap">
											<input id="reg-confirm-password" name="confirmPassword" value=""
												type="password" class="auth-input has-toggle" placeholder="Khớp với mật khẩu trên" required autocomplete="new-password">
											<button type="button" class="auth-pw-toggle" onclick="togglePasswordVisibility('reg-confirm-password', this)" aria-label="Hiện/ẩn mật khẩu">
												<i class="fa fa-eye"></i>
											</button>
										</div>
										<span class="auth-match-msg" id="pw-match-msg"></span>
										<span class="auth-error-msg" id="err-confirm-password"></span>
									</div>
								</div>
							</div>

							<div class="row">
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-phone">Số điện thoại</label>
										<input id="reg-phone" name="phone" value="<c:out value='${regPhone}'/>"
											type="tel" class="auth-input" placeholder="Ví dụ: 0912345678" autocomplete="tel">
										<span class="auth-error-msg" id="err-phone"></span>
									</div>
								</div>
								<div class="col-md-6">
									<div class="auth-field">
										<label for="reg-address">Địa chỉ giao hàng</label>
										<input id="reg-address" name="address" value="<c:out value='${regAddress}'/>"
											type="text" class="auth-input" placeholder="Số nhà, đường, quận/huyện" autocomplete="street-address">
									</div>
								</div>
							</div>

							<div class="mt-2">
								<button type="submit" class="auth-btn-dark">Tạo tài khoản ngay</button>
							</div>
							<div class="auth-security-note">
								<i class="fa fa-shield"></i> Mật khẩu của bạn được mã hóa an toàn bằng chuẩn BCrypt.
							</div>
						</form>
					</div>
				</div>
				<!-- Register Form End -->
			</div>
		</div>
	</div>
	<!--Login Register section end-->

	<%@include file="/common/web/footer.jsp"%>

	<script>
	function togglePasswordVisibility(inputId, btn) {
		var input = document.getElementById(inputId);
		if (!input) return;
		var icon = btn.querySelector('i');
		if (input.type === 'password') {
			input.type = 'text';
			if (icon) icon.className = 'fa fa-eye-slash';
		} else {
			input.type = 'password';
			if (icon) icon.className = 'fa fa-eye';
		}
	}

	(function() {
		var form = document.getElementById('register-form');
		if (!form) return;

		var uInput = document.getElementById('reg-username');
		var eInput = document.getElementById('reg-email');
		var pInput = document.getElementById('reg-password');
		var cpInput = document.getElementById('reg-confirm-password');
		var phInput = document.getElementById('reg-phone');

		var strengthWrap = document.getElementById('pw-strength-wrap');
		var strengthBar = document.getElementById('pw-strength-bar');
		var strengthText = document.getElementById('pw-strength-text');
		var matchMsg = document.getElementById('pw-match-msg');

		var USERNAME_RE = /^[a-zA-Z0-9._-]{3,30}$/;
		var EMAIL_RE = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
		var VN_PHONE_RE = /^(0|\+84)[35789][0-9]{8}$/;

		function setFieldError(input, errId, msg) {
			var errEl = document.getElementById(errId);
			if (msg) {
				input.classList.add('is-invalid');
				input.classList.remove('is-valid');
				if (errEl) {
					errEl.textContent = msg;
					errEl.style.display = 'block';
				}
				return false;
			} else {
				input.classList.remove('is-invalid');
				if (errEl) {
					errEl.textContent = '';
					errEl.style.display = 'none';
				}
				return true;
			}
		}

		function updateStrength() {
			var val = pInput.value || '';
			if (!val) {
				strengthWrap.style.display = 'none';
				return;
			}
			strengthWrap.style.display = 'block';
			var score = 0;
			if (val.length >= 6) score++;
			if (val.length >= 10) score++;
			if (/[A-Z]/.test(val) && /[a-z]/.test(val)) score++;
			if (/[0-9]/.test(val)) score++;
			if (/[^A-Za-z0-9]/.test(val)) score++;

			if (val.length < 6 || score <= 1) {
				strengthBar.style.width = '30%';
				strengthBar.style.backgroundColor = '#dc2626';
				strengthText.style.color = '#dc2626';
				strengthText.textContent = 'Độ mạnh: Yếu (cần ít nhất 6 ký tự)';
			} else if (score <= 3) {
				strengthBar.style.width = '65%';
				strengthBar.style.backgroundColor = '#f59e0b';
				strengthText.style.color = '#d97706';
				strengthText.textContent = 'Độ mạnh: Trung bình';
			} else {
				strengthBar.style.width = '100%';
				strengthBar.style.backgroundColor = '#10b981';
				strengthText.style.color = '#059669';
				strengthText.textContent = 'Độ mạnh: Mạnh';
			}
		}

		function updateConfirmMatch() {
			var p = pInput.value || '';
			var cp = cpInput.value || '';
			if (!cp) {
				matchMsg.style.display = 'none';
				cpInput.classList.remove('is-valid', 'is-invalid');
				return;
			}
			matchMsg.style.display = 'block';
			if (p === cp) {
				matchMsg.style.color = '#059669';
				matchMsg.textContent = '✓ Mật khẩu xác nhận khớp';
				cpInput.classList.remove('is-invalid');
				cpInput.classList.add('is-valid');
				setFieldError(cpInput, 'err-confirm-password', '');
			} else {
				matchMsg.style.color = '#dc2626';
				matchMsg.textContent = '✗ Mật khẩu xác nhận chưa khớp';
				cpInput.classList.remove('is-valid');
				cpInput.classList.add('is-invalid');
			}
		}

		pInput.addEventListener('input', function() {
			updateStrength();
			if (cpInput.value) updateConfirmMatch();
			setFieldError(pInput, 'err-password', '');
		});

		cpInput.addEventListener('input', updateConfirmMatch);
		uInput.addEventListener('input', function() { setFieldError(uInput, 'err-username', ''); });
		eInput.addEventListener('input', function() { setFieldError(eInput, 'err-email', ''); });
		phInput.addEventListener('input', function() { setFieldError(phInput, 'err-phone', ''); });

		form.addEventListener('submit', function(e) {
			var valid = true;

			var u = (uInput.value || '').trim();
			if (!u) {
				valid = setFieldError(uInput, 'err-username', 'Vui lòng nhập tên tài khoản.') && valid;
			} else if (!USERNAME_RE.test(u)) {
				valid = setFieldError(uInput, 'err-username', 'Tên tài khoản từ 3-30 ký tự, không khoảng trắng hoặc ký tự đặc biệt.') && valid;
			} else {
				setFieldError(uInput, 'err-username', '');
			}

			var em = (eInput.value || '').trim();
			if (!em) {
				valid = setFieldError(eInput, 'err-email', 'Vui lòng nhập địa chỉ email.') && valid;
			} else if (!EMAIL_RE.test(em)) {
				valid = setFieldError(eInput, 'err-email', 'Địa chỉ email không đúng định dạng.') && valid;
			} else {
				setFieldError(eInput, 'err-email', '');
			}

			var pw = pInput.value || '';
			if (!pw) {
				valid = setFieldError(pInput, 'err-password', 'Vui lòng nhập mật khẩu.') && valid;
			} else if (pw.length < 6 || pw.length > 64) {
				valid = setFieldError(pInput, 'err-password', 'Mật khẩu phải từ 6 đến 64 ký tự.') && valid;
			} else if (!pw.trim()) {
				valid = setFieldError(pInput, 'err-password', 'Mật khẩu không được chỉ chứa khoảng trắng.') && valid;
			} else {
				setFieldError(pInput, 'err-password', '');
			}

			var cpw = cpInput.value || '';
			if (!cpw) {
				valid = setFieldError(cpInput, 'err-confirm-password', 'Vui lòng nhập lại mật khẩu.') && valid;
			} else if (pw !== cpw) {
				valid = setFieldError(cpInput, 'err-confirm-password', 'Mật khẩu xác nhận không trùng khớp.') && valid;
			} else {
				setFieldError(cpInput, 'err-confirm-password', '');
			}

			var ph = (phInput.value || '').replace(/[\s.-]/g, '').trim();
			if (ph && !VN_PHONE_RE.test(ph)) {
				valid = setFieldError(phInput, 'err-phone', 'Số điện thoại không hợp lệ (10 số, bắt đầu 03/05/07/08/09).') && valid;
			} else {
				setFieldError(phInput, 'err-phone', '');
			}

			if (!valid) {
				e.preventDefault();
			}
		});
	})();
	</script>
</body>
</html>
