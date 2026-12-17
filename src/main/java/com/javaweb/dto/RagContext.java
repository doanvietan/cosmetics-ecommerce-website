package com.javaweb.dto;

import java.util.Collections;
import java.util.List;

import com.javaweb.model.ProductAttributeModel;
import com.javaweb.model.ProductModel;

/**
 * Ngữ cảnh truy xuất từ Hybrid RAG (Top-K sản phẩm an toàn + Top-K tri thức da liễu)
 */
public class RagContext {

    public static class RetrievedProduct {
        private final ProductModel product;
        private final ProductAttributeModel attribute;
        private final String reviewSummary;
        private final double score;

        public RetrievedProduct(ProductModel product, ProductAttributeModel attribute, String reviewSummary, double score) {
            this.product = product;
            this.attribute = attribute;
            this.reviewSummary = reviewSummary;
            this.score = score;
        }

        public ProductModel getProduct() {
            return product;
        }

        public ProductAttributeModel getAttribute() {
            return attribute;
        }

        public String getReviewSummary() {
            return reviewSummary;
        }

        public double getScore() {
            return score;
        }
    }

    public static class RetrievedKnowledge {
        private final String id;
        private final String title;
        private final String content;
        private final double score;

        public RetrievedKnowledge(String id, String title, String content, double score) {
            this.id = id;
            this.title = title;
            this.content = content;
            this.score = score;
        }

        public String getId() {
            return id;
        }

        public String getTitle() {
            return title;
        }

        public String getContent() {
            return content;
        }

        public double getScore() {
            return score;
        }
    }

    private final List<RetrievedProduct> products;
    private final List<RetrievedKnowledge> knowledgeChunks;
    private final List<String> activeAllergies;
    private final int allergyFilteredCount;
    private final boolean semanticActive;

    public RagContext(List<RetrievedProduct> products,
                      List<RetrievedKnowledge> knowledgeChunks,
                      List<String> activeAllergies,
                      int allergyFilteredCount,
                      boolean semanticActive) {
        this.products = products != null ? products : Collections.emptyList();
        this.knowledgeChunks = knowledgeChunks != null ? knowledgeChunks : Collections.emptyList();
        this.activeAllergies = activeAllergies != null ? activeAllergies : Collections.emptyList();
        this.allergyFilteredCount = allergyFilteredCount;
        this.semanticActive = semanticActive;
    }

    public List<RetrievedProduct> getProducts() {
        return products;
    }

    public List<RetrievedKnowledge> getKnowledgeChunks() {
        return knowledgeChunks;
    }

    public List<String> getActiveAllergies() {
        return activeAllergies;
    }

    public int getAllergyFilteredCount() {
        return allergyFilteredCount;
    }

    public boolean isSemanticActive() {
        return semanticActive;
    }
}
