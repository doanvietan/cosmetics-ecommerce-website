<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thanh Toán Chuyển Khoản VietQR - Đơn #${order.orderId}</title>
<style>
:root {
	--pay-bg: #f8f9fb;
	--pay-surface: #ffffff;
	--pay-border: #e5e7eb;
	--pay-text: #111827;
	--pay-secondary: #4b5563;
	--pay-muted: #6b7280;
	--pay-primary: #e91e63;
	--pay-primary-hover: #d81b60;
	--pay-primary-soft: #fff5f8;
	--pay-success: #059669;
	--pay-success-soft: #ecfdf5;
	--pay-info: #0284c7;
	--pay-info-soft: #f0f9ff;
}

.pay-page {
	background: var(--pay-bg);
	padding: 32px 0 72px;
	min-height: calc(100vh - 180px);
	color: var(--pay-text);
}

.pay-container {
	max-width: 1020px;
	margin: 0 auto;
	padding: 0 16px;
}

.pay-topbar {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 16px;
	margin-bottom: 24px;
}

.pay-heading h1 {
	font-size: 24px;
	font-weight: 700;
	color: var(--pay-text);
	margin: 0 0 4px 0;
}

.pay-heading p {
	font-size: 14px;
	color: var(--pay-secondary);
	margin: 0;
}

.pay-steps {
	display: flex;
	align-items: center;
	gap: 10px;
	list-style: none;
	margin: 0;
	padding: 0;
}

.pay-step {
	display: inline-flex;
	align-items: center;
	gap: 7px;
	font-size: 13.5px;
	font-weight: 500;
	color: var(--pay-muted);
}

.pay-step-num {
	width: 24px;
	height: 24px;
	border-radius: 50%;
	background: #e5e7eb;
	color: var(--pay-secondary);
	font-size: 12px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	justify-content: center;
}

.pay-step.is-done .pay-step-num {
	background: var(--pay-success-soft);
	color: var(--pay-success);
}

.pay-step.is-active {
	color: var(--pay-text);
	font-weight: 700;
}

.pay-step.is-active .pay-step-num {
	background: var(--pay-primary);
	color: #fff;
}

.pay-card {
	background: var(--pay-surface);
	border: 1px solid var(--pay-border);
	border-radius: 16px;
	padding: 26px;
	box-shadow: 0 4px 20px rgba(17, 24, 39, 0.04);
	margin-bottom: 20px;
}

/* QR Column */
.pay-qr-panel {
	text-align: center;
}

.pay-qr-badge {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	background: var(--pay-info-soft);
	color: var(--pay-info);
	font-size: 12px;
	font-weight: 700;
	padding: 5px 12px;
	border-radius: 999px;
	margin-bottom: 14px;
}

.pay-qr-frame {
	background: #ffffff;
	border: 1.5px solid var(--pay-border);
	border-radius: 14px;
	padding: 14px;
	display: inline-block;
	max-width: 100%;
	box-shadow: 0 4px 14px rgba(0, 0, 0, 0.04);
}

.pay-qr-img {
	width: 280px;
	max-width: 100%;
	height: auto;
	display: block;
	border-radius: 8px;
}

.pay-live-status {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
	margin-top: 16px;
	padding: 9px 16px;
	border-radius: 999px;
	background: #fffbeb;
	border: 1px solid #fde68a;
	color: #92400e;
	font-size: 13px;
	font-weight: 600;
}

.pay-pulse-dot {
	width: 9px;
	height: 9px;
	border-radius: 50%;
	background: #f59e0b;
	animation: payPulse 1.5s infinite;
	flex-shrink: 0;
}

@keyframes payPulse {
	0% { box-shadow: 0 0 0 0 rgba(245, 158, 11, 0.55); }
	70% { box-shadow: 0 0 0 8px rgba(245, 158, 11, 0); }
	100% { box-shadow: 0 0 0 0 rgba(245, 158, 11, 0); }
}

.pay-countdown {
	margin-top: 10px;
	font-size: 13px;
	color: var(--pay-muted);
}

.pay-countdown strong {
	color: var(--pay-text);
	font-variant-numeric: tabular-nums;
}

.pay-qr-actions {
	display: flex;
	justify-content: center;
	gap: 10px;
	flex-wrap: wrap;
	margin-top: 16px;
}

.pay-btn-outline {
	background: #fff;
	border: 1.5px solid #d1d5db;
	color: #374151;
	border-radius: 10px;
	padding: 9px 16px;
	font-size: 13.5px;
	font-weight: 600;
	cursor: pointer;
	text-decoration: none !important;
	display: inline-flex;
	align-items: center;
	gap: 6px;
	transition: border-color 0.18s ease, color 0.18s ease, background 0.18s ease;
}

.pay-btn-outline:hover {
	border-color: var(--pay-primary);
	color: var(--pay-primary);
	background: var(--pay-primary-soft);
}

/* Transfer Info Table */
.pay-section-title {
	font-size: 16.5px;
	font-weight: 700;
	color: var(--pay-text);
	margin: 0 0 16px 0;
	display: flex;
	align-items: center;
	gap: 8px;
}

.pay-info-list {
	border: 1px solid var(--pay-border);
	border-radius: 12px;
	overflow: hidden;
	margin-bottom: 16px;
}

.pay-info-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	padding: 13px 16px;
	background: #fff;
	border-bottom: 1px solid #f3f4f6;
}

.pay-info-row:last-child {
	border-bottom: none;
}

.pay-info-label {
	font-size: 13.5px;
	color: var(--pay-secondary);
}

.pay-info-val-wrap {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	text-align: right;
}

.pay-info-val {
	font-size: 14.5px;
	font-weight: 700;
	color: var(--pay-text);
}

.pay-info-val.is-amount {
	font-size: 17px;
	color: var(--pay-primary);
}

.pay-info-val.is-code {
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	font-size: 15px;
	color: var(--pay-primary);
	background: var(--pay-primary-soft);
	padding: 3px 10px;
	border-radius: 6px;
	border: 1px solid #fbcfe8;
}

.pay-copy-btn {
	background: #f3f4f6;
	border: 1px solid #d1d5db;
	color: #374151;
	border-radius: 7px;
	padding: 4px 10px;
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.18s ease;
	white-space: nowrap;
}

.pay-copy-btn:hover {
	background: var(--pay-primary);
	border-color: var(--pay-primary);
	color: #fff;
}

.pay-note-box {
	background: #f9fafb;
	border: 1px solid var(--pay-border);
	border-radius: 10px;
	padding: 12px 14px;
	font-size: 13px;
	color: var(--pay-secondary);
	line-height: 1.5;
	margin-bottom: 18px;
}

/* Demo Simulation Box */
.pay-demo-box {
	background: #f0fdf4;
	border: 1.5px dashed #86efac;
	border-radius: 12px;
	padding: 16px;
	margin-top: 16px;
}

.pay-demo-title {
	font-size: 13.5px;
	font-weight: 700;
	color: #166534;
	margin: 0 0 6px 0;
	display: flex;
	align-items: center;
	gap: 6px;
}

.pay-demo-desc {
	font-size: 12.5px;
	color: #15803d;
	margin: 0 0 12px 0;
	line-height: 1.45;
}

.pay-btn-demo {
	background: #059669;
	color: #fff;
	border: none;
	border-radius: 10px;
	padding: 10px 18px;
	font-size: 13.5px;
	font-weight: 700;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	gap: 7px;
	transition: background 0.18s ease, transform 0.15s ease;
}

.pay-btn-demo:hover:not(:disabled) {
	background: #047857;
	transform: translateY(-1px);
}

.pay-btn-demo:disabled {
	opacity: 0.7;
	cursor: not-allowed;
}

/* Order Items Mini List */
.pay-order-items {
	list-style: none;
	margin: 0;
	padding: 0;
}

.pay-order-item {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	padding: 8px 0;
	font-size: 13.5px;
	border-bottom: 1px solid #f3f4f6;
}

.pay-order-item:last-child {
	border-bottom: none;
}

/* Success State */
.pay-success-card {
	text-align: center;
	max-width: 560px;
	margin: 16px auto;
	padding: 44px 28px;
}

.pay-success-icon {
	width: 68px;
	height: 68px;
	border-radius: 50%;
	background: var(--pay-success-soft);
	color: var(--pay-success);
	display: inline-flex;
	align-items: center;
	justify-content: center;
	margin-bottom: 18px;
}

.pay-success-card h2 {
	font-size: 22px;
	font-weight: 700;
	color: var(--pay-text);
	margin: 0 0 8px 0;
}

.pay-success-card p {
	font-size: 14.5px;
	color: var(--pay-secondary);
	margin: 0 0 24px 0;
	line-height: 1.55;
}

.pay-btn-primary {
	background: var(--pay-primary);
	color: #fff !important;
	border: none;
	border-radius: 10px;
	padding: 11px 24px;
	font-size: 14.5px;
	font-weight: 700;
	text-decoration: none !important;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	transition: background 0.18s ease;
}

.pay-btn-primary:hover {
	background: var(--pay-primary-hover);
}

@media (max-width: 767px) {
	.pay-card {
		padding: 18px 16px;
	}
	.pay-info-row {
		flex-direction: column;
		align-items: flex-start;
		gap: 6px;
	}
}

@media (prefers-reduced-motion: reduce) {
	.pay-pulse-dot {
		animation: none;
	}
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="pay-page">
		<div class="pay-container">
			<div class="pay-topbar">
				<div class="pay-heading">
					<h1>Thanh toán đơn hàng #${order.orderId}</h1>
					<p>Quét mã VietQR bằng ứng dụng ngân hàng để thanh toán nhanh chóng, chính xác.</p>
				</div>

				<ol class="pay-steps" aria-label="Tiến trình thanh toán">
					<li class="pay-step is-done">
						<span class="pay-step-num" aria-hidden="true">✓</span>
						<span>Giỏ hàng</span>
					</li>
					<li class="pay-step is-done">
						<span class="pay-step-num" aria-hidden="true">✓</span>
						<span>Đặt hàng</span>
					</li>
					<li class="pay-step is-active" aria-current="step">
						<span class="pay-step-num">3</span>
						<span>Chuyển khoản QR</span>
					</li>
				</ol>
			</div>

			<!-- Success View (shown initially if already paid, or switched dynamically via JS polling) -->
			<div id="pay-success-view" class="pay-card pay-success-card" style="${isPaid ? '' : 'display:none;'}">
				<div class="pay-success-icon" aria-hidden="true">
					<svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
				</div>
				<h2>Thanh toán thành công!</h2>
				<p>
					Hệ thống đã nhận đủ <strong style="color: #e91e63;"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> VNĐ</strong>
					cho đơn hàng <strong>#${order.orderId}</strong>. Đơn hàng của bạn đã được chuyển sang trạng thái <strong>Đang xử lý</strong>.
				</p>
				<div style="display: flex; justify-content: center; gap: 12px; flex-wrap: wrap;">
					<a href="${pageContext.request.contextPath}/order" class="pay-btn-primary">Xem đơn hàng của tôi</a>
					<a href="${pageContext.request.contextPath}/home" class="pay-btn-outline">Tiếp tục mua sắm</a>
				</div>
			</div>

			<!-- Pending QR View -->
			<div id="pay-pending-view" style="${isPaid ? 'display:none;' : ''}">
				<div class="row">
					<!-- Left: QR Code -->
					<div class="col-lg-5 mb-4 mb-lg-0">
						<div class="pay-card pay-qr-panel">
							<div class="pay-qr-badge">
								<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" aria-hidden="true"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><path d="M14 14h3v3h-3zM18 18h3v3h-3z"/></svg>
								<span>VietQR Napas 247 · Tự động xác nhận</span>
							</div>

							<div>
								<div class="pay-qr-frame">
									<img class="pay-qr-img" src="${qrUrl}" alt="Mã VietQR thanh toán đơn hàng #${order.orderId}">
								</div>
							</div>

							<div class="pay-live-status" id="pay-status-pill" role="status" aria-live="polite">
								<span class="pay-pulse-dot" aria-hidden="true"></span>
								<span>Đang chờ hệ thống xác nhận chuyển khoản...</span>
							</div>

							<div class="pay-countdown">
								Mã QR có hiệu lực trong: <strong id="pay-timer">15:00</strong>
							</div>

							<div class="pay-qr-actions">
								<button type="button" class="pay-btn-outline" id="btn-check-now" onclick="checkPaymentStatusNow(true)">
									<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/></svg>
									<span>Kiểm tra giao dịch</span>
								</button>
								<a href="${qrUrl}" download="VietQR-DonHang-${order.orderId}.png" target="_blank" class="pay-btn-outline">
									<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
									<span>Mở / Tải mã QR</span>
								</a>
							</div>
						</div>
					</div>

					<!-- Right: Transfer Details & Order Items -->
					<div class="col-lg-7">
						<div class="pay-card">
							<h2 class="pay-section-title">
								<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#e91e63" stroke-width="2" aria-hidden="true"><rect x="1" y="4" width="22" height="16" rx="2" ry="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
								Thông tin chuyển khoản thủ công
							</h2>

							<div class="pay-info-list">
								<div class="pay-info-row">
									<span class="pay-info-label">Ngân hàng thụ hưởng</span>
									<span class="pay-info-val"><c:out value="${bankName}" /> (<c:out value="${bankId}" />)</span>
								</div>
								<div class="pay-info-row">
									<span class="pay-info-label">Chủ tài khoản</span>
									<span class="pay-info-val"><c:out value="${accountName}" /></span>
								</div>
								<div class="pay-info-row">
									<span class="pay-info-label">Số tài khoản</span>
									<div class="pay-info-val-wrap">
										<span class="pay-info-val" id="val-acc-no"><c:out value="${accountNo}" /></span>
										<button type="button" class="pay-copy-btn" onclick="copyText('val-acc-no', 'số tài khoản')">Sao chép</button>
									</div>
								</div>
								<div class="pay-info-row">
									<span class="pay-info-label">Số tiền cần chuyển</span>
									<div class="pay-info-val-wrap">
										<span class="pay-info-val is-amount"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> VNĐ</span>
										<span id="val-amount-raw" style="display:none;">${order.totalAmount}</span>
										<button type="button" class="pay-copy-btn" onclick="copyText('val-amount-raw', 'số tiền')">Sao chép</button>
									</div>
								</div>
								<div class="pay-info-row">
									<span class="pay-info-label">Nội dung chuyển khoản</span>
									<div class="pay-info-val-wrap">
										<span class="pay-info-val is-code" id="val-content"><c:out value="${transferContent}" /></span>
										<button type="button" class="pay-copy-btn" onclick="copyText('val-content', 'nội dung chuyển khoản')">Sao chép</button>
									</div>
								</div>
							</div>

							<div class="pay-note-box">
								<strong>Lưu ý quan trọng:</strong> Vui lòng nhập chính xác nội dung chuyển khoản
								<strong style="color: #e91e63;"><c:out value="${transferContent}" /></strong> và số tiền
								<strong><fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> VNĐ</strong>.
								Hệ thống đối soát tự động qua Webhook SePay sẽ xác nhận đơn hàng sau 3–10 giây mà không cần tải lại trang.
							</div>

							<!-- Order Products Summary -->
							<h3 class="pay-section-title" style="font-size: 15px; margin-bottom: 10px;">Chi tiết đơn hàng #${order.orderId}</h3>
							<ul class="pay-order-items">
								<c:forEach var="item" items="${order.orderItem}">
									<li class="pay-order-item">
										<span><c:out value="${item.productName}" /> <strong>× ${item.quantity}</strong></span>
										<strong><fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###" /> VNĐ</strong>
									</li>
								</c:forEach>
							</ul>

							<!-- Demo / Sandbox Webhook Simulation Panel -->
							<c:if test="${demoEnabled}">
								<div class="pay-demo-box">
									<div class="pay-demo-title">
										<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" aria-hidden="true"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>
										Chế độ Demo / Test trên Localhost
									</div>
									<p class="pay-demo-desc">
										Khi triển khai thực tế, SePay/Casso sẽ tự động gọi Webhook <code>POST /api/payment/webhook/sepay</code> khi có tiền vào tài khoản.
										Trên localhost, bạn có thể bấm nút dưới đây để giả lập ngân hàng đã nhận đủ tiền cho đơn <strong>#${order.orderId}</strong>:
									</p>
									<button type="button" class="pay-btn-demo" id="btn-simulate-pay" onclick="simulateBankTransfer()">
										<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" aria-hidden="true"><polyline points="20 6 9 17 4 12"/></svg>
										<span>Giả lập SePay đã nhận tiền</span>
									</button>
								</div>
							</c:if>

							<div style="margin-top: 18px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px;">
								<a href="${pageContext.request.contextPath}/order" style="font-size: 13.5px; color: #4b5563; font-weight: 600; text-decoration: none;">
									← Thanh toán sau (Xem danh sách đơn hàng)
								</a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</main>

	<%@include file="/common/web/footer.jsp"%>

	<script>
	var PAY_CTX = '${pageContext.request.contextPath}';
	var PAY_ORDER_ID = ${order.orderId};
	var PAY_IS_PAID = ${isPaid ? 'true' : 'false'};
	var pollTimer = null;

	function copyText(elementId, label) {
		var el = document.getElementById(elementId);
		if (!el) return;
		var txt = el.textContent.trim();
		if (navigator.clipboard && navigator.clipboard.writeText) {
			navigator.clipboard.writeText(txt).then(function() {
				if (window.showAppToast) window.showAppToast('Đã sao chép ' + label + ': ' + txt, 'success');
			});
		} else {
			if (window.showAppToast) window.showAppToast(label + ': ' + txt, 'info');
		}
	}

	function showPaidSuccessState() {
		PAY_IS_PAID = true;
		if (pollTimer) {
			clearInterval(pollTimer);
			pollTimer = null;
		}
		var pendingView = document.getElementById('pay-pending-view');
		var successView = document.getElementById('pay-success-view');
		if (pendingView) pendingView.style.display = 'none';
		if (successView) successView.style.display = 'block';
		if (window.showAppToast) {
			window.showAppToast('Thanh toán thành công đơn hàng #' + PAY_ORDER_ID + '!', 'success');
		}
	}

	function checkPaymentStatusNow(manual) {
		if (PAY_IS_PAID) return;
		var btn = document.getElementById('btn-check-now');
		if (manual && btn) btn.disabled = true;

		var xhr = new XMLHttpRequest();
		xhr.open('GET', PAY_CTX + '/api/payment/status?orderId=' + encodeURIComponent(PAY_ORDER_ID), true);
		xhr.onload = function() {
			if (manual && btn) btn.disabled = false;
			if (xhr.status === 200) {
				try {
					var res = JSON.parse(xhr.responseText);
					if (res.paid) {
						showPaidSuccessState();
					} else if (manual && window.showAppToast) {
						window.showAppToast('Chưa ghi nhận giao dịch chuyển khoản mới. Hệ thống vẫn đang tự động theo dõi.', 'info');
					}
				} catch (e) {}
			}
		};
		xhr.onerror = function() {
			if (manual && btn) btn.disabled = false;
		};
		xhr.send();
	}

	function simulateBankTransfer() {
		var btn = document.getElementById('btn-simulate-pay');
		if (btn) {
			btn.disabled = true;
			btn.innerHTML = '<span>Đang gọi Webhook đối soát...</span>';
		}

		var xhr = new XMLHttpRequest();
		xhr.open('POST', PAY_CTX + '/api/payment/simulate', true);
		xhr.setRequestHeader('Content-Type', 'application/json;charset=UTF-8');
		xhr.onload = function() {
			if (xhr.status === 200) {
				try {
					var res = JSON.parse(xhr.responseText);
					if (res.success && res.paid) {
						showPaidSuccessState();
						return;
					}
				} catch (e) {}
			}
			if (btn) {
				btn.disabled = false;
				btn.innerHTML = '<span>Giả lập SePay đã nhận tiền</span>';
			}
			if (window.showAppToast) {
				window.showAppToast('Không thể giả lập thanh toán, vui lòng thử lại!', 'error');
			}
		};
		xhr.onerror = function() {
			if (btn) {
				btn.disabled = false;
				btn.innerHTML = '<span>Giả lập SePay đã nhận tiền</span>';
			}
		};
		xhr.send(JSON.stringify({ orderId: PAY_ORDER_ID }));
	}

	(function() {
		if (PAY_IS_PAID) return;

		// Tự động polling mỗi 3 giây để phát hiện thanh toán từ Webhook real-time
		pollTimer = setInterval(function() {
			checkPaymentStatusNow(false);
		}, 3000);

		// Đồng hồ đếm ngược 15 phút
		var remaining = 15 * 60;
		var timerEl = document.getElementById('pay-timer');
		setInterval(function() {
			if (PAY_IS_PAID || remaining <= 0) return;
			remaining--;
			var mins = Math.floor(remaining / 60);
			var secs = remaining % 60;
			if (timerEl) {
				timerEl.textContent = (mins < 10 ? '0' : '') + mins + ':' + (secs < 10 ? '0' : '') + secs;
			}
		}, 1000);
	})();
	</script>
</body>
</html>
