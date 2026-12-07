<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
</head>
<body>
	<%@include file="/common/web/header.jsp"%>
	<!--slider section start-->
        <div class="hero-section section position-relative">
            <div class="tf-element-carousel slider-nav" data-slick-options='{
                "slidesToShow": 1,
                "slidesToScroll": 1,
                "infinite": true,
                "arrows": true,
                "dots": true
            }' data-slick-responsive='[
                {"breakpoint":768, "settings": {
                "slidesToShow": 1
                }},
                {"breakpoint":575, "settings": {
                "slidesToShow": 1,
                "arrows": false,
                "autoplay": true
                }}
            ]'>
                <!--Hero Item start-->
                <div class="hero-item bg-image" data-bg="${pageContext.request.contextPath}/template/web/images/hero/hero-2.jpg">
                    <div class="container">
                        <div class="row">
                            <div class="col-12">
                                <!--Hero Content start-->
                                <div class="hero-content-2 color-2">
                                    <h2>view our</h2>
                                    <h1>Women's hair</h1>
                                    <h3>Products now</h3>
                                    <a href="shop">shop now</a>
                                </div>
                                <!--Hero Content end-->
                            </div>
                        </div>
                    </div>
                </div>
                <!--Hero Item end-->

                <!--Hero Item start-->
                <div class="hero-item bg-image" data-bg="${pageContext.request.contextPath}/template/web/images/hero/hero-9.jpg">
                    <div class="container">
                        <div class="row">
                            <div class="col-12">
                                <!--Hero Content start-->
                                <div class="hero-content-2 color-2">
                                    <h2>view our</h2>
                                    <h1>Women's hair</h1>
                                    <h3>Products now</h3>
                                    <a href="shop.html">shop now</a>
                                </div>
                                <!--Hero Content end-->
                            </div>
                        </div>
                    </div>
                </div>
                <!--Hero Item end-->
            </div>
        </div>
        <!--slider section end-->

        <!-- Feature Section Start -->
        <div class="feature-section section pt-100 pt-md-75 pt-sm-60 pt-xs-50">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-md-6 col-sm-6">
                        <!-- Single Faeture Start -->
                        <div class="single-feature feature-style-2 mb-30">
                            <div class="icon">
                                <i class="fa-truck fa"></i>
                            </div>
                            <div class="content">
                                <h2>Free shipping worldwide</h2>
                                <p>On order over $200</p>
                            </div>
                        </div>
                        <!-- Single Faeture End -->
                    </div>
                    <div class="col-lg-4 col-md-6 col-sm-6">
                        <!-- Single Faeture Start -->
                        <div class="single-feature feature-style-2 mb-30">
                            <div class="icon">
                                <i class="fa fa-undo"></i>
                            </div>
                            <div class="content">
                                <h2>30 days free return</h2>
                                <p>Money back guarantee</p>
                            </div>
                        </div>
                        <!-- Single Faeture End -->
                    </div>
                    <div class="col-lg-4 col-md-6 col-sm-6">
                        <!-- Single Faeture Start -->
                        <div class="single-feature feature-style-2 mb-30 br-0">
                            <div class="icon">
                                <i class="fa fa-thumbs-o-up"></i>
                            </div>
                            <div class="content">
                                <h2>Member safe shopping</h2>
                                <p>Safe shopping guarantee</p>
                            </div>
                        </div>
                        <!-- Single Faeture End -->
                    </div>
                </div>
            </div>
        </div>
        <!-- Feature Section End -->

        <!-- AI Recommendations Section Start -->
        <c:if test="${not empty aiRecommendations.products}">
            <div class="product-section section pt-60 pb-40" style="background: #fff8f9;">
                <div class="container">
                    <div class="row">
                        <div class="col-12 text-center mb-35">
                            <span style="color: #e83a6f; font-weight: 700; text-transform: uppercase; letter-spacing: 1.5px; font-size: 13px;">
                                <i class="fa fa-magic"></i> TheFace AI Personalization
                            </span>
                            <h2 style="font-weight: 700; margin-top: 5px;">Gợi Ý Dành Riêng Cho Làn Da Của Bạn</h2>
                            <p class="text-muted">Được phân tích thông minh dựa trên hồ sơ da và thói quen làm đẹp của bạn</p>
                        </div>
                    </div>
                    <div class="row">
                        <c:forEach var="p" items="${aiRecommendations.products}" end="7">
                            <div class="col-lg-3 col-md-4 col-sm-6 col-12 mb-30">
                                <div class="single-product p-3" style="background: #fff; height: 100%; display: flex; flex-direction: column; justify-content: space-between; border-radius: 12px; border: 1px solid #ebebeb; box-shadow: 0 4px 15px rgba(0,0,0,0.03);">
                                    <div>
                                        <div class="product-img mb-2" style="position: relative; overflow: hidden; border-radius: 8px;">
                                            <a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}">
                                                <img src="${pageContext.request.contextPath}/template/web/images/products/${p.productImage}" alt="${p.productName}" style="height: 180px; width: 100%; object-fit: contain; border-radius: 6px;">
                                            </a>
                                            <span style="position: absolute; top: 8px; right: 8px; background: #e91e63; color: #fff; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 12px; box-shadow: 0 2px 6px rgba(233,30,99,0.35);">AI Pick</span>
                                        </div>
                                        <h6 class="text-truncate text-center mb-2" title="${p.productName}" style="font-size: 14px; font-weight: 600; color: #444;">
                                            <a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}" style="color: inherit; text-decoration: none;">${p.productName}</a>
                                        </h6>
                                        <div class="text-center font-weight-bold mb-3" style="color: #ff2d55; font-size: 15.5px;">
                                            <fmt:formatNumber value="${p.productPrice}" pattern="#,###" /> VNĐ
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-center align-items-center" style="gap: 8px;">
                                        <a href="${pageContext.request.contextPath}/single-product?productId=${p.productId}" 
                                           style="background: #c8a27a; color: #fff; border-radius: 12px; padding: 8px 20px; font-weight: 700; font-size: 13px; text-decoration: none; border: none; letter-spacing: 0.5px; flex: 1; text-align: center; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;"
                                           onmouseover="this.style.background='#b89168'"
                                           onmouseout="this.style.background='#c8a27a'">
                                            CHI TIẾT
                                        </a>
                                        <a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${p.productId}" 
                                           onclick="return handleWishlistGlobal(event, this, ${p.productId});"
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
        <!-- AI Recommendations Section End -->

        <!--Product section start-->
        <div class="product-section section pt-70 pt-lg-45 pt-md-40 pt-sm-30 pt-xs-15">
            <div class="container">
                <div class="row">
                    <div class="col">
                        <div class="product-tab-menu mb-40 mb-xs-20">
                            <ul class="nav">
                                <li><a class="active" data-toggle="tab" href="#products"> New Products</a></li>
                                <li><a data-toggle="tab" href="#onsale">Bets Seller</a></li>
                                <li><a data-toggle="tab" href="#featureproducts">Onsale</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-12">
                        <div class="tab-content">
                            <div class="tab-pane fade show active" id="products">
                 
                                    <div class="row tf-element-carousel" data-slick-options='{
                                "slidesToShow": 4,
                                "slidesToScroll": 1,
                                "infinite": true,
                                "rows": 2,
                                "arrows": true,
                                "prevArrow": {"buttonClass": "slick-btn slick-prev", "iconClass": "fa fa-angle-left" },
                                "nextArrow": {"buttonClass": "slick-btn slick-next", "iconClass": "fa fa-angle-right" }
                                }' data-slick-responsive='[
                                {"breakpoint":1199, "settings": {
                                "slidesToShow": 3
                                }},
                                {"breakpoint":992, "settings": {
                                "slidesToShow": 2
                                }},
                                {"breakpoint":768, "settings": {
                                "slidesToShow": 2,
                                "arrows": false,
                                "autoplay": true
                                }},
                                {"breakpoint":576, "settings": {
                                "slidesToShow": 1,
                                "arrows": false,
                                "autoplay": true
                                }}
                                ]'>
                                        <c:forEach var="product" items="${Product}">
                                            <div class="col-12">
                                                <!-- Single Product Start -->
                                                <div class="single-product mb-30 p-3" style="background: #fff; height: calc(100% - 30px); display: flex; flex-direction: column; justify-content: space-between; border-radius: 12px; border: 1px solid #ebebeb; box-shadow: 0 4px 15px rgba(0,0,0,0.03);">
                                                    <div>
                                                        <div class="product-img mb-2" style="position: relative; overflow: hidden; border-radius: 8px;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}">
                                                                <img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}" alt="${product.productName}" style="height: 180px; width: 100%; object-fit: contain; border-radius: 6px;">
                                                            </a>
                                                            <span style="position: absolute; top: 8px; right: 8px; background: #e91e63; color: #fff; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 12px; box-shadow: 0 2px 6px rgba(233,30,99,0.35);">AI Pick</span>
                                                        </div>
                                                        <h6 class="text-truncate text-center mb-2" title="${product.productName}" style="font-size: 14px; font-weight: 600; color: #444;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" style="color: inherit; text-decoration: none;">${product.productName}</a>
                                                        </h6>
                                                        <div class="text-center font-weight-bold mb-3" style="color: #ff2d55; font-size: 15.5px;">
                                                            <fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
                                                        </div>
                                                    </div>
                                                    <div class="d-flex justify-content-center align-items-center" style="gap: 8px;">
                                                        <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" 
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; padding: 8px 20px; font-weight: 700; font-size: 13px; text-decoration: none; border: none; letter-spacing: 0.5px; flex: 1; text-align: center; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;"
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'">
                                                            CHI TIẾT
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${product.productId}" 
                                                           onclick="return handleWishlistGlobal(event, this, ${product.productId});"
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; width: 42px; height: 36px; display: inline-flex; align-items: center; justify-content: center; font-size: 15px; text-decoration: none; border: none; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;" 
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'"
                                                           title="Thêm vào yêu thích">
                                                            <i class="fa fa-heart-o"></i>
                                                        </a>
                                                    </div>
                                                </div>
                                                <!-- Single Product End -->
                                            </div>
                                        </c:forEach>
                                    </div>                  
                            </div>
                            <div class="tab-pane fade" id="onsale">
                                <div class="row tf-element-carousel" data-slick-options='{
                                "slidesToShow": 4,
                                "slidesToScroll": 1,
                                "infinite": true,
                                "rows": 2,
                                "arrows": true,
                                "prevArrow": {"buttonClass": "slick-btn slick-prev", "iconClass": "fa fa-angle-left" },
                                "nextArrow": {"buttonClass": "slick-btn slick-next", "iconClass": "fa fa-angle-right" }
                                }' data-slick-responsive='[
                                {"breakpoint":1199, "settings": {
                                "slidesToShow": 3
                                }},
                                {"breakpoint":992, "settings": {
                                "slidesToShow": 2
                                }},
                                {"breakpoint":768, "settings": {
                                "slidesToShow": 2,
                                "arrows": false,
                                "autoplay": true
                                }},
                                {"breakpoint":576, "settings": {
                                "slidesToShow": 1,
                                "arrows": false,
                                "autoplay": true
                                }}
                                ]'>
                                        <c:forEach var="product" items="${Product}">
                                            <div class="col-12">
                                                <!-- Single Product Start -->
                                                <div class="single-product mb-30 p-3" style="background: #fff; height: calc(100% - 30px); display: flex; flex-direction: column; justify-content: space-between; border-radius: 12px; border: 1px solid #ebebeb; box-shadow: 0 4px 15px rgba(0,0,0,0.03);">
                                                    <div>
                                                        <div class="product-img mb-2" style="position: relative; overflow: hidden; border-radius: 8px;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}">
                                                                <img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}" alt="${product.productName}" style="height: 180px; width: 100%; object-fit: contain; border-radius: 6px;">
                                                            </a>
                                                            <span style="position: absolute; top: 8px; right: 8px; background: #e91e63; color: #fff; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 12px; box-shadow: 0 2px 6px rgba(233,30,99,0.35);">AI Pick</span>
                                                        </div>
                                                        <h6 class="text-truncate text-center mb-2" title="${product.productName}" style="font-size: 14px; font-weight: 600; color: #444;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" style="color: inherit; text-decoration: none;">${product.productName}</a>
                                                        </h6>
                                                        <div class="text-center font-weight-bold mb-3" style="color: #ff2d55; font-size: 15.5px;">
                                                            <fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
                                                        </div>
                                                    </div>
                                                    <div class="d-flex justify-content-center align-items-center" style="gap: 8px;">
                                                        <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" 
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; padding: 8px 20px; font-weight: 700; font-size: 13px; text-decoration: none; border: none; letter-spacing: 0.5px; flex: 1; text-align: center; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;"
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'">
                                                            CHI TIẾT
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${product.productId}" 
                                                           onclick="return handleWishlistGlobal(event, this, ${product.productId});"
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; width: 42px; height: 36px; display: inline-flex; align-items: center; justify-content: center; font-size: 15px; text-decoration: none; border: none; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;" 
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'"
                                                           title="Thêm vào yêu thích">
                                                            <i class="fa fa-heart-o"></i>
                                                        </a>
                                                    </div>
                                                </div>
                                                <!-- Single Product End -->
                                            </div>
                                        </c:forEach>
                                    </div>         
                            </div>
                            <div class="tab-pane fade" id="featureproducts">
                                <div class="row tf-element-carousel" data-slick-options='{
                                "slidesToShow": 4,
                                "slidesToScroll": 1,
                                "infinite": true,
                                "rows": 2,
                                "arrows": true,
                                "prevArrow": {"buttonClass": "slick-btn slick-prev", "iconClass": "fa fa-angle-left" },
                                "nextArrow": {"buttonClass": "slick-btn slick-next", "iconClass": "fa fa-angle-right" }
                                }' data-slick-responsive='[
                                {"breakpoint":1199, "settings": {
                                "slidesToShow": 3
                                }},
                                {"breakpoint":992, "settings": {
                                "slidesToShow": 2
                                }},
                                {"breakpoint":768, "settings": {
                                "slidesToShow": 2,
                                "arrows": false,
                                "autoplay": true
                                }},
                                {"breakpoint":576, "settings": {
                                "slidesToShow": 1,
                                "arrows": false,
                                "autoplay": true
                                }}
                                ]'>
                                        <c:forEach var="product" items="${Product}">
                                            <div class="col-12">
                                                <!-- Single Product Start -->
                                                <div class="single-product mb-30 p-3" style="background: #fff; height: calc(100% - 30px); display: flex; flex-direction: column; justify-content: space-between; border-radius: 12px; border: 1px solid #ebebeb; box-shadow: 0 4px 15px rgba(0,0,0,0.03);">
                                                    <div>
                                                        <div class="product-img mb-2" style="position: relative; overflow: hidden; border-radius: 8px;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}">
                                                                <img src="${pageContext.request.contextPath}/template/web/images/products/${product.productImage}" alt="${product.productName}" style="height: 180px; width: 100%; object-fit: contain; border-radius: 6px;">
                                                            </a>
                                                            <span style="position: absolute; top: 8px; right: 8px; background: #e91e63; color: #fff; font-size: 11px; font-weight: 700; padding: 2px 8px; border-radius: 12px; box-shadow: 0 2px 6px rgba(233,30,99,0.35);">AI Pick</span>
                                                        </div>
                                                        <h6 class="text-truncate text-center mb-2" title="${product.productName}" style="font-size: 14px; font-weight: 600; color: #444;">
                                                            <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" style="color: inherit; text-decoration: none;">${product.productName}</a>
                                                        </h6>
                                                        <div class="text-center font-weight-bold mb-3" style="color: #ff2d55; font-size: 15.5px;">
                                                            <fmt:formatNumber value="${product.productPrice}" pattern="#,###" /> VNĐ
                                                        </div>
                                                    </div>
                                                    <div class="d-flex justify-content-center align-items-center" style="gap: 8px;">
                                                        <a href="${pageContext.request.contextPath}/single-product?productId=${product.productId}" 
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; padding: 8px 20px; font-weight: 700; font-size: 13px; text-decoration: none; border: none; letter-spacing: 0.5px; flex: 1; text-align: center; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;"
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'">
                                                            CHI TIẾT
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/wishlist?action=add&productId=${product.productId}" 
                                                           onclick="return handleWishlistGlobal(event, this, ${product.productId});"
                                                           style="background: #c8a27a; color: #fff; border-radius: 12px; width: 42px; height: 36px; display: inline-flex; align-items: center; justify-content: center; font-size: 15px; text-decoration: none; border: none; box-shadow: 0 2px 6px rgba(200,162,122,0.3); transition: background 0.2s;" 
                                                           onmouseover="this.style.background='#b89168'"
                                                           onmouseout="this.style.background='#c8a27a'"
                                                           title="Thêm vào yêu thích">
                                                            <i class="fa fa-heart-o"></i>
                                                        </a>
                                                    </div>
                                                </div>
                                                <!-- Single Product End -->
                                            </div>
                                        </c:forEach>
                                    </div>         
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

	<%@include file="/common/web/footer.jsp"%>

</body>
</html>