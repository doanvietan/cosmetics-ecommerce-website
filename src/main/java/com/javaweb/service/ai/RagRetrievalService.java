package com.javaweb.service.ai;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.javaweb.dao.IProductAttributeDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.impl.RagEmbeddingDAO;
import com.javaweb.dao.impl.RagEmbeddingDAO.StoredEmbedding;
import com.javaweb.dto.RagContext;
import com.javaweb.dto.RagContext.RetrievedKnowledge;
import com.javaweb.dto.RagContext.RetrievedProduct;
import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;
import com.javaweb.model.SkinProfileModel;
import com.javaweb.util.ConfigUtil;

/**
 * Động cơ Hybrid RAG cho Trợ lý Da liễu AI:
 * 1. Đồng bộ & lưu cache Vector Embeddings (768 chiều) của Sản phẩm + Tri thức da liễu vào MySQL & RAM
 * 2. Lọc cứng an toàn dị ứng INCI (Hard Pre-Filter) + tồn kho trước khi xếp hạng
 * 3. Kết hợp Dense Cosine Similarity (gemini-embedding-001) + Lexical không dấu + Hồ sơ da cá nhân
 */
@Service
public class RagRetrievalService {

    private static final Pattern DIACRITICS = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");
    private static final String[] SAFE_FATTY_ALCOHOLS = {
        "cetyl alcohol", "cetearyl alcohol", "stearyl alcohol",
        "behenyl alcohol", "arachidyl alcohol", "myristyl alcohol", "lauryl alcohol"
    };

    @Autowired
    private GeminiApiService geminiApiService;

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private IProductAttributeDAO productAttributeDAO;

    @Autowired
    private RagEmbeddingDAO ragEmbeddingDAO;

    private static class ProductEntry {
        final String docKey;
        final ProductModel product;
        final ProductAttributeModel attribute;
        final String reviewSummary;
        final String documentText;
        final Set<String> asciiTokens;
        final float[] vector;

        ProductEntry(String docKey, ProductModel product, ProductAttributeModel attribute,
                     String reviewSummary, String documentText, Set<String> asciiTokens, float[] vector) {
            this.docKey = docKey;
            this.product = product;
            this.attribute = attribute;
            this.reviewSummary = reviewSummary;
            this.documentText = documentText;
            this.asciiTokens = asciiTokens;
            this.vector = vector;
        }
    }

    private static class KnowledgeEntry {
        final String id;
        final String title;
        final String content;
        final Set<String> asciiTokens;
        final float[] vector;

        KnowledgeEntry(String id, String title, String content, String fullText, Set<String> asciiTokens, float[] vector) {
            this.id = id;
            this.title = title;
            this.content = content;
            this.asciiTokens = asciiTokens;
            this.vector = vector;
        }
    }

    private static class IndexSnapshot {
        final List<ProductEntry> products;
        final List<KnowledgeEntry> knowledge;

        IndexSnapshot(List<ProductEntry> products, List<KnowledgeEntry> knowledge) {
            this.products = products;
            this.knowledge = knowledge;
        }
    }

    private volatile IndexSnapshot snapshot;
    private volatile boolean dirty = true;
    private final Object syncLock = new Object();

    /**
     * Đánh dấu làm mới chỉ mục RAG khi Admin thêm/sửa/xóa sản phẩm hoặc khách gửi đánh giá mới
     */
    public void invalidateIndex() {
        this.dirty = true;
    }

    /**
     * Truy xuất Top-K sản phẩm an toàn và Top-K tri thức da liễu liên quan nhất cho câu hỏi hiện tại
     */
    public RagContext retrieve(String userMessage,
                               SkinProfileModel skinProfile,
                               List<Map<String, String>> chatHistory) {
        IndexSnapshot idx = getOrBuildIndex();
        int topKProducts = ConfigUtil.getInt("rag.top_k.products", 8);
        int topKKnowledge = ConfigUtil.getInt("rag.top_k.knowledge", 3);
        double semanticWeight = ConfigUtil.getDouble("rag.semantic.weight", 0.72);

        List<String> activeAllergies = collectActiveAllergies(skinProfile, userMessage);
        String augmentedQuery = buildAugmentedQuery(userMessage, skinProfile, chatHistory);
        Set<String> queryTokens = tokenizeAscii(userMessage + " " + augmentedQuery);

        float[] queryVector = geminiApiService.embedText(augmentedQuery);
        boolean hasQueryVector = queryVector != null && queryVector.length > 0;

        // 1. Lọc cứng dị ứng & xếp hạng sản phẩm
        int allergyFilteredCount = 0;
        List<RetrievedProduct> scoredProducts = new ArrayList<>();

        for (ProductEntry pe : idx.products) {
            ProductModel p = pe.product;
            if (p == null || !p.isActive() || p.getProductQuantity() <= 0) {
                continue;
            }
            if (!isSafeFromAllergies(pe.attribute, activeAllergies)) {
                allergyFilteredCount++;
                continue;
            }

            double lexicalScore = computeLexicalOverlap(queryTokens, pe.asciiTokens);
            double profileBoost = computeSkinProfileBoost(pe.attribute, p, skinProfile);
            double combinedLexical = Math.min(1.0, lexicalScore * 0.75 + profileBoost * 0.25);

            double finalScore;
            if (hasQueryVector && pe.vector != null && pe.vector.length == queryVector.length) {
                double denseScore = Math.max(0.0, cosinePreNormalized(queryVector, pe.vector));
                finalScore = semanticWeight * denseScore + (1.0 - semanticWeight) * combinedLexical;
            } else {
                finalScore = combinedLexical;
            }

            scoredProducts.add(new RetrievedProduct(p, pe.attribute, pe.reviewSummary, finalScore));
        }

        scoredProducts.sort((a, b) -> Double.compare(b.getScore(), a.getScore()));
        if (scoredProducts.size() > topKProducts) {
            scoredProducts = new ArrayList<>(scoredProducts.subList(0, topKProducts));
        }

        // 2. Xếp hạng tri thức chuyên khoa da liễu
        List<RetrievedKnowledge> scoredKnowledge = new ArrayList<>();
        for (KnowledgeEntry ke : idx.knowledge) {
            double lexicalScore = computeLexicalOverlap(queryTokens, ke.asciiTokens);
            double finalScore;
            if (hasQueryVector && ke.vector != null && ke.vector.length == queryVector.length) {
                double denseScore = Math.max(0.0, cosinePreNormalized(queryVector, ke.vector));
                finalScore = semanticWeight * denseScore + (1.0 - semanticWeight) * lexicalScore;
            } else {
                finalScore = lexicalScore;
            }
            scoredKnowledge.add(new RetrievedKnowledge(ke.id, ke.title, ke.content, finalScore));
        }

        scoredKnowledge.sort((a, b) -> Double.compare(b.getScore(), a.getScore()));
        if (scoredKnowledge.size() > topKKnowledge) {
            scoredKnowledge = new ArrayList<>(scoredKnowledge.subList(0, topKKnowledge));
        }

        boolean semanticUsed = hasQueryVector && idx.products.stream().anyMatch(p -> p.vector != null && p.vector.length > 0);
        return new RagContext(scoredProducts, scoredKnowledge, activeAllergies, allergyFilteredCount, semanticUsed);
    }

    /**
     * Hậu kiểm an toàn: kiểm tra một sản phẩm có vi phạm danh sách chất dị ứng của khách hàng hay không
     */
    public boolean isProductSafeForUser(ProductAttributeModel attr, SkinProfileModel skinProfile, String userMessage) {
        List<String> activeAllergies = collectActiveAllergies(skinProfile, userMessage);
        return isSafeFromAllergies(attr, activeAllergies);
    }

    /**
     * Thu thập danh sách chất gây dị ứng từ Hồ sơ da + câu tin nhắn trực tiếp của người dùng
     */
    public List<String> collectActiveAllergies(SkinProfileModel skinProfile, String userMessage) {
        Set<String> allergies = new LinkedHashSet<>();
        if (skinProfile != null && skinProfile.getAllergies() != null && !skinProfile.getAllergies().trim().isEmpty()) {
            for (String part : skinProfile.getAllergies().split("[,;|/\\n]+")) {
                String clean = part.replaceAll("[\"\\[\\]]", "").trim();
                if (!clean.isEmpty() && !isNoneToken(clean)) {
                    allergies.add(clean);
                }
            }
        }
        if (userMessage != null && !userMessage.trim().isEmpty()) {
            String asciiMsg = stripDiacritics(userMessage);
            if (asciiMsg.contains("di ung con") || asciiMsg.contains("khong con") || asciiMsg.contains("tranh con")) {
                allergies.add("Cồn khô");
            }
            if (asciiMsg.contains("di ung huong lieu") || asciiMsg.contains("khong huong lieu") || asciiMsg.contains("khong mui")) {
                allergies.add("Hương liệu");
            }
            if (asciiMsg.contains("di ung paraben") || asciiMsg.contains("khong paraben")) {
                allergies.add("Paraben");
            }
            if (asciiMsg.contains("di ung sulfate") || asciiMsg.contains("khong sulfate")) {
                allergies.add("Sulfate");
            }
            if (asciiMsg.contains("di ung dau khoang") || asciiMsg.contains("khong dau khoang")) {
                allergies.add("Dầu khoáng");
            }
        }
        return new ArrayList<>(allergies);
    }

    /**
     * Kiểm tra bảng thành phần INCI thực tế có an toàn trước danh sách dị ứng hay không
     * (Không bắt nhầm cụm "không cồn/không hương liệu" hoặc cồn béo dưỡng ẩm an toàn Cetyl/Cetearyl/Stearyl Alcohol)
     */
    public static boolean isSafeFromAllergies(ProductAttributeModel attr, List<String> activeAllergies) {
        if (activeAllergies == null || activeAllergies.isEmpty() || attr == null) {
            return true;
        }
        String rawIngredients = attr.getIngredients();
        if (rawIngredients == null || rawIngredients.trim().isEmpty()) {
            return true;
        }

        String ingAscii = stripDiacritics(rawIngredients);
        // Xóa các cụm phủ định an toàn nếu xuất hiện trong mô tả thành phần
        ingAscii = ingAscii.replace("khong con", " ")
                .replace("khong chua con", " ")
                .replace("alcohol free", " ")
                .replace("alcohol-free", " ")
                .replace("khong huong lieu", " ")
                .replace("fragrance free", " ")
                .replace("fragrance-free", " ")
                .replace("paraben free", " ")
                .replace("paraben-free", " ")
                .replace("sulfate free", " ")
                .replace("sulfate-free", " ");

        for (String allergy : activeAllergies) {
            if (allergy == null || allergy.trim().isEmpty()) continue;
            String al = stripDiacritics(allergy);

            if (al.contains("con kho") || al.equals("con") || al.contains("alcohol") || al.contains("ethanol")) {
                String withoutFatty = ingAscii;
                for (String fatty : SAFE_FATTY_ALCOHOLS) {
                    withoutFatty = withoutFatty.replace(fatty, " ");
                }
                if (withoutFatty.contains("alcohol denat")
                        || withoutFatty.contains("sd alcohol")
                        || withoutFatty.contains("isopropyl alcohol")
                        || withoutFatty.contains("ethanol")
                        || Pattern.compile("\\balcohol\\b").matcher(withoutFatty).find()
                        || Pattern.compile("\\bcon kho\\b").matcher(withoutFatty).find()) {
                    return false;
                }
            } else if (al.contains("huong lieu") || al.contains("fragrance") || al.contains("parfum")) {
                if (ingAscii.contains("fragrance") || ingAscii.contains("parfum")
                        || ingAscii.contains("huong lieu") || Pattern.compile("\\baroma\\b").matcher(ingAscii).find()) {
                    return false;
                }
            } else if (al.contains("paraben")) {
                if (ingAscii.contains("paraben")) {
                    return false;
                }
            } else if (al.contains("sulfate") || al.equals("sls") || al.equals("sles")) {
                if (ingAscii.contains("sulfate") || ingAscii.contains("sulphate")) {
                    return false;
                }
            } else if (al.contains("dau khoang") || al.contains("mineral oil") || al.contains("paraffin")) {
                if (ingAscii.contains("mineral oil") || ingAscii.contains("paraffinum liquidum")
                        || ingAscii.contains("petrolatum") || ingAscii.contains("dau khoang")) {
                    return false;
                }
            } else if (al.contains("silicone") || al.contains("dimethicone")) {
                if (ingAscii.contains("dimethicone") || ingAscii.contains("siloxane") || ingAscii.contains("silicone")) {
                    return false;
                }
            } else if (al.length() >= 3 && ingAscii.contains(al)) {
                return false;
            }
        }
        return true;
    }

    private IndexSnapshot getOrBuildIndex() {
        IndexSnapshot current = this.snapshot;
        if (current != null && !this.dirty) {
            return current;
        }
        synchronized (syncLock) {
            if (this.snapshot != null && !this.dirty) {
                return this.snapshot;
            }
            IndexSnapshot rebuilt = buildAndSyncIndex();
            this.snapshot = rebuilt;
            this.dirty = false;
            return rebuilt;
        }
    }

    private IndexSnapshot buildAndSyncIndex() {
        ragEmbeddingDAO.ensureTableExists();
        Map<String, StoredEmbedding> persisted = ragEmbeddingDAO.findAllMap();
        Map<Integer, String> reviewSummaries = ragEmbeddingDAO.loadProductReviewSummaries();

        List<ProductModel> products = productDAO.productFindAll();
        List<ProductAttributeModel> attributes = productAttributeDAO.findAll();
        Map<Integer, ProductAttributeModel> attrMap = new HashMap<>();
        if (attributes != null) {
            for (ProductAttributeModel a : attributes) {
                if (a != null) {
                    attrMap.put(a.getProductId(), a);
                }
            }
        }

        List<PendingDoc> pendingDocs = new ArrayList<>();
        Set<String> activeKeys = new HashSet<>();

        // 1. Chuẩn bị tài liệu sản phẩm đầy đủ (full thành phần INCI, cách dùng, mô tả, review thật)
        if (products != null) {
            for (ProductModel p : products) {
                if (p == null || !p.isActive()) continue;
                String docKey = "product:" + p.getProductId();
                activeKeys.add(docKey);
                ProductAttributeModel attr = attrMap.get(p.getProductId());
                String reviewSum = reviewSummaries.get(p.getProductId());
                String docText = buildProductDocumentText(p, attr, reviewSum);
                String hash = sha256(docText);
                pendingDocs.add(new PendingDoc(docKey, "product", p.getProductId(), p.getProductName(),
                        docText, hash, p, attr, reviewSum));
            }
        }

        // 2. Chuẩn bị tài liệu kho tri thức da liễu từ skincare_knowledge.json
        List<JsonObject> rawKnowledge = loadKnowledgeJson();
        for (JsonObject obj : rawKnowledge) {
            String id = obj.get("id").getAsString();
            String title = obj.get("title").getAsString();
            String tags = obj.has("tags") ? obj.get("tags").getAsString() : "";
            String content = obj.get("content").getAsString();
            String docKey = "kb:" + id;
            activeKeys.add(docKey);
            String docText = "Chủ đề da liễu: " + title + "\nTừ khóa: " + tags + "\nNội dung: " + content;
            String hash = sha256(docText);
            pendingDocs.add(new PendingDoc(docKey, "knowledge", null, title, docText, hash, null, null, content));
        }

        // 3. Xác định các tài liệu mới hoặc vừa thay đổi nội dung cần gọi Gemini batchEmbedContents
        List<PendingDoc> toEmbed = new ArrayList<>();
        List<String> textsToEmbed = new ArrayList<>();
        for (PendingDoc doc : pendingDocs) {
            StoredEmbedding cached = persisted.get(doc.docKey);
            if (cached != null && doc.hash.equals(cached.contentHash) && cached.vector != null && cached.vector.length > 0) {
                doc.vector = cached.vector;
            } else {
                toEmbed.add(doc);
                textsToEmbed.add(doc.docText);
            }
        }

        if (!toEmbed.isEmpty()) {
            List<float[]> newVectors = geminiApiService.embedBatch(textsToEmbed);
            if (newVectors.size() == toEmbed.size()) {
                List<StoredEmbedding> toSave = new ArrayList<>(toEmbed.size());
                for (int i = 0; i < toEmbed.size(); i++) {
                    PendingDoc doc = toEmbed.get(i);
                    float[] vec = newVectors.get(i);
                    if (vec != null && vec.length > 0) {
                        doc.vector = vec;
                        toSave.add(new StoredEmbedding(doc.docKey, doc.docType, doc.refId,
                                doc.title, doc.docText, doc.hash, vec));
                    }
                }
                ragEmbeddingDAO.upsertBatch(toSave);
            }
        }

        ragEmbeddingDAO.deleteKeysNotIn(activeKeys);

        List<ProductEntry> productEntries = new ArrayList<>();
        List<KnowledgeEntry> knowledgeEntries = new ArrayList<>();
        for (PendingDoc doc : pendingDocs) {
            Set<String> tokens = tokenizeAscii(doc.docText);
            if ("product".equals(doc.docType)) {
                productEntries.add(new ProductEntry(doc.docKey, doc.product, doc.attr,
                        doc.extraText, doc.docText, tokens, doc.vector));
            } else {
                String kbId = doc.docKey.startsWith("kb:") ? doc.docKey.substring(3) : doc.docKey;
                knowledgeEntries.add(new KnowledgeEntry(kbId, doc.title, doc.extraText, doc.docText, tokens, doc.vector));
            }
        }

        return new IndexSnapshot(productEntries, knowledgeEntries);
    }

    private static class PendingDoc {
        final String docKey;
        final String docType;
        final Integer refId;
        final String title;
        final String docText;
        final String hash;
        final ProductModel product;
        final ProductAttributeModel attr;
        final String extraText;
        float[] vector = new float[0];

        PendingDoc(String docKey, String docType, Integer refId, String title, String docText,
                   String hash, ProductModel product, ProductAttributeModel attr, String extraText) {
            this.docKey = docKey;
            this.docType = docType;
            this.refId = refId;
            this.title = title;
            this.docText = docText;
            this.hash = hash;
            this.product = product;
            this.attr = attr;
            this.extraText = extraText;
        }
    }

    private String buildProductDocumentText(ProductModel p, ProductAttributeModel attr, String reviewSummary) {
        StringBuilder sb = new StringBuilder();
        sb.append("Sản phẩm: ").append(p.getProductName());
        String brand = p.getProductBrand();
        if ((brand == null || brand.isEmpty()) && attr != null) {
            brand = attr.getBrand();
        }
        if (brand != null && !brand.isEmpty()) {
            sb.append(" | Thương hiệu: ").append(brand);
        }
        int effectivePrice = p.getDiscountPercent() > 0
                ? p.getProductPrice() * (100 - p.getDiscountPercent()) / 100
                : p.getProductPrice();
        sb.append(" | Giá bán: ").append(effectivePrice).append(" VNĐ");

        if (attr != null) {
            if (notEmpty(attr.getProductType())) {
                sb.append(" | Phân loại: ").append(humanizeSlug(attr.getProductType()));
            }
            if (notEmpty(attr.getSkinTypes())) {
                sb.append(" | Loại da phù hợp: ").append(humanizeSlug(attr.getSkinTypes()));
            }
            if (notEmpty(attr.getSkinConcerns())) {
                sb.append(" | Giải quyết vấn đề da: ").append(humanizeSlug(attr.getSkinConcerns()));
            }
            if (notEmpty(attr.getIngredientKeywords())) {
                sb.append(" | Điểm nổi bật & hoạt chất: ").append(attr.getIngredientKeywords());
            }
            if (notEmpty(attr.getIngredients())) {
                sb.append(" | Thành phần INCI: ").append(attr.getIngredients());
            }
            if (notEmpty(attr.getUsageInstructions())) {
                sb.append(" | Cách dùng: ").append(attr.getUsageInstructions());
            }
            if (notEmpty(attr.getTags())) {
                sb.append(" | Tags: ").append(attr.getTags());
            }
        }
        if (notEmpty(p.getProductDescription())) {
            sb.append(" | Mô tả: ").append(p.getProductDescription().replaceAll("\\s+", " ").trim());
        }
        if (notEmpty(reviewSummary)) {
            sb.append(" | Đánh giá thực tế: ").append(reviewSummary);
        }
        return sb.toString();
    }

    private String buildAugmentedQuery(String userMessage,
                                       SkinProfileModel skinProfile,
                                       List<Map<String, String>> chatHistory) {
        StringBuilder sb = new StringBuilder();
        String msg = userMessage != null ? userMessage.trim() : "";
        sb.append("Câu hỏi khách hàng: ").append(msg);

        // Nếu tin nhắn ngắn mang tính hỏi tiếp ("còn loại nào rẻ hơn?", "dùng chung được không?"), nối câu hỏi trước
        if (msg.length() < 42 && chatHistory != null && !chatHistory.isEmpty()) {
            for (int i = chatHistory.size() - 1; i >= 0; i--) {
                Map<String, String> turn = chatHistory.get(i);
                if (turn != null && "user".equalsIgnoreCase(turn.get("role")) && notEmpty(turn.get("content"))) {
                    sb.append(" | Ngữ cảnh câu hỏi trước: ").append(turn.get("content").trim());
                    break;
                }
            }
        }

        if (skinProfile != null) {
            if (notEmpty(skinProfile.getSkinType())) {
                sb.append(" | Loại da khách: ").append(humanizeSlug(skinProfile.getSkinType()));
            }
            if (notEmpty(skinProfile.getSkinConcerns())) {
                sb.append(" | Vấn đề da: ").append(humanizeSlug(skinProfile.getSkinConcerns()));
            }
        }
        return sb.toString();
    }

    private double computeSkinProfileBoost(ProductAttributeModel attr, ProductModel p, SkinProfileModel profile) {
        if (profile == null || attr == null) {
            return 0.0;
        }
        double boost = 0.0;
        if (notEmpty(profile.getSkinType()) && notEmpty(attr.getSkinTypes())) {
            String st = profile.getSkinType().trim().toLowerCase();
            if (attr.getSkinTypes().toLowerCase().contains(st) || attr.getSkinTypes().toLowerCase().contains("all")) {
                boost += 0.5;
            }
        }
        if (notEmpty(profile.getSkinConcerns()) && notEmpty(attr.getSkinConcerns())) {
            String prodConcerns = attr.getSkinConcerns().toLowerCase();
            for (String c : profile.getSkinConcerns().toLowerCase().split("[,;|]+")) {
                String trimmed = c.trim();
                if (!trimmed.isEmpty() && prodConcerns.contains(trimmed)) {
                    boost += 0.35;
                    break;
                }
            }
        }
        if (notEmpty(profile.getBudgetRange()) && p != null) {
            String b = profile.getBudgetRange().trim().toLowerCase();
            int price = p.getProductPrice();
            if (("low".equals(b) && price <= 220000)
                    || ("medium".equals(b) && price >= 120000 && price <= 480000)
                    || ("high".equals(b) && price >= 250000)) {
                boost += 0.15;
            }
        }
        return Math.min(1.0, boost);
    }

    private double computeLexicalOverlap(Set<String> queryTokens, Set<String> docTokens) {
        if (queryTokens == null || queryTokens.isEmpty() || docTokens == null || docTokens.isEmpty()) {
            return 0.0;
        }
        int hits = 0;
        for (String qt : queryTokens) {
            if (docTokens.contains(qt)) {
                hits++;
            }
        }
        return Math.min(1.0, (double) hits / Math.max(3, Math.min(queryTokens.size(), 10)));
    }

    private double cosinePreNormalized(float[] v1, float[] v2) {
        double dot = 0.0;
        int len = Math.min(v1.length, v2.length);
        for (int i = 0; i < len; i++) {
            dot += (double) v1[i] * v2[i];
        }
        return dot;
    }

    private List<JsonObject> loadKnowledgeJson() {
        List<JsonObject> list = new ArrayList<>();
        try (InputStream is = RagRetrievalService.class.getClassLoader()
                .getResourceAsStream("rag/skincare_knowledge.json")) {
            if (is == null) return list;
            JsonArray arr = JsonParser.parseReader(new InputStreamReader(is, StandardCharsets.UTF_8)).getAsJsonArray();
            for (JsonElement el : arr) {
                if (el != null && el.isJsonObject()) {
                    list.add(el.getAsJsonObject());
                }
            }
        } catch (Exception e) {
            System.err.println("[RagRetrievalService] Không đọc được skincare_knowledge.json: " + e.getMessage());
        }
        return list;
    }

    public static String humanizeSlug(String raw) {
        if (raw == null) return "";
        return raw.replace("da_dau", "da dầu")
                .replace("da_kho", "da khô")
                .replace("da_thuong", "da thường")
                .replace("da_hon_hop", "da hỗn hợp")
                .replace("da_nhay_cam", "da nhạy cảm")
                .replace("kho_bong_troc", "khô bong tróc")
                .replace("lo_chan_long", "lỗ chân lông to")
                .replace("tham_nam", "thâm nám")
                .replace("khong_deu_mau", "không đều màu")
                .replace("lao_hoa", "lão hóa")
                .replace("nhay_cam", "nhạy cảm")
                .replace("mun", "mụn")
                .replace("nhon", "bóng nhờn")
                .replace("cleanser", "sữa rửa mặt / làm sạch")
                .replace("sunscreen", "kem chống nắng")
                .replace("moisturizer", "kem dưỡng ẩm")
                .replace("toner", "nước hoa hồng / toner")
                .replace("serum", "tinh chất / serum")
                .replace("lipstick", "son môi")
                .replace("makeup_remover", "tẩy trang");
    }

    private static String stripDiacritics(String input) {
        if (input == null) return "";
        String norm = Normalizer.normalize(input, Normalizer.Form.NFD);
        return DIACRITICS.matcher(norm).replaceAll("")
                .replace('đ', 'd').replace('Đ', 'D')
                .toLowerCase();
    }

    private static Set<String> tokenizeAscii(String text) {
        Set<String> tokens = new HashSet<>();
        if (text == null || text.isEmpty()) return tokens;
        String clean = stripDiacritics(text).replaceAll("[^a-z0-9]+", " ").trim();
        if (clean.isEmpty()) return tokens;
        for (String tok : clean.split("\\s+")) {
            if (tok.length() >= 2) {
                tokens.add(tok);
            }
        }
        return tokens;
    }

    private static boolean isNoneToken(String val) {
        String a = stripDiacritics(val).trim();
        return a.isEmpty() || a.equals("khong") || a.equals("khong co") || a.equals("none") || a.equals("null");
    }

    private static boolean notEmpty(String s) {
        return s != null && !s.trim().isEmpty();
    }

    private static String sha256(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder hex = new StringBuilder(64);
            for (byte b : digest) {
                hex.append(String.format("%02x", b));
            }
            return hex.toString();
        } catch (Exception e) {
            return Integer.toHexString(input.hashCode());
        }
    }
}
