<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Đơn Mua Của Tôi - TheFace Cosmetics</title>
<style>
.od-card {
	margin-bottom: 22px;
	overflow: hidden;
}
.od-head {
	padding: 16px 22px;
	background: #fafafa;
	border-bottom: 1px solid var(--tf-border);
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 12px;
}
.od-head-left {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 12px;
}
.od-id {
	font-size: 16px;
	font-weight: 800;
	color: var(--tf-ink);
}
.od-meta {
	font-size: 13px;
	color: var(--tf-muted);
}
.od-head-right {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 10px;
}
.od-foot {
	padding: 15px 22px;
	background: #fff;
	border-top: 1px solid var(--tf-border);
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 12px;
}
.od-total-val {
	font-size: 19px;
	font-weight: 800;
	color: var(--tf-primary);
}
</style>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>

	<main class="tf-page">
		<div class="container">
			<div class="tf-page-head">
				<div>
					<h1>Đơn mua của tôi</h1>
					<p>Theo dõi tiến độ xử lý, trạng thái thanh toán và lịch sử đặt hàng gần nhất.</p>
				</div>
				<ul class="tf-breadcrumb">
					<li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
					<li>/</li>
					<li>Đơn mua</li>
				</ul>
			</div>

			<c:choose>
				<c:when test="${not empty Order}">
					<c:forEach var="order" items="${Order}">
						<section class="tf-card od-card">
							<div class="od-head">
								<div class="od-head-left">
									<span class="od-id">Đơn hàng #${order.orderId}</span>
									<span class="od-meta">
										<i class="fa fa-calendar-o mr-1"></i>
										<fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
									</span>
									<span class="od-meta">
										·
										<c:choose>
											<c:when test="${order.paymentMethod eq 'bank' or order.paymentMethod eq 'BANK_QR'}">
												Chuyển khoản VietQR
											</c:when>
											<c:otherwise>
												Thanh toán khi nhận hàng (COD)
											</c:otherwise>
										</c:choose>
									</span>
								</div>

								<div class="od-head-right">
									<c:choose>
										<c:when test="${order.status eq 'completed'}">
											<span class="tf-status-pill tf-status-completed">
												<i class="fa fa-check-circle"></i> Hoàn thành
											</span>
										</c:when>
										<c:when test="${order.status eq 'canceled'}">
											<span class="tf-status-pill tf-status-canceled">
												<i class="fa fa-times-circle"></i> Đã hủy
											</span>
										</c:when>
										<c:when test="${order.status eq 'pending_payment'}">
											<span class="tf-status-pill tf-status-pending">
												<i class="fa fa-qrcode"></i> Chờ thanh toán QR
											</span>
											<a href="${pageContext.request.contextPath}/payment/bank?orderId=${order.orderId}"
											   class="tf-btn-primary" style="height: 34px; padding: 0 14px; font-size: 12.5px;">
												Thanh toán QR ngay
											</a>
										</c:when>
										<c:otherwise>
											<span class="tf-status-pill tf-status-processing">
												<i class="fa fa-clock-o"></i> Đang xử lý
											</span>
										</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="table-responsive">
								<table class="tf-table">
									<thead>
										<tr>
											<th style="width: 84px;" class="text-center">Ảnh</th>
											<th>Sản phẩm</th>
											<th class="text-center" style="width: 110px;">Số lượng</th>
											<th class="text-right" style="width: 150px;">Đơn giá</th>
											<th class="text-right" style="width: 160px;">Thành tiền</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="item" items="${order.orderItem}">
											<tr>
												<td class="text-center">
													<a href="${pageContext.request.contextPath}/single-product?productId=${item.productId}">
														<img src="${pageContext.request.contextPath}/template/web/images/products/${item.productImage}"
															 alt="<c:out value='${item.productName}'/>"
															 style="width: 54px; height: 54px; object-fit: contain; border-radius: 8px; border: 1px solid var(--tf-border); background: #fafafa; padding: 2px;">
													</a>
												</td>
												<td>
													<a href="${pageContext.request.contextPath}/single-product?productId=${item.productId}"
													   style="font-weight: 600; color: var(--tf-ink); text-decoration: none;">
														<c:out value="${item.productName}" />
													</a>
												</td>
												<td class="text-center" style="font-weight: 600;">× ${item.quantity}</td>
												<td class="text-right" style="color: var(--tf-muted); white-space: nowrap;">
													<fmt:formatNumber value="${item.price}" pattern="#,###" /> VNĐ
												</td>
												<td class="text-right" style="font-weight: 700; white-space: nowrap;">
													<fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###" /> VNĐ
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>

							<div class="od-foot">
								<span style="font-size: 13px; color: var(--tf-muted);">Miễn phí vận chuyển toàn quốc</span>
								<div>
									<span style="font-size: 14px; color: var(--tf-ink-2); font-weight: 600; margin-right: 8px;">Tổng thanh toán:</span>
									<span class="od-total-val"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###" /> VNĐ</span>
								</div>
							</div>
						</section>
					</c:forEach>
				</c:when>
				<c:otherwise>
					<div class="tf-card tf-empty">
						<div class="tf-empty-icon" aria-hidden="true"><i class="fa fa-shopping-bag"></i></div>
						<h3>Bạn chưa có đơn hàng nào</h3>
						<p>Khi bạn đặt mua mỹ phẩm, toàn bộ lịch sử đơn hàng và trạng thái giao nhận sẽ hiển thị tại đây.</p>
						<a href="${pageContext.request.contextPath}/home#shop-products" class="tf-btn-primary">
							Mua sắm ngay
						</a>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</main>

	<%@include file="/common/web/footer.jsp"%>
</body>
</html>
