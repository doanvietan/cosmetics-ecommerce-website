<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thanh Toán Đơn Hàng - TheFace Cosmetics</title>
<style>
:root {
	--ck-bg: #f8f9fb;
	--ck-surface: #ffffff;
	--ck-border: #e5e7eb;
	--ck-border-strong: #d1d5db;
	--ck-text: #111827;
	--ck-text-secondary: #4b5563;
	--ck-text-muted: #6b7280;
	--ck-primary: #e91e63;
	--ck-primary-hover: #d81b60;
	--ck-primary-soft: #fff5f8;
	--ck-primary-ring: rgba(233, 30, 99, 0.16);
	--ck-success: #059669;
	--ck-success-soft: #ecfdf5;
	--ck-danger: #dc2626;
	--ck-radius: 14px;
}

.ck-page {
	background: var(--ck-bg);
	padding: 32px 0 72px;
	min-height: calc(100vh - 180px);
	color: var(--ck-text);
}

.ck-container {
	max-width: 1120px;
	margin: 0 auto;
	padding: 0 16px;
}

/* Header & Step Indicator */
.ck-topbar {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 16px;
	margin-bottom: 28px;
}

.ck-heading h1 {
	font-size: 26px;
	font-weight: 700;
	color: var(--ck-text);
	margin: 0 0 4px 0;
	line-height: 1.25;
}

.ck-heading p {
	font-size: 14px;
	color: var(--ck-text-secondary);
	margin: 0;
}

.ck-steps {
	display: flex;
	align-items: center;
	gap: 10px;
	list-style: none;
	margin: 0;
	padding: 0;
}

.ck-step {
	display: inline-flex;
	align-items: center;
	gap: 7px;
	font-size: 13.5px;
	font-weight: 500;
	color: var(--ck-text-muted);
}

.ck-step a {
	color: var(--ck-text-secondary);
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	gap: 7px;
	transition: color 0.18s ease;
}

.ck-step a:hover {
	color: var(--ck-primary);
}

.ck-step-num {
	width: 24px;
	height: 24px;
	border-radius: 50%;
	background: #e5e7eb;
	color: var(--ck-text-secondary);
	font-size: 12px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	justify-content: center;
}

.ck-step.is-done .ck-step-num {
	background: var(--ck-success-soft);
	color: var(--ck-success);
}

.ck-step.is-active {
	color: var(--ck-text);
	font-weight: 700;
}

.ck-step.is-active .ck-step-num {
	background: var(--ck-primary);
	color: #fff;
}

.ck-step-sep {
	color: #cbd5e1;
	display: inline-flex;
	align-items: center;
}

/* Main Cards */
.ck-card {
	background: var(--ck-surface);
	border: 1px solid var(--ck-border);
	border-radius: var(--ck-radius);
	padding: 24px 26px;
	box-shadow: 0 4px 20px rgba(17, 24, 39, 0.04);
	margin-bottom: 20px;
}

.ck-card-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	padding-bottom: 16px;
	margin-bottom: 20px;
	border-bottom: 1px solid #f0f2f5;
}

.ck-card-title {
	display: flex;
	align-items: center;
	gap: 10px;
	font-size: 17px;
	font-weight: 700;
	color: var(--ck-text);
	margin: 0;
}

.ck-card-icon {
	width: 34px;
	height: 34px;
	border-radius: 10px;
	background: var(--ck-primary-soft);
	color: var(--ck-primary);
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.ck-edit-cart-link {
	font-size: 13px;
	font-weight: 600;
	color: var(--ck-primary);
	text-decoration: none;
	transition: color 0.18s ease;
}

.ck-edit-cart-link:hover {
	color: var(--ck-primary-hover);
	text-decoration: underline;
}

/* Form Controls */
.ck-field {
	margin-bottom: 16px;
}

.ck-label {
	display: block;
	font-size: 13.5px;
	font-weight: 600;
	color: #374151;
	margin-bottom: 6px;
}

.ck-req {
	color: var(--ck-primary);
	margin-left: 2px;
}

.ck-input {
	width: 100%;
	height: 44px;
	padding: 0 14px;
	border: 1.5px solid var(--ck-border-strong);
	border-radius: 10px;
	font-size: 14px;
	color: var(--ck-text);
	background: #ffffff;
	outline: none;
	transition: border-color 0.2s ease, box-shadow 0.2s ease;
	box-sizing: border-box;
}

.ck-input::placeholder {
	color: #9ca3af;
}

.ck-input:focus {
	border-color: var(--ck-primary);
	box-shadow: 0 0 0 3px var(--ck-primary-ring);
}

.ck-input.is-invalid {
	border-color: var(--ck-danger);
}

.ck-input.is-invalid:focus {
	box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.14);
}

.ck-error {
	display: none;
	font-size: 12.5px;
	color: var(--ck-danger);
	margin-top: 5px;
	font-weight: 500;
}

.ck-checkbox-wrap {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	cursor: pointer;
	font-size: 14px;
	font-weight: 500;
	color: #374151;
	user-select: none;
	padding: 6px 0;
	margin: 0;
}

.ck-checkbox-wrap input[type="checkbox"] {
	width: 18px;
	height: 18px;
	accent-color: var(--ck-primary);
	cursor: pointer;
}

.ck-alt-shipping {
	display: none;
	margin-top: 16px;
	padding-top: 18px;
	border-top: 1px dashed var(--ck-border);
}

.ck-alt-shipping.is-open {
	display: block;
}

/* Payment Method Cards */
.ck-payment-list {
	display: flex;
	flex-direction: column;
	gap: 12px;
}

.ck-payment-option {
	display: block;
	position: relative;
	border: 1.5px solid var(--ck-border);
	border-radius: 12px;
	padding: 16px 18px;
	cursor: pointer;
	background: #ffffff;
	transition: border-color 0.2s ease, background-color 0.2s ease, box-shadow 0.2s ease;
	margin: 0;
}

.ck-payment-option:hover {
	border-color: #f48fb1;
	background: #fffafc;
}

.ck-payment-option.is-selected {
	border-color: var(--ck-primary);
	background: var(--ck-primary-soft);
	box-shadow: 0 0 0 1px var(--ck-primary);
}

.ck-payment-row {
	display: flex;
	align-items: flex-start;
	gap: 12px;
}

.ck-payment-radio {
	width: 18px;
	height: 18px;
	margin-top: 2px;
	accent-color: var(--ck-primary);
	cursor: pointer;
	flex-shrink: 0;
}

.ck-payment-body {
	flex: 1;
	min-width: 0;
}

.ck-payment-title-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	margin-bottom: 4px;
}

.ck-payment-title {
	font-size: 14.5px;
	font-weight: 700;
	color: var(--ck-text);
}

.ck-payment-badge {
	font-size: 11.5px;
	font-weight: 600;
	padding: 2px 8px;
	border-radius: 999px;
	background: var(--ck-success-soft);
	color: var(--ck-success);
	white-space: nowrap;
}

.ck-payment-desc {
	font-size: 13px;
	color: var(--ck-text-secondary);
	margin: 0;
	line-height: 1.45;
}

.ck-bank-details {
	display: none;
	margin-top: 12px;
	padding: 12px 14px;
	background: #ffffff;
	border: 1px solid #f3d1df;
	border-radius: 10px;
	font-size: 13px;
	color: #374151;
}

.ck-payment-option.is-selected .ck-bank-details {
	display: block;
}

.ck-bank-line {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	padding: 4px 0;
}

.ck-bank-line + .ck-bank-line {
	border-top: 1px solid #f3f4f6;
}

.ck-copy-btn {
	background: #f3f4f6;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	color: #374151;
	font-size: 12px;
	font-weight: 600;
	padding: 3px 9px;
	cursor: pointer;
	transition: background 0.18s ease, color 0.18s ease;
}

.ck-copy-btn:hover {
	background: var(--ck-primary);
	border-color: var(--ck-primary);
	color: #fff;
}

/* Sticky Order Summary */
.ck-summary-sticky {
	position: sticky;
	top: 100px;
}

.ck-items-list {
	list-style: none;
	margin: 0 0 18px 0;
	padding: 0;
	max-height: 320px;
	overflow-y: auto;
}

.ck-item {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 12px 0;
	border-bottom: 1px solid #f3f4f6;
}

.ck-item:first-child {
	padding-top: 0;
}

.ck-item:last-child {
	border-bottom: none;
	padding-bottom: 0;
}

.ck-item-thumb-wrap {
	position: relative;
	width: 56px;
	height: 56px;
	flex-shrink: 0;
}

.ck-item-thumb {
	width: 56px;
	height: 56px;
	object-fit: contain;
	border-radius: 10px;
	border: 1px solid var(--ck-border);
	background: #fafafa;
	padding: 3px;
}

.ck-item-qty {
	position: absolute;
	top: -7px;
	right: -7px;
	min-width: 21px;
	height: 21px;
	padding: 0 5px;
	border-radius: 999px;
	background: #1f2937;
	color: #ffffff;
	font-size: 11px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	border: 2px solid #ffffff;
}

.ck-item-info {
	flex: 1;
	min-width: 0;
}

.ck-item-name {
	font-size: 13.5px;
	font-weight: 600;
	color: var(--ck-text);
	line-height: 1.38;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
	margin: 0 0 3px 0;
}

.ck-item-unit {
	font-size: 12px;
	color: var(--ck-text-muted);
}

.ck-item-subtotal {
	font-size: 14px;
	font-weight: 700;
	color: var(--ck-text);
	white-space: nowrap;
	text-align: right;
}

/* Totals Breakdown */
.ck-totals {
	border-top: 1px solid var(--ck-border);
	padding-top: 16px;
	margin-bottom: 20px;
}

.ck-total-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	font-size: 14px;
	color: var(--ck-text-secondary);
	margin-bottom: 10px;
}

.ck-total-row strong {
	color: var(--ck-text);
	font-weight: 600;
}

.ck-free-ship {
	color: var(--ck-success) !important;
	font-weight: 700 !important;
}

.ck-grand-row {
	display: flex;
	justify-content: space-between;
	align-items: baseline;
	padding-top: 14px;
	margin-top: 12px;
	border-top: 1px solid var(--ck-border);
}

.ck-grand-label {
	font-size: 15.5px;
	font-weight: 700;
	color: var(--ck-text);
}

.ck-grand-value {
	font-size: 22px;
	font-weight: 800;
	color: var(--ck-primary);
}

/* Primary CTA */
.ck-submit-btn {
	width: 100%;
	height: 48px;
	border: none;
	border-radius: 12px;
	background: var(--ck-primary);
	color: #ffffff;
	font-size: 15px;
	font-weight: 700;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
	box-shadow: 0 6px 16px rgba(233, 30, 99, 0.28);
	transition: background-color 0.2s ease, transform 0.15s ease, box-shadow 0.2s ease;
}

.ck-submit-btn:hover:not(:disabled) {
	background: var(--ck-primary-hover);
	transform: translateY(-1px);
	box-shadow: 0 8px 20px rgba(233, 30, 99, 0.34);
}

.ck-submit-btn:focus-visible {
	outline: 3px solid var(--ck-primary-ring);
	outline-offset: 2px;
}

.ck-submit-btn:disabled {
	opacity: 0.72;
	cursor: not-allowed;
}

.ck-back-link {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
	width: 100%;
	margin-top: 12px;
	padding: 8px;
	font-size: 13.5px;
	font-weight: 600;
	color: var(--ck-text-secondary);
	text-decoration: none;
	transition: color 0.18s ease;
}

.ck-back-link:hover {
	color: var(--ck-text);
}

.ck-trust-list {
	margin-top: 16px;
	padding-top: 16px;
	border-top: 1px solid #f3f4f6;
	display: grid;
	grid-template-columns: 1fr;
	gap: 8px;
}

.ck-trust-item {
	display: flex;
	align-items: center;
	gap: 8px;
	font-size: 12.5px;
	color: var(--ck-text-secondary);
}

.ck-trust-item svg {
	color: var(--ck-success);
	flex-shrink: 0;
}

/* Empty State */
.ck-empty {
	background: var(--ck-surface);
	border: 1px solid var(--ck-border);
	border-radius: var(--ck-radius);
	padding: 56px 24px;
	text-align: center;
	max-width: 540px;
	margin: 20px auto;
	box-shadow: 0 4px 20px rgba(17, 24, 39, 0.04);
}

.ck-empty-icon {
	width: 60px;
	height: 60px;
	border-radius: 50%;
	background: var(--ck-primary-soft);
	color: var(--ck-primary);
	display: inline-flex;
	align-items: center;
	justify-content: center;
	margin-bottom: 16px;
}

.ck-empty h2 {
	font-size: 20px;
	font-weight: 700;
	color: var(--ck-text);
	margin: 0 0 8px 0;
}

.ck-empty p {
	font-size: 14px;
	color: var(--ck-text-secondary);
	margin: 0 0 22px 0;
}

@media (max-width: 991px) {
	.ck-summary-sticky {
		position: static;
	}
}

@media (max-width: 575px) {
	.ck-card {
		padding: 18px 16px;
	}
	.ck-heading h1 {
		font-size: 22px;
	}
	.ck-steps {
		width: 100%;
		justify-content: flex-start;
		overflow-x: auto;
	}
}

@media (prefers-reduced-motion: reduce) {
	*, *::before, *::after {
		transition-duration: 0.01ms !important;
		animation-duration: 0.01ms !important;
	}
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="ck-page">
		<div class="ck-container">
			<!-- Header & Progress Steps -->
			<div class="ck-topbar">
				<div class="ck-heading">
					<h1>Thanh toán đơn hàng</h1>
					<p>Kiểm tra thông tin giao hàng và chọn phương thức thanh toán phù hợp.</p>
				</div>

				<ol class="ck-steps" aria-label="Tiến trình đặt hàng">
					<li class="ck-step is-done">
						<a href="${pageContext.request.contextPath}/cart">
							<span class="ck-step-num" aria-hidden="true">
								<svg width="13" height="13" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"/></svg>
							</span>
							<span>Giỏ hàng</span>
						</a>
					</li>
					<li class="ck-step-sep" aria-hidden="true">
						<svg width="14" height="14" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd"/></svg>
					</li>
					<li class="ck-step is-active" aria-current="step">
						<span class="ck-step-num">2</span>
						<span>Thanh toán</span>
					</li>
					<li class="ck-step-sep" aria-hidden="true">
						<svg width="14" height="14" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd"/></svg>
					</li>
					<li class="ck-step">
						<span class="ck-step-num">3</span>
						<span>Hoàn tất</span>
					</li>
				</ol>
			</div>

			<c:choose>
				<c:when test="${not empty ProductInCart}">
					<form id="checkout-form" action="${pageContext.request.contextPath}/checkout" method="post" novalidate>
						<div class="row">
							<!-- Left Column: Shipping Info & Payment Method -->
							<div class="col-lg-7">
								<!-- Card 1: Shipping Address -->
								<section class="ck-card" aria-labelledby="ck-shipping-heading">
									<div class="ck-card-header">
										<h2 class="ck-card-title" id="ck-shipping-heading">
											<span class="ck-card-icon" aria-hidden="true">
												<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
											</span>
											Thông tin giao hàng
										</h2>
									</div>

									<div class="row">
										<div class="col-md-6">
											<div class="ck-field">
												<label class="ck-label" for="billing-name">Họ và tên<span class="ck-req">*</span></label>
												<input id="billing-name" name="fullName" type="text" class="ck-input"
													value="<c:out value='${User.userName}'/>"
													placeholder="Nhập họ tên người nhận" required autocomplete="name">
												<span class="ck-error" id="err-billing-name"></span>
											</div>
										</div>
										<div class="col-md-6">
											<div class="ck-field">
												<label class="ck-label" for="billing-phone">Số điện thoại<span class="ck-req">*</span></label>
												<input id="billing-phone" name="phoneNumber" type="tel" class="ck-input"
													value="<c:out value='${User.phoneNumber}'/>"
													placeholder="Ví dụ: 0912345678" required autocomplete="tel">
												<span class="ck-error" id="err-billing-phone"></span>
											</div>
										</div>
										<div class="col-md-12">
											<div class="ck-field">
												<label class="ck-label" for="billing-email">Email nhận thông báo đơn hàng<span class="ck-req">*</span></label>
												<input id="billing-email" name="email" type="email" class="ck-input"
													value="<c:out value='${User.email}'/>"
													placeholder="Ví dụ: email@domain.com" required autocomplete="email">
												<span class="ck-error" id="err-billing-email"></span>
											</div>
										</div>
										<div class="col-md-12">
											<div class="ck-field">
												<label class="ck-label" for="billing-address">Địa chỉ nhận hàng<span class="ck-req">*</span></label>
												<input id="billing-address" name="address" type="text" class="ck-input"
													value="<c:out value='${User.address}'/>"
													placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố" required autocomplete="street-address">
												<span class="ck-error" id="err-billing-address"></span>
											</div>
										</div>
									</div>

									<label class="ck-checkbox-wrap" for="ship-different-toggle">
										<input type="checkbox" id="ship-different-toggle" name="shipDifferent" value="true">
										<span>Giao đến địa chỉ khác</span>
									</label>

									<!-- Optional Alternate Shipping Address -->
									<div id="alt-shipping-panel" class="ck-alt-shipping" aria-hidden="true">
										<div class="row">
											<div class="col-md-6">
												<div class="ck-field">
													<label class="ck-label" for="ship-name">Tên người nhận khác<span class="ck-req">*</span></label>
													<input id="ship-name" name="shipName" type="text" class="ck-input" placeholder="Nhập họ và tên người nhận">
													<span class="ck-error" id="err-ship-name"></span>
												</div>
											</div>
											<div class="col-md-6">
												<div class="ck-field">
													<label class="ck-label" for="ship-phone">SĐT người nhận khác<span class="ck-req">*</span></label>
													<input id="ship-phone" name="shipPhone" type="tel" class="ck-input" placeholder="Nhập số điện thoại">
													<span class="ck-error" id="err-ship-phone"></span>
												</div>
											</div>
											<div class="col-md-12">
												<div class="ck-field mb-0">
													<label class="ck-label" for="ship-address">Địa chỉ giao hàng khác<span class="ck-req">*</span></label>
													<input id="ship-address" name="shipAddress" type="text" class="ck-input" placeholder="Nhập địa chỉ giao hàng cụ thể">
													<span class="ck-error" id="err-ship-address"></span>
												</div>
											</div>
										</div>
									</div>
								</section>

								<!-- Card 2: Payment Method -->
								<section class="ck-card" aria-labelledby="ck-payment-heading">
									<div class="ck-card-header">
										<h2 class="ck-card-title" id="ck-payment-heading">
											<span class="ck-card-icon" aria-hidden="true">
												<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="1" y="4" width="22" height="16" rx="2" ry="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
											</span>
											Phương thức thanh toán
										</h2>
									</div>

									<div class="ck-payment-list" role="radiogroup" aria-labelledby="ck-payment-heading">
										<!-- COD (Default Selected) -->
										<label class="ck-payment-option is-selected" for="payment_cash">
											<div class="ck-payment-row">
												<input class="ck-payment-radio" type="radio" id="payment_cash" name="payment-method" value="cash" checked>
												<div class="ck-payment-body">
													<div class="ck-payment-title-row">
														<span class="ck-payment-title">Thanh toán khi nhận hàng (COD)</span>
														<span class="ck-payment-badge">Phổ biến</span>
													</div>
													<p class="ck-payment-desc">Thanh toán tiền mặt trực tiếp cho nhân viên giao hàng sau khi kiểm tra sản phẩm.</p>
												</div>
											</div>
										</label>

										<!-- Direct Bank Transfer (VietQR API) -->
										<label class="ck-payment-option" for="payment_bank">
											<div class="ck-payment-row">
												<input class="ck-payment-radio" type="radio" id="payment_bank" name="payment-method" value="bank">
												<div class="ck-payment-body">
													<div class="ck-payment-title-row">
														<span class="ck-payment-title">Chuyển khoản ngân hàng (VietQR)</span>
														<span class="ck-payment-badge" style="background: #f0f9ff; color: #0284c7;">Xác nhận tự động</span>
													</div>
													<p class="ck-payment-desc">Tự động tạo mã VietQR điền sẵn số tiền &amp; mã đơn hàng ở bước tiếp theo. Hệ thống đối soát xác nhận ngay sau khi chuyển khoản.</p>
													<div class="ck-bank-details">
														<div class="ck-bank-line">
															<span>Ngân hàng</span>
															<strong><c:out value="${not empty bankName ? bankName : 'MB Bank'}" /> (<c:out value="${not empty bankId ? bankId : 'MB'}" />)</strong>
														</div>
														<div class="ck-bank-line">
															<span>Chủ tài khoản</span>
															<strong><c:out value="${not empty accountName ? accountName : 'THEFACE COSMETICS'}" /></strong>
														</div>
														<div class="ck-bank-line">
															<span>Số tài khoản</span>
															<span style="display: inline-flex; align-items: center; gap: 8px;">
																<strong id="ck-bank-acc"><c:out value="${not empty accountNo ? accountNo : '0868421280'}" /></strong>
																<button type="button" class="ck-copy-btn" onclick="copyBankAccount(event)">Sao chép</button>
															</span>
														</div>
													</div>
												</div>
											</div>
										</label>
									</div>
								</section>
							</div>

							<!-- Right Column: Sticky Order Summary -->
							<div class="col-lg-5">
								<aside class="ck-card ck-summary-sticky" aria-labelledby="ck-summary-heading">
									<div class="ck-card-header">
										<h2 class="ck-card-title" id="ck-summary-heading">
											<span class="ck-card-icon" aria-hidden="true">
												<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>
											</span>
											Tóm tắt đơn hàng
										</h2>
										<a class="ck-edit-cart-link" href="${pageContext.request.contextPath}/cart">Chỉnh sửa</a>
									</div>

									<ul class="ck-items-list">
										<c:set var="total" value="0" />
										<c:set var="totalQty" value="0" />
										<c:forEach var="pic" items="${ProductInCart}">
											<c:set var="subTotal" value="${pic.cartQuantity * pic.product.productPrice}" />
											<c:set var="total" value="${total + subTotal}" />
											<c:set var="totalQty" value="${totalQty + pic.cartQuantity}" />
											<li class="ck-item">
												<div class="ck-item-thumb-wrap">
													<img class="ck-item-thumb"
														src="${pageContext.request.contextPath}/template/web/images/products/${pic.product.productImage}"
														alt="<c:out value='${pic.product.productName}'/>"
														loading="lazy">
													<span class="ck-item-qty" aria-label="Số lượng ${pic.cartQuantity}">${pic.cartQuantity}</span>
												</div>
												<div class="ck-item-info">
													<p class="ck-item-name" title="<c:out value='${pic.product.productName}'/>">
														<c:out value="${pic.product.productName}" />
													</p>
													<span class="ck-item-unit">
														<fmt:formatNumber value="${pic.product.productPrice}" pattern="#,###" /> VNĐ × ${pic.cartQuantity}
													</span>
												</div>
												<div class="ck-item-subtotal">
													<fmt:formatNumber value="${subTotal}" pattern="#,###" /> VNĐ
												</div>
											</li>
										</c:forEach>
									</ul>

									<c:set var="ship" value="0" />
									<div class="ck-totals">
										<div class="ck-total-row">
											<span>Tạm tính (${totalQty} sản phẩm)</span>
											<strong><fmt:formatNumber value="${total}" pattern="#,###" /> VNĐ</strong>
										</div>
										<div class="ck-total-row">
											<span>Phí vận chuyển</span>
											<strong class="ck-free-ship">Miễn phí</strong>
										</div>
										<div class="ck-grand-row">
											<span class="ck-grand-label">Tổng thanh toán</span>
											<span class="ck-grand-value"><fmt:formatNumber value="${total + ship}" pattern="#,###" /> VNĐ</span>
										</div>
									</div>

									<button type="submit" id="ck-submit-btn" class="ck-submit-btn">
										<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
										<span id="ck-submit-label">Đặt hàng ngay</span>
									</button>

									<a href="${pageContext.request.contextPath}/cart" class="ck-back-link">
										<svg width="15" height="15" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M9.707 16.707a1 1 0 01-1.414 0l-6-6a1 1 0 010-1.414l6-6a1 1 0 011.414 1.414L5.414 9H17a1 1 0 110 2H5.414l4.293 4.293a1 1 0 010 1.414z" clip-rule="evenodd"/></svg>
										<span>Quay lại giỏ hàng</span>
									</a>

									<div class="ck-trust-list">
										<div class="ck-trust-item">
											<svg width="15" height="15" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M2.166 4.999A11.954 11.954 0 0010 1.944 11.954 11.954 0 0017.834 5c.11.65.166 1.32.166 2.001 0 5.225-3.34 9.67-8 11.317C5.34 16.67 2 12.225 2 7c0-.682.057-1.35.166-2.001zm11.541 3.708a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/></svg>
											<span>Mỹ phẩm chính hãng 100%, nguồn gốc rõ ràng</span>
										</div>
										<div class="ck-trust-item">
											<svg width="15" height="15" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/></svg>
											<span>Miễn phí vận chuyển toàn quốc, hỗ trợ đổi trả 7 ngày</span>
										</div>
									</div>
								</aside>
							</div>
						</div>
					</form>
				</c:when>
				<c:otherwise>
					<div class="ck-empty">
						<div class="ck-empty-icon" aria-hidden="true">
							<svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/></svg>
						</div>
						<h2>Chưa có sản phẩm nào để thanh toán</h2>
						<p>Giỏ hàng của bạn hiện đang trống. Hãy chọn thêm mỹ phẩm phù hợp trước khi tiến hành đặt hàng nhé.</p>
						<a href="${pageContext.request.contextPath}/home" class="ck-submit-btn" style="max-width: 240px; text-decoration: none;">
							Tiếp tục mua sắm
						</a>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</main>

	<%@include file="/common/web/footer.jsp"%>

	<script>
	function copyBankAccount(e) {
		if (e) {
			e.preventDefault();
			e.stopPropagation();
		}
		var accEl = document.getElementById('ck-bank-acc');
		if (!accEl) return;
		var text = accEl.textContent.trim();
		if (navigator.clipboard && navigator.clipboard.writeText) {
			navigator.clipboard.writeText(text).then(function() {
				if (window.showAppToast) window.showAppToast('Đã sao chép số tài khoản: ' + text, 'success');
			});
		} else {
			if (window.showAppToast) window.showAppToast('Số tài khoản: ' + text, 'info');
		}
	}

	(function() {
		var form = document.getElementById('checkout-form');
		if (!form) return;

		// 1. Toggle alternate shipping address
		var shipToggle = document.getElementById('ship-different-toggle');
		var altPanel = document.getElementById('alt-shipping-panel');
		if (shipToggle && altPanel) {
			shipToggle.addEventListener('change', function() {
				var open = shipToggle.checked;
				altPanel.classList.toggle('is-open', open);
				altPanel.setAttribute('aria-hidden', open ? 'false' : 'true');
			});
		}

		// 2. Payment card selection styling + dynamic CTA button label
		var radios = form.querySelectorAll('input[name="payment-method"]');
		var submitLabelEl = document.getElementById('ck-submit-label');
		function syncPaymentCards() {
			var isBank = false;
			radios.forEach(function(r) {
				var card = r.closest('.ck-payment-option');
				if (card) card.classList.toggle('is-selected', r.checked);
				if (r.checked && r.value === 'bank') isBank = true;
			});
			if (submitLabelEl) {
				submitLabelEl.textContent = isBank ? 'Tiếp tục thanh toán VietQR' : 'Đặt hàng ngay';
			}
		}
		radios.forEach(function(r) {
			r.addEventListener('change', syncPaymentCards);
		});
		syncPaymentCards();

		// 3. Inline validation on blur & submit (preserves user inputs)
		var EMAIL_RE = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
		var PHONE_RE = /^(0|\+84)[0-9]{9,10}$/;

		function validateField(inputId, errId, ruleFn) {
			var input = document.getElementById(inputId);
			var err = document.getElementById(errId);
			if (!input || !err) return true;
			var msg = ruleFn((input.value || '').trim());
			if (msg) {
				input.classList.add('is-invalid');
				err.textContent = msg;
				err.style.display = 'block';
				return false;
			} else {
				input.classList.remove('is-invalid');
				err.textContent = '';
				err.style.display = 'none';
				return true;
			}
		}

		var rules = [
			['billing-name', 'err-billing-name', function(v) { return v ? '' : 'Vui lòng nhập họ và tên người nhận.'; }],
			['billing-phone', 'err-billing-phone', function(v) {
				var clean = v.replace(/[\s.-]/g, '');
				if (!clean) return 'Vui lòng nhập số điện thoại.';
				return PHONE_RE.test(clean) ? '' : 'Số điện thoại chưa đúng định dạng (10 chữ số).';
			}],
			['billing-email', 'err-billing-email', function(v) {
				if (!v) return 'Vui lòng nhập địa chỉ email.';
				return EMAIL_RE.test(v) ? '' : 'Địa chỉ email chưa đúng định dạng.';
			}],
			['billing-address', 'err-billing-address', function(v) { return v ? '' : 'Vui lòng nhập địa chỉ giao hàng.'; }]
		];

		rules.forEach(function(item) {
			var el = document.getElementById(item[0]);
			if (!el) return;
			el.addEventListener('blur', function() { validateField(item[0], item[1], item[2]); });
			el.addEventListener('input', function() {
				if (el.classList.contains('is-invalid')) validateField(item[0], item[1], item[2]);
			});
		});

		form.addEventListener('submit', function(e) {
			var valid = true;
			var firstInvalid = null;

			rules.forEach(function(item) {
				var ok = validateField(item[0], item[1], item[2]);
				if (!ok && !firstInvalid) firstInvalid = document.getElementById(item[0]);
				valid = ok && valid;
			});

			if (shipToggle && shipToggle.checked) {
				var altRules = [
					['ship-name', 'err-ship-name', function(v) { return v ? '' : 'Vui lòng nhập tên người nhận khác.'; }],
					['ship-phone', 'err-ship-phone', function(v) {
						var clean = v.replace(/[\s.-]/g, '');
						if (!clean) return 'Vui lòng nhập số điện thoại người nhận.';
						return PHONE_RE.test(clean) ? '' : 'Số điện thoại chưa đúng định dạng.';
					}],
					['ship-address', 'err-ship-address', function(v) { return v ? '' : 'Vui lòng nhập địa chỉ giao hàng khác.'; }]
				];
				altRules.forEach(function(item) {
					var ok = validateField(item[0], item[1], item[2]);
					if (!ok && !firstInvalid) firstInvalid = document.getElementById(item[0]);
					valid = ok && valid;
				});
			}

			if (!valid) {
				e.preventDefault();
				if (firstInvalid) firstInvalid.focus();
				return;
			}

			var submitBtn = document.getElementById('ck-submit-btn');
			var submitLabel = document.getElementById('ck-submit-label');
			if (submitBtn) submitBtn.disabled = true;
			if (submitLabel) submitLabel.textContent = 'Đang xử lý đơn hàng...';
		});
	})();
	</script>
</body>
</html>
