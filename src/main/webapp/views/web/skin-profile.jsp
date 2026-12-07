<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hồ Sơ Làn Da - TheFace Cosmetics</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        .skin-page-wrapper {
            background: #f8f9fb;
            padding: 36px 0 70px;
            min-height: calc(100vh - 180px);
        }

        .skin-container {
            max-width: 820px;
            margin: 0 auto;
            padding: 0 16px;
        }

        .skin-page-header {
            margin-bottom: 24px;
        }

        .skin-page-header h2 {
            font-size: 26px;
            font-weight: 700;
            color: #111827;
            margin: 0 0 6px 0;
        }

        .skin-page-header p {
            font-size: 14.5px;
            color: #6b7280;
            margin: 0;
        }

        .skin-alert-saved {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            color: #065f46;
            border-radius: 12px;
            padding: 14px 18px;
            margin-bottom: 22px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .skin-alert-saved-text {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
            font-weight: 600;
        }

        .skin-alert-actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .skin-alert-btn {
            font-size: 13px;
            font-weight: 600;
            padding: 7px 14px;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            text-decoration: none !important;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .skin-alert-btn-primary {
            background: #059669;
            color: #fff !important;
        }

        .skin-alert-btn-outline {
            background: #fff;
            color: #065f46 !important;
            border: 1px solid #6ee7b7;
        }

        .skin-card {
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(17, 24, 39, 0.04);
            overflow: hidden;
        }

        .skin-section {
            padding: 26px 28px;
            border-bottom: 1px solid #f0f2f5;
        }

        .skin-section:last-of-type {
            border-bottom: none;
        }

        .skin-section-head {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 16px;
            flex-wrap: wrap;
        }

        .skin-section-title {
            font-size: 16px;
            font-weight: 700;
            color: #111827;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .skin-step-num {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: #fce7f3;
            color: #e91e63;
            font-size: 12.5px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .skin-section-hint {
            font-size: 13px;
            color: #6b7280;
        }

        /* Grid chọn loại da */
        .skin-type-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 12px;
        }

        .skin-type-card {
            position: relative;
            background: #fff;
            border: 1.5px solid #e5e7eb;
            border-radius: 12px;
            padding: 14px;
            cursor: pointer;
            transition: border-color 0.2s ease, background 0.2s ease, box-shadow 0.2s ease;
            user-select: none;
        }

        .skin-type-card:hover {
            border-color: #f48fb1;
            background: #fffafc;
        }

        .skin-type-card.selected {
            border-color: #e91e63;
            background: #fff5f8;
            box-shadow: 0 0 0 1px #e91e63;
        }

        .skin-type-check {
            position: absolute;
            top: 10px;
            right: 10px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            border: 1.5px solid #d1d5db;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            color: transparent;
            background: #fff;
        }

        .skin-type-card.selected .skin-type-check {
            background: #e91e63;
            border-color: #e91e63;
            color: #fff;
        }

        .skin-type-name {
            font-size: 14.5px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
            padding-right: 22px;
        }

        .skin-type-desc {
            font-size: 12.5px;
            color: #6b7280;
            line-height: 1.45;
            margin: 0;
        }

        .skin-guide-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-top: 12px;
            font-size: 13px;
            color: #e91e63;
            font-weight: 600;
            cursor: pointer;
            background: none;
            border: none;
            padding: 0;
        }

        .skin-guide-panel {
            display: none;
            margin-top: 10px;
            padding: 12px 16px;
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            font-size: 13px;
            color: #374151;
            line-height: 1.6;
        }

        .skin-guide-panel ul {
            margin: 6px 0 0 18px;
            padding: 0;
        }

        /* Chip / Pill chọn đơn & chọn nhiều */
        .skin-pill-group {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .skin-pill {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 9px 15px;
            border-radius: 999px;
            border: 1.5px solid #e5e7eb;
            background: #fff;
            color: #374151;
            font-size: 13.5px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.18s ease;
            user-select: none;
            margin: 0;
        }

        .skin-pill:hover {
            border-color: #f48fb1;
            color: #111827;
        }

        .skin-pill.selected {
            background: #e91e63;
            border-color: #e91e63;
            color: #fff;
            font-weight: 600;
        }

        .skin-pill .pill-check {
            display: none;
            font-size: 11px;
        }

        .skin-pill.selected .pill-check {
            display: inline-block;
        }

        .skin-sub-label {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 10px;
        }

        .skin-input {
            width: 100%;
            height: 42px;
            padding: 0 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            font-size: 13.5px;
            color: #111827;
            background: #fff;
            outline: none;
            transition: border-color 0.2s;
            margin-top: 10px;
        }

        .skin-input:focus {
            border-color: #e91e63;
        }

        .skin-footer-bar {
            padding: 20px 28px;
            background: #fafafa;
            border-top: 1px solid #f0f2f5;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .skin-footer-note {
            font-size: 13px;
            color: #6b7280;
        }

        .skin-btn-save {
            background: #e91e63;
            color: #fff;
            border: none;
            border-radius: 10px;
            padding: 11px 28px;
            font-size: 14.5px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 12px rgba(233, 30, 99, 0.28);
            transition: background 0.2s, transform 0.15s;
        }

        .skin-btn-save:hover {
            background: #d81b60;
            transform: translateY(-1px);
        }

        @media (max-width: 640px) {
            .skin-section {
                padding: 20px 18px;
            }
            .skin-footer-bar {
                padding: 16px 18px;
            }
            .skin-btn-save {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <%@include file="/common/web/header.jsp"%>

    <div class="skin-page-wrapper">
        <div class="skin-container">
            <div class="skin-page-header">
                <h2>Hồ sơ làn da của bạn</h2>
                <p>Chọn nhanh thông tin làn da để TheFace AI gợi ý sản phẩm và lọc thành phần dị ứng chuẩn xác hơn.</p>
            </div>

            <c:if test="${param.saved == 'true' || param.profileSuccess == 'true'}">
                <div class="skin-alert-saved">
                    <div class="skin-alert-saved-text">
                        <i class="fa fa-check-circle" style="font-size: 18px;"></i>
                        <span>Đã lưu hồ sơ da thành công!</span>
                    </div>
                    <div class="skin-alert-actions">
                        <button type="button" class="skin-alert-btn skin-alert-btn-primary"
                                onclick="if(window.openAIChat) window.openAIChat('Dựa trên hồ sơ da vừa lưu của tôi, hãy tư vấn cho tôi chu trình chăm sóc da phù hợp!');">
                            <i class="fa fa-comments"></i> Tư vấn AI ngay
                        </button>
                        <a href="${pageContext.request.contextPath}/home#ai-recommendations" class="skin-alert-btn skin-alert-btn-outline">
                            Xem gợi ý
                        </a>
                    </div>
                </div>
            </c:if>

            <div class="skin-card">
                <form id="skinProfileForm" action="${pageContext.request.contextPath}/skin-profile" method="post">

                    <!-- 1. Loại da -->
                    <div class="skin-section">
                        <div class="skin-section-head">
                            <h3 class="skin-section-title"><span class="skin-step-num">1</span> Loại da chính</h3>
                            <span class="skin-section-hint">Chọn 1 loại phù hợp nhất</span>
                        </div>

                        <input type="hidden" name="skinType" id="inputSkinType" value="${not empty profile.skinType ? profile.skinType : 'da_dau'}">

                        <div class="skin-type-grid">
                            <div class="skin-type-card ${profile.skinType == 'da_dau' || empty profile.skinType ? 'selected' : ''}"
                                 onclick="selectSkinType('da_dau', this)">
                                <span class="skin-type-check"><i class="fa fa-check"></i></span>
                                <div class="skin-type-name">Da dầu</div>
                                <p class="skin-type-desc">Bóng dầu khắp mặt, lỗ chân lông to, dễ nổi mụn.</p>
                            </div>

                            <div class="skin-type-card ${profile.skinType == 'da_kho' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_kho', this)">
                                <span class="skin-type-check"><i class="fa fa-check"></i></span>
                                <div class="skin-type-name">Da khô</div>
                                <p class="skin-type-desc">Thiếu ẩm, hơi căng rát hoặc dễ bong tróc.</p>
                            </div>

                            <div class="skin-type-card ${profile.skinType == 'da_thuong' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_thuong', this)">
                                <span class="skin-type-check"><i class="fa fa-check"></i></span>
                                <div class="skin-type-name">Da thường</div>
                                <p class="skin-type-desc">Cân bằng dầu - ẩm tốt, bề mặt mịn và ít khuyết điểm.</p>
                            </div>

                            <div class="skin-type-card ${profile.skinType == 'da_hon_hop' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_hon_hop', this)">
                                <span class="skin-type-check"><i class="fa fa-check"></i></span>
                                <div class="skin-type-name">Da hỗn hợp</div>
                                <p class="skin-type-desc">Đổ dầu vùng chữ T (trán, mũi, cằm), hai má khô/thường.</p>
                            </div>

                            <div class="skin-type-card ${profile.skinType == 'da_nhay_cam' ? 'selected' : ''}"
                                 onclick="selectSkinType('da_nhay_cam', this)">
                                <span class="skin-type-check"><i class="fa fa-check"></i></span>
                                <div class="skin-type-name">Da nhạy cảm</div>
                                <p class="skin-type-desc">Mỏng, dễ ửng đỏ hoặc châm chích khi dùng sản phẩm mới.</p>
                            </div>
                        </div>

                        <button type="button" class="skin-guide-link" onclick="toggleSkinGuide()">
                            <i class="fa fa-question-circle"></i> Chưa rõ loại da? Xem cách nhận biết nhanh
                        </button>
                        <div id="skinGuidePanel" class="skin-guide-panel">
                            Sau khi rửa mặt 30 phút (không thoa sản phẩm dưỡng):
                            <ul>
                                <li><strong>Da dầu:</strong> Toàn bộ khuôn mặt bóng nhờn.</li>
                                <li><strong>Da khô:</strong> Cảm giác căng, rát nhẹ hoặc bong vảy.</li>
                                <li><strong>Da hỗn hợp:</strong> Chỉ bóng vùng trán - mũi - cằm, hai má bình thường hoặc khô.</li>
                                <li><strong>Da thường:</strong> Mềm mại, dễ chịu, không bóng dầu hay căng khô.</li>
                                <li><strong>Da nhạy cảm:</strong> Dễ đỏ rát, ngứa hoặc kích ứng.</li>
                            </ul>
                        </div>
                    </div>

                    <!-- 2. Vấn đề da -->
                    <div class="skin-section">
                        <div class="skin-section-head">
                            <h3 class="skin-section-title"><span class="skin-step-num">2</span> Vấn đề da cần cải thiện</h3>
                            <span class="skin-section-hint">Có thể chọn nhiều mục</span>
                        </div>

                        <div class="skin-pill-group">
                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'mun') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="mun" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'mun') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Mụn (mụn viêm, mụn ẩn)</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'tham') || fn:contains(profile.skinConcerns, 'nam') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="tham_nam" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'tham') || fn:contains(profile.skinConcerns, 'nam') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Thâm mụn, sạm nám</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'lo_chan_long') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="lo_chan_long" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'lo_chan_long') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Lỗ chân lông to</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'lao_hoa') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="lao_hoa" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'lao_hoa') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Lão hóa, nếp nhăn</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'kho') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="kho_bong_troc" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'kho') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Thiếu ẩm, bong tróc</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'nhay_cam') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="nhay_cam" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'nhay_cam') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Dễ kích ứng, mẩn đỏ</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'khong_deu_mau') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="khong_deu_mau" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'khong_deu_mau') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Da xỉn, không đều màu</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>

                            <label class="skin-pill ${fn:contains(profile.skinConcerns, 'nhon') ? 'selected' : ''}">
                                <input type="checkbox" name="skinConcerns" value="nhon" style="display:none;"
                                       ${fn:contains(profile.skinConcerns, 'nhon') ? 'checked' : ''} onchange="togglePill(this)">
                                <span>Đổ dầu nhiều</span>
                                <i class="fa fa-check pill-check"></i>
                            </label>
                        </div>
                    </div>

                    <!-- 3. Độ tuổi & Ngân sách -->
                    <div class="skin-section">
                        <div class="skin-section-head">
                            <h3 class="skin-section-title"><span class="skin-step-num">3</span> Độ tuổi & Ngân sách</h3>
                        </div>

                        <div style="margin-bottom: 18px;">
                            <span class="skin-sub-label">Nhóm tuổi</span>
                            <input type="hidden" name="ageRange" id="inputAgeRange" value="${not empty profile.ageRange ? profile.ageRange : '18_25'}">
                            <div class="skin-pill-group">
                                <span class="skin-pill ${profile.ageRange == 'under_18' ? 'selected' : ''}" onclick="selectSinglePill('inputAgeRange', 'under_18', this)">Dưới 18</span>
                                <span class="skin-pill ${profile.ageRange == '18_25' || empty profile.ageRange ? 'selected' : ''}" onclick="selectSinglePill('inputAgeRange', '18_25', this)">18 - 25</span>
                                <span class="skin-pill ${profile.ageRange == '26_35' ? 'selected' : ''}" onclick="selectSinglePill('inputAgeRange', '26_35', this)">26 - 35</span>
                                <span class="skin-pill ${profile.ageRange == '36_45' ? 'selected' : ''}" onclick="selectSinglePill('inputAgeRange', '36_45', this)">36 - 45</span>
                                <span class="skin-pill ${profile.ageRange == 'over_45' ? 'selected' : ''}" onclick="selectSinglePill('inputAgeRange', 'over_45', this)">Trên 45</span>
                            </div>
                        </div>

                        <div>
                            <span class="skin-sub-label">Ngân sách mỗi sản phẩm</span>
                            <input type="hidden" name="budgetRange" id="inputBudgetRange" value="${not empty profile.budgetRange ? profile.budgetRange : 'medium'}">
                            <div class="skin-pill-group">
                                <span class="skin-pill ${profile.budgetRange == 'low' ? 'selected' : ''}" onclick="selectSinglePill('inputBudgetRange', 'low', this)">Dưới 300k</span>
                                <span class="skin-pill ${profile.budgetRange == 'medium' || empty profile.budgetRange ? 'selected' : ''}" onclick="selectSinglePill('inputBudgetRange', 'medium', this)">300k - 800k</span>
                                <span class="skin-pill ${profile.budgetRange == 'high' ? 'selected' : ''}" onclick="selectSinglePill('inputBudgetRange', 'high', this)">800k - 2 triệu</span>
                                <span class="skin-pill ${profile.budgetRange == 'premium' ? 'selected' : ''}" onclick="selectSinglePill('inputBudgetRange', 'premium', this)">Trên 2 triệu</span>
                            </div>
                        </div>
                    </div>

                    <!-- 4. Dị ứng & Sở thích -->
                    <div class="skin-section">
                        <div class="skin-section-head">
                            <h3 class="skin-section-title"><span class="skin-step-num">4</span> Dị ứng & Tiêu chí ưu tiên</h3>
                            <span class="skin-section-hint">Tùy chọn</span>
                        </div>

                        <div style="margin-bottom: 18px;">
                            <span class="skin-sub-label">Thành phần muốn tránh</span>
                            <div class="skin-pill-group" data-target-input="allergiesInput">
                                <span class="skin-pill" data-tag="Cồn khô (Alcohol)" onclick="toggleTagInput('allergiesInput', this)">Cồn khô</span>
                                <span class="skin-pill" data-tag="Paraben" onclick="toggleTagInput('allergiesInput', this)">Paraben</span>
                                <span class="skin-pill" data-tag="Hương liệu nhân tạo (Fragrance)" onclick="toggleTagInput('allergiesInput', this)">Hương liệu</span>
                                <span class="skin-pill" data-tag="Dầu khoáng (Mineral oil)" onclick="toggleTagInput('allergiesInput', this)">Dầu khoáng</span>
                                <span class="skin-pill" data-tag="Sulfate (SLS/SLES)" onclick="toggleTagInput('allergiesInput', this)">Sulfate</span>
                                <span class="skin-pill" data-tag="Silicone" onclick="toggleTagInput('allergiesInput', this)">Silicone</span>
                            </div>
                            <input type="text" name="allergies" id="allergiesInput" value="${profile.allergies}" class="skin-input"
                                   placeholder="Chọn nhanh ở trên hoặc nhập thêm thành phần dị ứng...">
                        </div>

                        <div>
                            <span class="skin-sub-label">Tiêu chí ưu tiên</span>
                            <div class="skin-pill-group" data-target-input="preferencesInput">
                                <span class="skin-pill" data-tag="Thuần chay (Vegan)" onclick="toggleTagInput('preferencesInput', this)">Thuần chay</span>
                                <span class="skin-pill" data-tag="Không thử nghiệm động vật (Cruelty-free)" onclick="toggleTagInput('preferencesInput', this)">Cruelty-Free</span>
                                <span class="skin-pill" data-tag="Chiết xuất thiên nhiên" onclick="toggleTagInput('preferencesInput', this)">Thiên nhiên</span>
                                <span class="skin-pill" data-tag="Dược mỹ phẩm lành tính" onclick="toggleTagInput('preferencesInput', this)">Dược mỹ phẩm</span>
                                <span class="skin-pill" data-tag="Không mùi nhân tạo" onclick="toggleTagInput('preferencesInput', this)">Không mùi</span>
                                <span class="skin-pill" data-tag="Cấp ẩm sâu" onclick="toggleTagInput('preferencesInput', this)">Cấp ẩm sâu</span>
                            </div>
                            <input type="text" name="preferences" id="preferencesInput" value="${profile.preferences}" class="skin-input"
                                   placeholder="Chọn nhanh ở trên hoặc nhập sở thích khác...">
                        </div>
                    </div>

                    <!-- Footer Submit -->
                    <div class="skin-footer-bar">
                        <span class="skin-footer-note">Thông tin có thể cập nhật lại bất cứ lúc nào.</span>
                        <button type="submit" class="skin-btn-save">
                            <i class="fa fa-check"></i> Lưu hồ sơ da
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <%@include file="/common/web/footer.jsp"%>

    <script>
    function selectSkinType(val, elem) {
        document.getElementById('inputSkinType').value = val;
        var cards = document.querySelectorAll('.skin-type-card');
        cards.forEach(function(c) { c.classList.remove('selected'); });
        elem.classList.add('selected');
    }

    function toggleSkinGuide() {
        var panel = document.getElementById('skinGuidePanel');
        if (!panel) return;
        panel.style.display = (panel.style.display === 'block') ? 'none' : 'block';
    }

    function togglePill(checkbox) {
        var label = checkbox.closest('.skin-pill');
        if (!label) return;
        if (checkbox.checked) label.classList.add('selected');
        else label.classList.remove('selected');
    }

    function selectSinglePill(inputId, val, elem) {
        document.getElementById(inputId).value = val;
        var group = elem.parentElement;
        if (group) {
            group.querySelectorAll('.skin-pill').forEach(function(p) { p.classList.remove('selected'); });
        }
        elem.classList.add('selected');
    }

    function toggleTagInput(inputId, elem) {
        var input = document.getElementById(inputId);
        if (!input) return;
        var tagText = elem.getAttribute('data-tag') || elem.textContent.trim();
        var tags = input.value.trim() ? input.value.split(',').map(function(s) { return s.trim(); }).filter(Boolean) : [];
        var idx = tags.findIndex(function(t) { return t.toLowerCase() === tagText.toLowerCase(); });
        if (idx >= 0) {
            tags.splice(idx, 1);
            elem.classList.remove('selected');
        } else {
            tags.push(tagText);
            elem.classList.add('selected');
        }
        input.value = tags.join(', ');
    }

    function syncInitialTagPills() {
        ['allergiesInput', 'preferencesInput'].forEach(function(id) {
            var input = document.getElementById(id);
            if (!input || !input.value) return;
            var valLower = input.value.toLowerCase();
            var group = document.querySelector('.skin-pill-group[data-target-input="' + id + '"]');
            if (!group) return;
            group.querySelectorAll('.skin-pill').forEach(function(pill) {
                var fullTag = (pill.getAttribute('data-tag') || '').toLowerCase();
                var shortTag = pill.textContent.trim().toLowerCase();
                if ((fullTag && valLower.indexOf(fullTag) >= 0) || (shortTag && valLower.indexOf(shortTag) >= 0)) {
                    pill.classList.add('selected');
                }
            });
        });
    }

    document.addEventListener('DOMContentLoaded', syncInitialTagPills);
    </script>
</body>
</html>
