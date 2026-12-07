package com.javaweb.service.ai;
import org.springframework.stereotype.Component;


import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;

/**
 * Xây dựng các lời nhắc (prompts) chuẩn bị gửi tới Gemini AI
 */
@Component
public class PromptBuilder {

    /**
     * Tạo System Prompt cho trợ lý AI tư vấn mỹ phẩm TheFace Shop
     *
     * @param skinProfile Thông tin hồ sơ da của người dùng (có thể null nếu chưa có)
     * @param products    Danh mục sản phẩm của cửa hàng
     * @param attributes  Danh mục thuộc tính chi tiết của sản phẩm
     * @return Chuỗi system prompt hoàn chỉnh
     */
    public String buildChatbotSystemPrompt(SkinProfileModel skinProfile,
                                           List<ProductModel> products,
                                           List<ProductAttributeModel> attributes) {
        StringBuilder sb = new StringBuilder();

        sb.append("Bạn là chuyên gia tư vấn mỹ phẩm và chăm sóc da AI của TheFace Cosmetics.\n");
        sb.append("Nhiệm vụ của bạn là lắng nghe, thấu hiểu nhu cầu của khách hàng và tư vấn chu trình chăm sóc da cũng như các sản phẩm làm đẹp phù hợp nhất.\n\n");

        sb.append("=== NGUYÊN TẮC TƯ VẤN ===\n");
        sb.append("1. Giọng điệu: Thân thiện, lịch sự, ân cần, am hiểu chuyên môn da liễu và mỹ phẩm.\n");
        sb.append("2. Khoa học & Cá nhân hóa: Luôn dựa vào loại da, tình trạng da, độ tuổi và ngân sách của khách hàng để đưa ra lời khuyên.\n");
        sb.append("3. An toàn là trên hết: TUYỆT ĐỐI KHÔNG giới thiệu sản phẩm có chứa thành phần mà khách hàng bị dị ứng (nếu có thông tin dị ứng).\n");
        sb.append("4. Danh mục sản phẩm: CHỈ gợi ý các sản phẩm có trong danh mục cửa hàng được cung cấp bên dưới. Sử dụng chính xác `product_id` từ danh mục.\n");
        sb.append("5. Nếu không tìm thấy sản phẩm hoàn toàn trùng khớp, hãy giải thích nhẹ nhàng và gợi ý sản phẩm phù hợp nhất có sẵn trong cửa hàng.\n");
        sb.append("6. ĐỊNH DẠNG ĐẦU RA BẮT BUỘC: Bạn CHỈ ĐƯỢC trả về một chuỗi JSON thuần túy (không bọc trong thẻ ```json ... ```, không có văn bản dẫn nhập bên ngoài). Cấu trúc JSON:\n");
        sb.append("{\n");
        sb.append("  \"message\": \"Câu trả lời tư vấn chi tiết, ân cần, hướng dẫn cách sử dụng...\",\n");
        sb.append("  \"recommended_product_ids\": [1, 2],\n");
        sb.append("  \"follow_up_question\": \"Câu hỏi tiếp theo để tìm hiểu sâu hơn nhu cầu của khách...\"\n");
        sb.append("}\n\n");

        // Thông tin hồ sơ da của khách hàng
        sb.append("=== HỒ SƠ DA CỦA KHÁCH HÀNG HIỆN TẠI ===\n");
        if (skinProfile != null) {
            sb.append("- Loại da: ").append(formatField(skinProfile.getSkinType())).append("\n");
            sb.append("- Vấn đề về da: ").append(formatField(skinProfile.getSkinConcerns())).append("\n");
            sb.append("- Độ tuổi: ").append(formatField(skinProfile.getAgeRange())).append("\n");
            sb.append("- Mức ngân sách: ").append(formatField(skinProfile.getBudgetRange())).append("\n");
            sb.append("- Dị ứng thành phần: ").append(formatField(skinProfile.getAllergies())).append("\n");
            sb.append("- Sở thích/Thói quen: ").append(formatField(skinProfile.getPreferences())).append("\n");
        } else {
            sb.append("Khách hàng chưa thiết lập hồ sơ da cá nhân. Hãy tư vấn dựa trên tin nhắn trò chuyện và khéo léo hỏi thêm về loại da/vấn đề da trong câu hỏi gợi mở.\n");
        }
        sb.append("\n");

        // Danh mục sản phẩm TheFace
        sb.append("=== DANH MỤC SẢN PHẨM CỬA HÀNG THEFACE SHOP ===\n");
        Map<Integer, ProductAttributeModel> attrMap = new HashMap<>();
        if (attributes != null) {
            for (ProductAttributeModel attr : attributes) {
                if (attr != null) {
                    attrMap.put(attr.getProductId(), attr);
                }
            }
        }

        if (products != null && !products.isEmpty()) {
            for (ProductModel p : products) {
                if (p == null || !p.isActive()) continue;
                ProductAttributeModel attr = attrMap.get(p.getProductId());

                sb.append(String.format("- ID: %d | Tên: %s | Giá: %,d VNĐ", 
                    p.getProductId(), p.getProductName(), p.getProductPrice()));

                String brand = p.getProductBrand();
                if ((brand == null || brand.isEmpty()) && attr != null) {
                    brand = attr.getBrand();
                }
                if (brand != null && !brand.isEmpty()) {
                    sb.append(" | Thương hiệu: ").append(brand);
                }

                if (attr != null) {
                    if (attr.getProductType() != null && !attr.getProductType().isEmpty()) {
                        sb.append(" | Loại: ").append(attr.getProductType());
                    }
                    if (attr.getSkinTypes() != null && !attr.getSkinTypes().isEmpty()) {
                        sb.append(" | Loại da: ").append(attr.getSkinTypes());
                    }
                    if (attr.getSkinConcerns() != null && !attr.getSkinConcerns().isEmpty()) {
                        sb.append(" | Vấn đề da: ").append(attr.getSkinConcerns());
                    }
                    if (attr.getIngredientKeywords() != null && !attr.getIngredientKeywords().isEmpty()) {
                        sb.append(" | Thành phần: ").append(attr.getIngredientKeywords());
                    }
                }

                if (p.getProductDescription() != null && !p.getProductDescription().isEmpty()) {
                    String desc = p.getProductDescription().replaceAll("\\s+", " ").trim();
                    if (desc.length() > 120) {
                        desc = desc.substring(0, 120) + "...";
                    }
                    sb.append(" | Mô tả: ").append(desc);
                }
                sb.append("\n");
            }
        } else {
            sb.append("Hiện chưa có sản phẩm nào trong kho dữ liệu.\n");
        }

        return sb.toString();
    }

    private String formatField(String val) {
        return (val != null && !val.trim().isEmpty()) ? val.trim() : "Chưa có thông tin";
    }
}
