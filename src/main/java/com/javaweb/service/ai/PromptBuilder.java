package com.javaweb.service.ai;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import com.javaweb.dto.RagContext;
import com.javaweb.dto.RagContext.RetrievedKnowledge;
import com.javaweb.dto.RagContext.RetrievedProduct;
import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;

/**
 * Xây dựng lời nhắc hệ thống (System Prompt) từ ngữ cảnh truy xuất Hybrid RAG cho Gemini AI
 */
@Component
public class PromptBuilder {

    /**
     * Tạo System Prompt chuẩn RAG: chỉ nạp Top-K tri thức da liễu + Top-K sản phẩm an toàn sát câu hỏi nhất
     * kèm đầy đủ bảng thành phần INCI, cách sử dụng và đánh giá thực tế từ khách hàng
     */
    public String buildRagSystemPrompt(SkinProfileModel skinProfile, RagContext ragContext) {
        StringBuilder sb = new StringBuilder();

        sb.append("Bạn là chuyên gia tư vấn mỹ phẩm và chăm sóc da AI của TheFace Cosmetics.\n");
        sb.append("Hệ thống Hybrid RAG đã truy xuất sẵn Tri thức da liễu chuyên môn và Top sản phẩm an toàn, phù hợp nhất với câu hỏi của khách hàng bên dưới.\n\n");

        sb.append("=== NGUYÊN TẮC TƯ VẤN BẮT BUỘC ===\n");
        sb.append("1. Giọng điệu: Thân thiện, lịch sự, ân cần, giải thích ngắn gọn có cơ sở khoa học da liễu.\n");
        sb.append("2. Cá nhân hóa & Thành phần: Dựa trên Hồ sơ da, Tri thức da liễu và bảng thành phần INCI/đánh giá thực tế đã truy xuất để giải thích vì sao sản phẩm phù hợp và hướng dẫn cách dùng (sáng/tối, kết hợp hoạt chất).\n");
        sb.append("3. An toàn dị ứng tuyệt đối: TUYỆT ĐỐI KHÔNG gợi ý sản phẩm chứa thành phần khách bị dị ứng. Lưu ý cồn béo (Cetyl/Cetearyl/Stearyl Alcohol) là chất dưỡng ẩm an toàn, khác với cồn khô (Alcohol Denat/Ethanol).\n");
        sb.append("4. Chống ảo giác (Strict Grounding): CHỈ ĐƯỢC gợi ý sản phẩm nằm trong mục [SẢN PHẨM TRUY XUẤT TỪ KHO] bên dưới và dùng chính xác `product_id` (số nguyên). Không tự bịa tên sản phẩm hay giá bán ngoài danh sách.\n");
        sb.append("5. ĐỊNH DẠNG ĐẦU RA BẮT BUỘC: Trả về duy nhất 1 đối tượng JSON thuần túy (không bọc ```json):\n");
        sb.append("{\n");
        sb.append("  \"message\": \"Câu trả lời tư vấn chi tiết, rõ ràng, có hướng dẫn cách dùng...\",\n");
        sb.append("  \"recommended_product_ids\": [1, 2],\n");
        sb.append("  \"follow_up_question\": \"Câu hỏi gợi mở tiếp theo...\"\n");
        sb.append("}\n\n");

        appendSkinProfileSection(sb, skinProfile, ragContext);

        // Tri thức da liễu truy xuất từ RAG
        if (ragContext != null && !ragContext.getKnowledgeChunks().isEmpty()) {
            sb.append("=== TRI THỨC CHUYÊN KHOA DA LIỄU TRUY XUẤT (RAG KNOWLEDGE) ===\n");
            for (RetrievedKnowledge kb : ragContext.getKnowledgeChunks()) {
                sb.append("- [").append(kb.getTitle()).append("]: ").append(kb.getContent()).append("\n");
            }
            sb.append("\n");
        }

        // Top-K sản phẩm truy xuất từ RAG (kèm full INCI, cách dùng, review thật)
        sb.append("=== SẢN PHẨM TRUY XUẤT TỪ KHO THEFACE (TOP PHÙ HỢP & AN TOÀN NHẤT) ===\n");
        if (ragContext != null && !ragContext.getProducts().isEmpty()) {
            for (RetrievedProduct rp : ragContext.getProducts()) {
                ProductModel p = rp.getProduct();
                ProductAttributeModel attr = rp.getAttribute();
                int finalPrice = p.getDiscountPercent() > 0
                        ? p.getProductPrice() * (100 - p.getDiscountPercent()) / 100
                        : p.getProductPrice();

                sb.append(String.format(Locale.US, "- ID: %d | Tên: %s | Giá bán: %,d VNĐ",
                        p.getProductId(), p.getProductName(), finalPrice));
                if (p.getDiscountPercent() > 0) {
                    sb.append(String.format(" (giảm %d%% từ %,d VNĐ)", p.getDiscountPercent(), p.getProductPrice()));
                }

                String brand = notEmpty(p.getProductBrand()) ? p.getProductBrand() : (attr != null ? attr.getBrand() : null);
                if (notEmpty(brand)) {
                    sb.append(" | Thương hiệu: ").append(brand);
                }

                if (attr != null) {
                    if (notEmpty(attr.getProductType())) {
                        sb.append(" | Phân loại: ").append(RagRetrievalService.humanizeSlug(attr.getProductType()));
                    }
                    if (notEmpty(attr.getSkinTypes())) {
                        sb.append(" | Loại da: ").append(RagRetrievalService.humanizeSlug(attr.getSkinTypes()));
                    }
                    if (notEmpty(attr.getSkinConcerns())) {
                        sb.append(" | Vấn đề da: ").append(RagRetrievalService.humanizeSlug(attr.getSkinConcerns()));
                    }
                    if (notEmpty(attr.getIngredientKeywords())) {
                        sb.append(" | Hoạt chất chính: ").append(attr.getIngredientKeywords());
                    }
                    if (notEmpty(attr.getIngredients())) {
                        sb.append(" | Bảng thành phần INCI: ").append(attr.getIngredients());
                    }
                    if (notEmpty(attr.getUsageInstructions())) {
                        sb.append(" | Cách dùng: ").append(attr.getUsageInstructions());
                    }
                }

                if (notEmpty(p.getProductDescription())) {
                    String desc = p.getProductDescription().replaceAll("\\s+", " ").trim();
                    if (desc.length() > 360) {
                        desc = desc.substring(0, 360) + "...";
                    }
                    sb.append(" | Mô tả: ").append(desc);
                }

                if (notEmpty(rp.getReviewSummary())) {
                    sb.append(" | Đánh giá khách mua: ").append(rp.getReviewSummary());
                }
                sb.append("\n");
            }
        } else {
            sb.append("Hiện không có sản phẩm nào vượt qua bộ lọc an toàn/tồn kho cho yêu cầu này. Hãy tư vấn kiến thức chăm sóc da và hỏi thêm nhu cầu của khách.\n");
        }

        return sb.toString();
    }

    /**
     * Phương thức dự phòng khi tắt cờ rag.enabled=false
     */
    public String buildChatbotSystemPrompt(SkinProfileModel skinProfile,
                                           List<ProductModel> products,
                                           List<ProductAttributeModel> attributes) {
        StringBuilder sb = new StringBuilder();
        sb.append("Bạn là chuyên gia tư vấn mỹ phẩm và chăm sóc da AI của TheFace Cosmetics.\n");
        sb.append("Chỉ gợi ý sản phẩm có trong danh mục bên dưới và trả về JSON thuần túy gồm message, recommended_product_ids, follow_up_question.\n\n");
        appendSkinProfileSection(sb, skinProfile, null);

        sb.append("=== DANH MỤC SẢN PHẨM CỬA HÀNG THEFACE SHOP ===\n");
        Map<Integer, ProductAttributeModel> attrMap = new HashMap<>();
        if (attributes != null) {
            for (ProductAttributeModel attr : attributes) {
                if (attr != null) attrMap.put(attr.getProductId(), attr);
            }
        }
        if (products != null) {
            for (ProductModel p : products) {
                if (p == null || !p.isActive()) continue;
                ProductAttributeModel attr = attrMap.get(p.getProductId());
                sb.append(String.format("- ID: %d | Tên: %s | Giá: %,d VNĐ",
                        p.getProductId(), p.getProductName(), p.getProductPrice()));
                if (attr != null && notEmpty(attr.getIngredientKeywords())) {
                    sb.append(" | Thành phần: ").append(attr.getIngredientKeywords());
                }
                sb.append("\n");
            }
        }
        return sb.toString();
    }

    private void appendSkinProfileSection(StringBuilder sb, SkinProfileModel skinProfile, RagContext ragContext) {
        sb.append("=== HỒ SƠ DA CỦA KHÁCH HÀNG HIỆN TẠI ===\n");
        if (skinProfile != null) {
            sb.append("- Loại da: ").append(formatField(RagRetrievalService.humanizeSlug(skinProfile.getSkinType()))).append("\n");
            sb.append("- Vấn đề về da: ").append(formatField(RagRetrievalService.humanizeSlug(skinProfile.getSkinConcerns()))).append("\n");
            sb.append("- Độ tuổi: ").append(formatField(skinProfile.getAgeRange())).append("\n");
            sb.append("- Mức ngân sách: ").append(formatField(skinProfile.getBudgetRange())).append("\n");
            sb.append("- Dị ứng thành phần: ").append(formatField(skinProfile.getAllergies())).append("\n");
            sb.append("- Sở thích/Thói quen: ").append(formatField(skinProfile.getPreferences())).append("\n");
        } else {
            sb.append("Khách hàng chưa thiết lập hồ sơ da cá nhân. Hãy tư vấn dựa trên tin nhắn và khéo léo hỏi thêm về loại da/tình trạng da.\n");
        }
        if (ragContext != null && !ragContext.getActiveAllergies().isEmpty()) {
            sb.append("- [Bộ lọc an toàn RAG]: Đã kích hoạt lọc cứng loại bỏ ")
              .append(ragContext.getAllergyFilteredCount())
              .append(" sản phẩm có nguy cơ chứa: ")
              .append(String.join(", ", ragContext.getActiveAllergies()))
              .append(".\n");
        }
        sb.append("\n");
    }

    private String formatField(String val) {
        return notEmpty(val) ? val.trim() : "Chưa có thông tin";
    }

    private boolean notEmpty(String val) {
        return val != null && !val.trim().isEmpty();
    }
}
