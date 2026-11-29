<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hồ Sơ Da Cá Nhân - TheFace Cosmetics</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        :root {
            --primary-pink: #e83a6f;
            --primary-gradient: linear-gradient(135deg, #ff758c 0%, #e83a6f 100%);
            --soft-pink: #fff0f5;
            --border-pink: #ffd1dc;
            --text-dark: #2c3e50;
            --text-muted: #6c757d;
        }

        .skin-wizard-container {
            max-width: 960px;
            margin: 0 auto;
        }

        /* Hero Banner */
        .skin-hero-card {
            background: linear-gradient(135deg, #fff5f7 0%, #ffe4ec 100%);
            border-radius: 20px;
            padding: 35px 30px;
            border: 1px solid #ffe0ea;
            box-shadow: 0 10px 30px rgba(232, 58, 111, 0.08);
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }

        .skin-hero-card::after {
            content: '🌸';
            position: absolute;
            right: 20px;
            bottom: -20px;
            font-size: 130px;
            opacity: 0.12;
            pointer-events: none;
        }

        .skin-hero-badge {
            display: inline-block;
            background: var(--primary-gradient);
            color: #fff;
            padding: 6px 16px;
            border-radius: 30px;
            font-size: 12.5px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            box-shadow: 0 4px 10px rgba(232, 58, 111, 0.25);
            margin-bottom: 12px;
        }

        /* Stepper Progress Bar */
        .wizard-stepper {
            display: flex;
            justify-content: space-between;
            position: relative;
            margin-bottom: 35px;
            padding: 0 10px;
        }

        .wizard-stepper::before {
            content: '';
            position: absolute;
            top: 24px;
            left: 5%;
            right: 5%;
            height: 4px;
            background: #e9ecef;
            z-index: 1;
            border-radius: 2px;
        }

        .wizard-stepper-progress {
            position: absolute;
            top: 24px;
            left: 5%;
            height: 4px;
            background: var(--primary-gradient);
            z-index: 2;
            border-radius: 2px;
            transition: width 0.4s ease;
            width: 25%;
        }

        .step-item {
            position: relative;
            z-index: 3;
            text-align: center;
            cursor: pointer;
            flex: 1;
        }

        .step-circle {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: #fff;
            border: 3px solid #dee2e6;
            color: var(--text-muted);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 8px;
            font-weight: 700;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.05);
        }

        .step-item.active .step-circle {
            background: var(--primary-gradient);
            border-color: #fff;
            color: #fff;
            box-shadow: 0 0 0 4px rgba(232, 58, 111, 0.25);
            transform: scale(1.1);
        }

        .step-item.completed .step-circle {
            background: #10b981;
            border-color: #fff;
            color: #fff;
        }

        .step-title {
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted);
            transition: color 0.3s ease;
        }

        .step-item.active .step-title {
            color: var(--primary-pink);
            font-weight: 700;
        }

        /* Step Card Box */
        .wizard-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.06);
            border: 1px solid #f0f0f0;
            padding: 35px 30px;
            margin-bottom: 30px;
        }

        .wizard-step-content {
            display: none;
            animation: fadeIn 0.4s ease-in-out;
        }

        .wizard-step-content.active {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(8px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .step-header {
            margin-bottom: 25px;
            border-bottom: 1px dashed #f0f0f0;
            padding-bottom: 15px;
        }

        .step-header h4 {
            color: var(--text-dark);
            font-weight: 700;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .step-header p {
            color: var(--text-muted);
            margin: 0;
            font-size: 14px;
        }

        /* Visual Option Cards (Skin Type) */
        .option-card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 18px;
            margin-bottom: 20px;
        }

        .skin-option-card {
            position: relative;
            background: #ffffff;
            border: 2px solid #eef0f3;
            border-radius: 16px;
            padding: 20px 18px;
            cursor: pointer;
            transition: all 0.25s ease;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .skin-option-card:hover {
            border-color: var(--border-pink);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(232, 58, 111, 0.12);
        }

        .skin-option-card.selected {
            border-color: var(--primary-pink);
            background: linear-gradient(145deg, #fffbfd 0%, #fff0f5 100%);
            box-shadow: 0 8px 22px rgba(232, 58, 111, 0.18);
        }

        .card-icon {
            font-size: 32px;
            margin-bottom: 12px;
        }

        .card-title {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 6px;
        }

        .card-desc {
            font-size: 13px;
            color: var(--text-muted);
            line-height: 1.5;
            margin-bottom: 10px;
        }

        .card-tip {
            font-size: 11.5px;
            background: #fff;
            padding: 6px 10px;
            border-radius: 8px;
            border: 1px solid #f0f0f0;
            color: #d63384;
            font-weight: 500;
        }

        .card-check-badge {
            position: absolute;
            top: 14px;
            right: 14px;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            border: 2px solid #dee2e6;
            background: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            color: transparent;
            transition: all 0.2s ease;
        }

        .skin-option-card.selected .card-check-badge {
            background: var(--primary-pink);
            border-color: var(--primary-pink);
            color: #fff;
        }

        /* Visual Chip Tags (Concerns, Allergies, Preferences) */
        .chip-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
        }

        .chip-item {
            background: #ffffff;
            border: 2px solid #eef0f3;
            border-radius: 30px;
            padding: 10px 18px;
            font-size: 14px;
            font-weight: 600;
            color: #495057;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            user-select: none;
        }

        .chip-item:hover {
            border-color: var(--border-pink);
            background: #fffbfd;
            transform: translateY(-2px);
        }

        .chip-item.selected {
            background: var(--primary-pink);
            border-color: var(--primary-pink);
            color: #fff;
            box-shadow: 0 4px 12px rgba(232, 58, 111, 0.25);
        }

        .chip-item .chip-check {
            font-size: 12px;
            display: none;
        }

        .chip-item.selected .chip-check {
            display: inline-block;
        }

        /* Smart Guide Box */
        .smart-guide-box {
            background: #fdf8e8;
            border: 1px solid #fae8a4;
            border-radius: 12px;
            padding: 15px 18px;
            margin-top: 15px;
            font-size: 13.5px;
            color: #795548;
        }

        .smart-guide-toggle {
            color: #b45309;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        /* Review Summary Box */
        .profile-summary-box {
            background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
            border: 1px solid #e0e0e0;
            border-radius: 16px;
            padding: 20px;
            margin-top: 25px;
        }

        .summary-badge-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 8px;
        }

        .summary-badge {
            background: #fff;
            border: 1px solid #ffd1dc;
            color: var(--primary-pink);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12.5px;
            font-weight: 600;
        }

        /* Wizard Footer Buttons */
        .wizard-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }

        .btn-wizard-prev {
            background: #f8f9fa;
            color: #495057;
            border: 1px solid #ced4da;
            padding: 10px 24px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.2s;
        }

        .btn-wizard-prev:hover {
            background: #e9ecef;
            color: #212529;
        }

        .btn-wizard-next, .btn-wizard-submit {
            background: var(--primary-gradient);
            color: #fff;
            border: none;
            padding: 12px 32px;
            border-radius: 25px;
            font-weight: 700;
            font-size: 15px;
            box-shadow: 0 4px 15px rgba(232, 58, 111, 0.35);
            transition: all 0.25s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-wizard-next:hover, .btn-wizard-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(232, 58, 111, 0.45);
            color: #fff;
        }

        .success-banner {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            border: 1px solid #6ee7b7;
            border-radius: 16px;
            padding: 20px 24px;
            margin-bottom: 25px;
            color: #065f46;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
        }

        @media (max-width: 768px) {
            .wizard-stepper .step-title {
                display: none;
            }
            .step-circle {
                width: 40px;
                height: 40px;
                font-size: 14px;
            }
            .wizard-card {
                padding: 25px 18px;
            }
            .skin-hero-card {
                padding: 25px 20px;
            }
        }
    </style>
</head>
<body>
    <%@include file="/common/web/header.jsp"%>

    <div class="page-banner-section section bg-gray pt-30 pb-30">
        <div class="container">
            <div class="row">
                <div class="col">
                    <div class="page-banner text-center">
                        <h2 style="margin: 0; font-weight: 700; color: #333;">Hồ Sơ Làn Da Cá Nhân</h2>
                        <ul class="page-breadcrumb">
                            <li><a href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                            <li>Hồ sơ da cá nhân</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="register-section section pt-40 pb-60">
        <div class="container skin-wizard-container">

            <!-- Success Alert Banner if redirected with saved=true -->
            <c:if test="${param.saved == 'true' || param.profileSuccess == 'true'}">
                <div class="success-banner">
                    <div class="d-flex align-items-center">
                        <span style="font-size: 32px; margin-right: 15px;">🎉</span>
                        <div>
                            <h5 style="margin: 0; font-weight: 700; color: #065f46;">Hồ sơ da của bạn đã được lưu thành công!</h5>
                            <p style="margin: 4px 0 0 0; font-size: 13.5px; color: #047857;">
                                Trợ lý AI và hệ thống đã cập nhật dữ liệu để gợi ý chuẩn xác các sản phẩm mỹ phẩm phù hợp nhất cho bạn.
                            </p>
                        </div>
                    </div>
                    <div>
                        <button type="button" class="btn btn-sm font-weight-bold px-3 py-2"
                                onclick="if(window.openAIChat) window.openAIChat('Dựa trên hồ sơ da vừa lưu của tôi, hãy tư vấn cho tôi chu trình chăm sóc da hoàn chỉnh!');"
                                style="background: #059669; color: #fff; border-radius: 20px;">
                            💬 Nhận tư vấn AI ngay
                        </button>
                        <a href="${pageContext.request.contextPath}/home#ai-recommendations" class="btn btn-sm btn-outline-success font-weight-bold px-3 py-2 ml-2" style="border-radius: 20px;">
                            🛍️ Xem đề xuất tại Home
                        </a>
                    </div>
                </div>
            </c:if>

            <!-- Hero Intro Card -->
            <div class="skin-hero-card">
                <span class="skin-hero-badge">Trí tuệ nhân tạo TheFace AI</span>
                <h3 style="color: #2c3e50; font-weight: 800; margin-bottom: 8px;">
                    Hiểu Rõ Làn Da — Tự Tin Chọn Mỹ Phẩm Phù Hợp
                </h3>
                <p style="color: #666; font-size: 14.5px; max-width: 680px; margin-bottom: 12px; line-height: 1.6;">
                    Chỉ với 4 bước đơn giản, hồ sơ da cá nhân giúp hệ thống loại trừ các thành phần gây dị ứng,
                    và thuật toán AI của TheFace sẽ tự động đề xuất mỹ phẩm tối ưu nhất cho riêng bạn.
                </p>
                <div class="d-flex flex-wrap gap-2" style="gap: 12px;">
                    <span class="badge badge-light p-2" style="font-size: 12px; border-radius: 12px; color: #e83a6f; background: #fff;">✨ Cá nhân hóa 100%</span>
                    <span class="badge badge-light p-2" style="font-size: 12px; border-radius: 12px; color: #28a745; background: #fff;">🌿 Lọc thành phần dị ứng</span>
                    <span class="badge badge-light p-2" style="font-size: 12px; border-radius: 12px; color: #0284c7; background: #fff;">🤖 Gợi ý chuẩn bác sĩ da liễu</span>
                </div>
            </div>

            <!-- Stepper Indicator -->
            <div class="wizard-stepper">
                <div class="wizard-stepper-progress" id="stepperProgressBar"></div>
                <div class="step-item active" onclick="goToStep(1)" id="stepItem1">
                    <div class="step-circle"><i class="fa fa-tint"></i></div>
                    <div class="step-title">1. Loại da</div>
                </div>
                <div class="step-item" onclick="goToStep(2)" id="stepItem2">
                    <div class="step-circle"><i class="fa fa-crosshairs"></i></div>
                    <div class="step-title">2. Vấn đề da</div>
                </div>
                <div class="step-item" onclick="goToStep(3)" id="stepItem3">
                    <div class="step-circle"><i class="fa fa-user"></i></div>
                    <div class="step-title">3. Tuổi & Ngân sách</div>
                </div>
                <div class="step-item" onclick="goToStep(4)" id="stepItem4">
                    <div class="step-circle"><i class="fa fa-shield"></i></div>
                    <div class="step-title">4. Dị ứng & Sở thích</div>
                </div>
            </div>

            <!-- Main Form Card -->
            <div class="wizard-card">
                <form id="skinProfileForm" action="${pageContext.request.contextPath}/skin-profile" method="post">
                    
                    <!-- ============================================== -->
                    <!-- BƯỚC 1: LOẠI DA CHÍNH -->
                    <!-- ============================================== -->
                    <div class="wizard-step-content active" id="stepContent1">
                        <div class="step-header">
                            <h4><span>💧</span> Bước 1: Loại da chính của bạn</h4>
                            <p>Chọn loại da miêu tả chính xác nhất tình trạng khuôn mặt bạn mỗi ngày.</p>
                        </div>

                        <!-- Hidden input for skinType -->
                        <input type="hidden" name="skinType" id="inputSkinType" value="${not empty profile.skinType ? profile.skinType : 'da_dau'}">

                        <div class="option-card-grid">
                            <!-- Da dầu -->
                            <div class="skin-option-card ${profile.skinType == 'da_dau' || empty profile.skinType ? 'selected' : ''}"
                                 onclick="selectSkinType('da_dau', this)">
                                <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                <div>
                                    <div class="card-icon">💧</div>
                                    <div class="card-title">Da Dầu (Oily Skin)</div>
                                    <div class="card-desc">Bề mặt tiết nhiều dầu nhờn khắp mặt, lỗ chân lông to, dễ bóng dầu và dễ phát sinh mụn trứng cá.</div>
                                </div>
                                <div class="card-tip">💡 Tip: Ưu tiên kết cấu gel mỏng nhẹ, kiềm dầu, làm sạch sâu.</div>
                            </div>

                            <!-- Da khô -->
                            <div class="skin-option-card ${profile.skinType == 'da_kho' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_kho', this)">
                                <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                <div>
                                    <div class="card-icon">🌵</div>
                                    <div class="card-title">Da Khô (Dry Skin)</div>
                                    <div class="card-desc">Da thiếu ẩm, bề mặt thô ráp, dễ bong tróc vảy nhỏ li ti và có cảm giác căng tức sau khi rửa mặt.</div>
                                </div>
                                <div class="card-tip">💡 Tip: Cần dưỡng ẩm đa tầng, Ceramide & phục hồi màng ẩm.</div>
                            </div>

                            <!-- Da thường -->
                            <div class="skin-option-card ${profile.skinType == 'da_thuong' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_thuong', this)">
                                <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                <div>
                                    <div class="card-icon">✨</div>
                                    <div class="card-title">Da Thường (Normal Skin)</div>
                                    <div class="card-desc">Độ ẩm và dầu cân bằng hoàn hảo, bề mặt da mịn màng, lỗ chân lông nhỏ, hầu như không có khuyết điểm.</div>
                                </div>
                                <div class="card-tip">💡 Tip: Chăm sóc cơ bản, chống nắng và duy trì độ khỏe khoắn.</div>
                            </div>

                            <!-- Da hỗn hợp -->
                            <div class="skin-option-card ${profile.skinType == 'da_hon_hop' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_hon_hop', this)">
                                <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                <div>
                                    <div class="card-icon">⚖️</div>
                                    <div class="card-title">Da Hỗn Hợp (Combination)</div>
                                    <div class="card-desc">Đổ nhiều dầu vùng chữ T (trán, mũi, cằm) nhưng lại bình thường hoặc khô ráp ở hai bên má.</div>
                                </div>
                                <div class="card-tip">💡 Tip: Cân bằng phân vùng, làm sạch vùng T và dưỡng ẩm vùng má.</div>
                            </div>

                            <!-- Da nhạy cảm -->
                            <div class="skin-option-card ${profile.skinType == 'da_nhay_cam' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_nhay_cam', this)">
                                <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                <div>
                                    <div class="card-icon">🌸</div>
                                    <div class="card-title">Da Nhạy Cảm (Sensitive)</div>
                                    <div class="card-desc">Da mỏng manh, dễ ửng đỏ, ngứa rát hoặc châm chích khi đổi thời tiết hoặc dùng mỹ phẩm lạ.</div>
                                </div>
                                <div class="card-tip">💡 Tip: Tránh hương liệu/cồn, ưu tiên Rau má, B5, Ceramide.</div>
                            </div>
                        </div>

                        <!-- Guide Dropdown -->
                        <div class="smart-guide-box">
                            <div class="smart-guide-toggle" onclick="$('#guideDetail').slideToggle(200);">
                                <span><i class="fa fa-lightbulb-o mr-1"></i> Chưa chắc chắn về loại da của mình? Nhấn vào đây để xem mẹo phân biệt nhanh!</span>
                                <i class="fa fa-angle-down"></i>
                            </div>
                            <div id="guideDetail" style="display: none; margin-top: 10px; font-size: 13px; line-height: 1.6;">
                                <strong>Cách test sau 30 phút rửa mặt (không thoa bất kỳ dưỡng chất nào):</strong>
                                <ul class="pl-3 mt-1 mb-0">
                                    <li>Nếu cả mặt bóng dầu: Bạn có <strong>Da Dầu</strong>.</li>
                                    <li>Nếu da căng, khó chịu, hơi rát hoặc bong tróc: Bạn có <strong>Da Khô</strong>.</li>
                                    <li>Nếu chỉ bóng trán, mũi, cằm còn má bình thường/khô: Bạn có <strong>Da Hỗn Hợp</strong>.</li>
                                    <li>Nếu da thoải mái, mềm mại: Bạn sở hữu <strong>Da Thường</strong>.</li>
                                    <li>Nếu da ửng đỏ, nóng rát hoặc châm chích: Bạn có <strong>Da Nhạy Cảm</strong>.</li>
                                </ul>
                            </div>
                        </div>

                        <div class="wizard-footer">
                            <div></div>
                            <button type="button" class="btn-wizard-next" onclick="goToStep(2)">
                                Tiếp tục: Vấn đề da <i class="fa fa-arrow-right"></i>
                            </button>
                        </div>
                    </div>

                    <!-- ============================================== -->
                    <!-- BƯỚC 2: CÁC VẤN ĐỀ VỀ DA -->
                    <!-- ============================================== -->
                    <div class="wizard-step-content" id="stepContent2">
                        <div class="step-header">
                            <h4><span>🎯</span> Bước 2: Tình trạng & Mục tiêu điều trị</h4>
                            <p>Chọn tất cả các vấn đề da bạn đang gặp phải hoặc mong muốn cải thiện nhất.</p>
                        </div>

                        <!-- Hidden select or checkboxes -->
                        <div class="chip-grid" id="concernsChipGrid">
                            <!-- Mun -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'mun') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="mun" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'mun') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>🩹 Mụn trứng cá, mụn viêm, mụn ẩn</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Tham nam -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'tham') || fn:contains(profile.skinConcerns, 'nam') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="tham_nam" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'tham') || fn:contains(profile.skinConcerns, 'nam') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>🌑 Thâm mụn, tàn nhang, sạm nám</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Lo chan long -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'lo_chan_long') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="lo_chan_long" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'lo_chan_long') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>🔍 Lỗ chân lông to, sợi bã nhờn</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Lao hoa -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'lao_hoa') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="lao_hoa" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'lao_hoa') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>⏳ Lão hóa, nếp nhăn, kém săn chắc</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Kho bong troc -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'kho') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="kho_bong_troc" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'kho') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>💧 Thiếu ẩm, khô ráp, bong tróc</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Nhay cam -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'nhay_cam') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="nhay_cam" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'nhay_cam') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>🚨 Dễ kích ứng, mẩn đỏ, châm chích</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Khong deu mau -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'khong_deu_mau') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="khong_deu_mau" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'khong_deu_mau') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>☀️ Da xỉn màu, không đều màu</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>

                            <!-- Nhon -->
                            <label class="chip-item ${fn:contains(profile.skinConcerns, 'nhon') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="nhon" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'nhon') ? 'checked' : ''} onchange="toggleChip(this)">
                                <span>⚡ Đổ dầu quá mức, nhờn dính</span>
                                <i class="fa fa-check chip-check"></i>
                            </label>
                        </div>

                        <div class="wizard-footer">
                            <button type="button" class="btn-wizard-prev" onclick="goToStep(1)">
                                <i class="fa fa-arrow-left"></i> Quay lại
                            </button>
                            <button type="button" class="btn-wizard-next" onclick="goToStep(3)">
                                Tiếp tục: Tuổi & Ngân sách <i class="fa fa-arrow-right"></i>
                            </button>
                        </div>
                    </div>

                    <!-- ============================================== -->
                    <!-- BƯỚC 3: ĐỘ TUỔI VÀ NGÂN SÁCH -->
                    <!-- ============================================== -->
                    <div class="wizard-step-content" id="stepContent3">
                        <div class="step-header">
                            <h4><span>🎂</span> Bước 3: Nhóm tuổi & Mức ngân sách</h4>
                            <p>Giúp thuật toán đề xuất các sản phẩm có công thức và mức giá hợp lý nhất.</p>
                        </div>

                        <!-- 1. Độ tuổi -->
                        <div class="form-group mb-4">
                            <label class="font-weight-bold mb-3" style="color: #2c3e50; font-size: 15px;">
                                <i class="fa fa-calendar-check-o text-danger mr-1"></i> Nhóm tuổi của bạn:
                            </label>
                            <input type="hidden" name="ageRange" id="inputAgeRange" value="${not empty profile.ageRange ? profile.ageRange : '18_25'}">

                            <div class="option-card-grid" style="grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));">
                                <div class="skin-option-card ${profile.ageRange == 'under_18' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputAgeRange', 'under_18', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 26px;">🎒</div>
                                    <div class="card-title" style="font-size: 14.5px;">Dưới 18 tuổi</div>
                                    <div class="card-desc" style="font-size: 12px;">Học sinh, tuổi dậy thì.</div>
                                </div>

                                <div class="skin-option-card ${profile.ageRange == '18_25' || empty profile.ageRange ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputAgeRange', '18_25', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 26px;">🎓</div>
                                    <div class="card-title" style="font-size: 14.5px;">18 - 25 tuổi</div>
                                    <div class="card-desc" style="font-size: 12px;">Sinh viên, mới đi làm.</div>
                                </div>

                                <div class="skin-option-card ${profile.ageRange == '26_35' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputAgeRange', '26_35', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 26px;">💼</div>
                                    <div class="card-title" style="font-size: 14.5px;">26 - 35 tuổi</div>
                                    <div class="card-desc" style="font-size: 12px;">Đi làm, ngừa lão hóa.</div>
                                </div>

                                <div class="skin-option-card ${profile.ageRange == '36_45' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputAgeRange', '36_45', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 26px;">🌟</div>
                                    <div class="card-title" style="font-size: 14.5px;">36 - 45 tuổi</div>
                                    <div class="card-desc" style="font-size: 12px;">Chăm sóc chuyên sâu.</div>
                                </div>

                                <div class="skin-option-card ${profile.ageRange == 'over_45' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputAgeRange', 'over_45', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 26px;">👑</div>
                                    <div class="card-title" style="font-size: 14.5px;">Trên 45 tuổi</div>
                                    <div class="card-desc" style="font-size: 12px;">Phục hồi & nâng cơ.</div>
                                </div>
                            </div>
                        </div>

                        <!-- 2. Ngân sách -->
                        <div class="form-group mb-3">
                            <label class="font-weight-bold mb-3" style="color: #2c3e50; font-size: 15px;">
                                <i class="fa fa-money text-success mr-1"></i> Mức ngân sách ưu tiên cho mỗi sản phẩm:
                            </label>
                            <input type="hidden" name="budgetRange" id="inputBudgetRange" value="${not empty profile.budgetRange ? profile.budgetRange : 'medium'}">

                            <div class="option-card-grid" style="grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));">
                                <div class="skin-option-card ${profile.budgetRange == 'low' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputBudgetRange', 'low', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 28px;">🪙</div>
                                    <div class="card-title">Tiết kiệm</div>
                                    <div class="card-desc">Dưới 300.000 VNĐ. Mỹ phẩm bình dân, hiệu quả kinh tế cao.</div>
                                </div>

                                <div class="skin-option-card ${profile.budgetRange == 'medium' || empty profile.budgetRange ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputBudgetRange', 'medium', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 28px;">💳</div>
                                    <div class="card-title">Tiêu chuẩn</div>
                                    <div class="card-desc">300.000 - 800.000 VNĐ. Phổ biến, chất lượng tin cậy từ các thương hiệu lớn.</div>
                                </div>

                                <div class="skin-option-card ${profile.budgetRange == 'high' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputBudgetRange', 'high', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 28px;">💎</div>
                                    <div class="card-title">Cao cấp</div>
                                    <div class="card-desc">800.000 - 2.000.000 VNĐ. Dược mỹ phẩm chuyên khoa, thành phần độc quyền.</div>
                                </div>

                                <div class="skin-option-card ${profile.budgetRange == 'premium' ? 'selected' : ''}"
                                     onclick="selectOptionSingle('inputBudgetRange', 'premium', this)">
                                    <span class="card-check-badge"><i class="fa fa-check"></i></span>
                                    <div class="card-icon" style="font-size: 28px;">👑</div>
                                    <div class="card-title">Sang trọng (Luxury)</div>
                                    <div class="card-desc">Trên 2.000.000 VNĐ. Dòng Hi-End đẳng cấp quốc tế.</div>
                                </div>
                            </div>
                        </div>

                        <div class="wizard-footer">
                            <button type="button" class="btn-wizard-prev" onclick="goToStep(2)">
                                <i class="fa fa-arrow-left"></i> Quay lại
                            </button>
                            <button type="button" class="btn-wizard-next" onclick="goToStep(4)">
                                Tiếp tục: Dị ứng & Sở thích <i class="fa fa-arrow-right"></i>
                            </button>
                        </div>
                    </div>

                    <!-- ============================================== -->
                    <!-- BƯỚC 4: DỊ ỨNG & SỞ THÍCH CÁ NHÂN -->
                    <!-- ============================================== -->
                    <div class="wizard-step-content" id="stepContent4">
                        <div class="step-header">
                            <h4><span>🛡️</span> Bước 4: Thành phần dị ứng & Tiêu chí ưu tiên</h4>
                            <p>AI sẽ sàng lọc thành phần để bảo vệ làn da của bạn tối đa.</p>
                        </div>

                        <!-- 1. Thành phần dị ứng -->
                        <div class="form-group mb-4">
                            <label class="font-weight-bold" style="color: #2c3e50; font-size: 15px;">
                                <i class="fa fa-ban text-danger mr-1"></i> Thành phần bạn bị dị ứng hoặc muốn tránh:
                            </label>
                            <div class="chip-grid mb-2">
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Cồn khô (Alcohol)', this)">🚫 Cồn khô (Alcohol)</span>
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Paraben', this)">🚫 Paraben</span>
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Hương liệu nhân tạo (Fragrance)', this)">🚫 Hương liệu (Fragrance)</span>
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Dầu khoáng (Mineral oil)', this)">🚫 Dầu khoáng (Mineral oil)</span>
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Sulfate (SLS/SLES)', this)">🚫 Sulfate</span>
                                <span class="chip-item" onclick="toggleTagToInput('allergiesInput', 'Silicone', this)">🚫 Silicone</span>
                            </div>
                            <input type="text" name="allergies" id="allergiesInput" value="${profile.allergies}" class="form-control"
                                   placeholder="Bấm chọn các nút phía trên hoặc nhập thêm thành phần khác..."
                                   style="height: 46px; border-radius: 10px; border: 1.5px solid #e0e0e0; font-size: 14px;">
                            <small class="form-text text-muted mt-2">
                                <i class="fa fa-info-circle text-primary mr-1"></i> AI sẽ tự động loại bỏ mọi sản phẩm chứa các thành phần này khỏi danh sách đề xuất.
                            </small>
                        </div>

                        <!-- 2. Sở thích cá nhân -->
                        <div class="form-group mb-4">
                            <label class="font-weight-bold" style="color: #2c3e50; font-size: 15px;">
                                <i class="fa fa-heart text-danger mr-1"></i> Sở thích & Tiêu chí mỹ phẩm ưu tiên:
                            </label>
                            <div class="chip-grid mb-2">
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Thuần chay (Vegan)', this)">🌱 Thuần chay (Vegan)</span>
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Không thử nghiệm động vật (Cruelty-free)', this)">🐰 Cruelty-Free</span>
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Chiết xuất thiên nhiên', this)">🌿 Chiết xuất thiên nhiên</span>
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Dược mỹ phẩm lành tính', this)">🧪 Dược mỹ phẩm</span>
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Không mùi nhân tạo', this)">🍃 Không mùi (Fragrance-free)</span>
                                <span class="chip-item" onclick="toggleTagToInput('preferencesInput', 'Cấp ẩm sâu', this)">💧 Cấp ẩm sâu</span>
                            </div>
                            <input type="text" name="preferences" id="preferencesInput" value="${profile.preferences}" class="form-control"
                                   placeholder="Bấm chọn các nút phía trên hoặc nhập tiêu chí của bạn..."
                                   style="height: 46px; border-radius: 10px; border: 1.5px solid #e0e0e0; font-size: 14px;">
                        </div>

                        <!-- Real-time Summary Card -->
                        <div class="profile-summary-box">
                            <div class="d-flex align-items-center mb-2">
                                <span style="font-size: 22px; margin-right: 8px;">📋</span>
                                <h6 style="margin: 0; font-weight: 700; color: #2c3e50;">Tóm tắt hồ sơ da của bạn</h6>
                            </div>
                            <div class="summary-badge-group" id="liveSummaryBadges">
                                <span class="summary-badge" id="sumSkinType">Loại da: Đang cập nhật...</span>
                                <span class="summary-badge" id="sumAge">Tuổi: Đang cập nhật...</span>
                                <span class="summary-badge" id="sumBudget">Ngân sách: Đang cập nhật...</span>
                            </div>
                            <p class="mb-0 mt-3" style="font-size: 13px; color: #555;">
                                🤖 <strong>Sẵn sàng:</strong> Sau khi lưu, bạn có thể trò chuyện với <strong>Tư vấn viên AI</strong> ở góc phải màn hình để nhận trọn bộ Routine chăm sóc da tối ưu nhất!
                            </p>
                        </div>

                        <div class="wizard-footer">
                            <button type="button" class="btn-wizard-prev" onclick="goToStep(3)">
                                <i class="fa fa-arrow-left"></i> Quay lại
                            </button>
                            <button type="submit" class="btn-wizard-submit">
                                <i class="fa fa-check-circle"></i> Lưu Hồ Sơ Da Ngay
                            </button>
                        </div>
                    </div>

                </form>
            </div>

        </div>
    </div>

    <%@include file="/common/web/footer.jsp"%>

    <script>
    var currentStep = 1;
    var totalSteps = 4;

    function goToStep(stepNumber) {
        if (stepNumber < 1 || stepNumber > totalSteps) return;
        currentStep = stepNumber;

        // Cập nhật tab nội dung
        $('.wizard-step-content').removeClass('active');
        $('#stepContent' + stepNumber).addClass('active');

        // Cập nhật stepper indicator
        for (var i = 1; i <= totalSteps; i++) {
            var stepItem = $('#stepItem' + i);
            if (i < stepNumber) {
                stepItem.removeClass('active').addClass('completed');
            } else if (i === stepNumber) {
                stepItem.addClass('active').removeClass('completed');
            } else {
                stepItem.removeClass('active completed');
            }
        }

        // Cập nhật thanh tiến trình %
        var percent = ((stepNumber - 1) / (totalSteps - 1)) * 90 + 5;
        $('#stepperProgressBar').css('width', percent + '%');

        // Cập nhật bản tóm tắt hồ sơ nếu sang bước 4
        if (stepNumber === 4) {
            updateLiveSummary();
        }

        // Cuộn mượt đến đầu form
        $('html, body').animate({
            scrollTop: $('.wizard-card').offset().top - 80
        }, 300);
    }

    // Chọn loại da (Radio single)
    function selectSkinType(val, elem) {
        $('#inputSkinType').val(val);
        $('.option-card-grid .skin-option-card').removeClass('selected');
        $(elem).addClass('selected');
        updateLiveSummary();
    }

    // Chọn đơn (Tuổi, Ngân sách)
    function selectOptionSingle(inputId, val, elem) {
        $('#' + inputId).val(val);
        $(elem).siblings('.skin-option-card').removeClass('selected');
        $(elem).addClass('selected');
        updateLiveSummary();
    }

    // Toggle chip checkbox vấn đề da
    function toggleChip(checkbox) {
        var label = $(checkbox).closest('.chip-item');
        if (checkbox.checked) {
            label.addClass('selected');
        } else {
            label.removeClass('selected');
        }
        updateLiveSummary();
    }

    // Thêm/Xóa tag vào ô input văn bản
    function toggleTagToInput(inputId, tagText, elem) {
        var input = document.getElementById(inputId);
        if (!input) return;
        var currentVal = input.value.trim();
        var tags = currentVal ? currentVal.split(',').map(function(s){ return s.trim(); }).filter(Boolean) : [];

        var index = tags.indexOf(tagText);
        if (index >= 0) {
            tags.splice(index, 1);
            $(elem).removeClass('selected');
        } else {
            tags.push(tagText);
            $(elem).addClass('selected');
        }

        input.value = tags.join(', ');
    }

    // Đồng bộ các tag pill nếu ô input đã có sẵn dữ liệu từ trước
    function syncInitialTags() {
        ['allergiesInput', 'preferencesInput'].forEach(function(id) {
            var input = document.getElementById(id);
            if (input && input.value) {
                var text = input.value.toLowerCase();
                var container = $(input).siblings('.chip-grid');
                container.find('.chip-item').each(function() {
                    var tag = $(this).text().replace(/^[🚫🌱🐰🌿🧪🍃💧\s]+/, '').trim().toLowerCase();
                    if (tag && text.indexOf(tag) >= 0) {
                        $(this).addClass('selected');
                    }
                });
            }
        });
    }

    // Tóm tắt dữ liệu trực tiếp ở Bước 4
    function updateLiveSummary() {
        var skinNames = {
            'da_dau': '💧 Da dầu',
            'da_kho': '🌵 Da khô',
            'da_thuong': '✨ Da thường',
            'da_hon_hop': '⚖️ Da hỗn hợp',
            'da_nhay_cam': '🌸 Da nhạy cảm'
        };
        var ageNames = {
            'under_18': 'Dưới 18 tuổi',
            '18_25': '18 - 25 tuổi',
            '26_35': '26 - 35 tuổi',
            '36_45': '36 - 45 tuổi',
            'over_45': 'Trên 45 tuổi'
        };
        var budgetNames = {
            'low': 'Tiết kiệm (< 300k)',
            'medium': 'Tiêu chuẩn (300k - 800k)',
            'high': 'Cao cấp (800k - 2tr)',
            'premium': 'Sang trọng (> 2tr)'
        };

        var curSkin = $('#inputSkinType').val();
        var curAge = $('#inputAgeRange').val();
        var curBudget = $('#inputBudgetRange').val();

        $('#sumSkinType').text('Loại da: ' + (skinNames[curSkin] || curSkin));
        $('#sumAge').text('Độ tuổi: ' + (ageNames[curAge] || curAge));
        $('#sumBudget').text('Ngân sách: ' + (budgetNames[curBudget] || curBudget));
    }

    // Khởi tạo trạng thái khi trang load
    $(document).ready(function() {
        syncInitialTags();
        updateLiveSummary();
        goToStep(1);
    });
    </script>
</body>
</html>
