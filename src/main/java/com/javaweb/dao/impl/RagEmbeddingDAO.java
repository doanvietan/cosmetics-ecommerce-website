package com.javaweb.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

import org.springframework.stereotype.Repository;

import com.google.gson.Gson;

/**
 * DAO quản lý bảng lưu trữ vector rag_embeddings và tổng hợp đánh giá sản phẩm cho RAG
 */
@Repository
public class RagEmbeddingDAO {

    private static final Gson GSON = new Gson();

    public static class StoredEmbedding {
        public final String docKey;
        public final String docType;
        public final Integer refId;
        public final String title;
        public final String contentText;
        public final String contentHash;
        public final float[] vector;

        public StoredEmbedding(String docKey, String docType, Integer refId, String title,
                               String contentText, String contentHash, float[] vector) {
            this.docKey = docKey;
            this.docType = docType;
            this.refId = refId;
            this.title = title;
            this.contentText = contentText;
            this.contentHash = contentHash;
            this.vector = vector;
        }
    }

    public void ensureTableExists() {
        String sql = "CREATE TABLE IF NOT EXISTS rag_embeddings ("
                + "doc_key VARCHAR(120) NOT NULL PRIMARY KEY, "
                + "doc_type VARCHAR(32) NOT NULL, "
                + "ref_id INT DEFAULT NULL, "
                + "title VARCHAR(255) NOT NULL, "
                + "content_text TEXT NOT NULL, "
                + "content_hash CHAR(64) NOT NULL, "
                + "embedding_json MEDIUMTEXT NOT NULL, "
                + "updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, "
                + "INDEX idx_rag_doc_type (doc_type), "
                + "INDEX idx_rag_ref_id (ref_id)"
                + ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci";
        try (Connection conn = DatabaseDAO.getConnection();
             Statement st = conn != null ? conn.createStatement() : null) {
            if (st != null) {
                st.execute(sql);
            }
        } catch (Exception e) {
            System.err.println("[RagEmbeddingDAO] Không thể khởi tạo bảng rag_embeddings: " + e.getMessage());
        }
    }

    public Map<String, StoredEmbedding> findAllMap() {
        Map<String, StoredEmbedding> map = new HashMap<>();
        String sql = "SELECT doc_key, doc_type, ref_id, title, content_text, content_hash, embedding_json FROM rag_embeddings";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn != null ? conn.prepareStatement(sql) : null;
             ResultSet rs = ps != null ? ps.executeQuery() : null) {
            if (rs != null) {
                while (rs.next()) {
                    String key = rs.getString("doc_key");
                    String type = rs.getString("doc_type");
                    int rawRef = rs.getInt("ref_id");
                    Integer refId = rs.wasNull() ? null : rawRef;
                    String title = rs.getString("title");
                    String content = rs.getString("content_text");
                    String hash = rs.getString("content_hash");
                    String json = rs.getString("embedding_json");
                    float[] vec = parseVector(json);
                    if (vec.length > 0) {
                        map.put(key, new StoredEmbedding(key, type, refId, title, content, hash, vec));
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("[RagEmbeddingDAO] Lỗi đọc rag_embeddings: " + e.getMessage());
        }
        return map;
    }

    public void upsertBatch(List<StoredEmbedding> items) {
        if (items == null || items.isEmpty()) {
            return;
        }
        String sql = "INSERT INTO rag_embeddings (doc_key, doc_type, ref_id, title, content_text, content_hash, embedding_json) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?) "
                + "ON DUPLICATE KEY UPDATE doc_type = VALUES(doc_type), ref_id = VALUES(ref_id), "
                + "title = VALUES(title), content_text = VALUES(content_text), "
                + "content_hash = VALUES(content_hash), embedding_json = VALUES(embedding_json)";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn != null ? conn.prepareStatement(sql) : null) {
            if (ps == null) return;
            for (StoredEmbedding item : items) {
                ps.setString(1, item.docKey);
                ps.setString(2, item.docType);
                if (item.refId != null) {
                    ps.setInt(3, item.refId);
                } else {
                    ps.setNull(3, Types.INTEGER);
                }
                ps.setString(4, item.title);
                ps.setString(5, item.contentText);
                ps.setString(6, item.contentHash);
                ps.setString(7, GSON.toJson(item.vector));
                ps.addBatch();
            }
            ps.executeBatch();
        } catch (Exception e) {
            System.err.println("[RagEmbeddingDAO] Lỗi lưu batch rag_embeddings: " + e.getMessage());
        }
    }

    public void deleteKeysNotIn(Set<String> activeKeys) {
        if (activeKeys == null || activeKeys.isEmpty()) {
            return;
        }
        String sql = "SELECT doc_key FROM rag_embeddings";
        List<String> stale = new ArrayList<>();
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn != null ? conn.prepareStatement(sql) : null;
             ResultSet rs = ps != null ? ps.executeQuery() : null) {
            if (rs != null) {
                while (rs.next()) {
                    String k = rs.getString("doc_key");
                    if (!activeKeys.contains(k)) {
                        stale.add(k);
                    }
                }
            }
            if (!stale.isEmpty()) {
                try (PreparedStatement del = conn.prepareStatement("DELETE FROM rag_embeddings WHERE doc_key = ?")) {
                    for (String k : stale) {
                        del.setString(1, k);
                        del.addBatch();
                    }
                    del.executeBatch();
                }
            }
        } catch (Exception e) {
            System.err.println("[RagEmbeddingDAO] Lỗi dọn bản ghi cũ rag_embeddings: " + e.getMessage());
        }
    }

    /**
     * Tải tóm tắt điểm sao trung bình + tối đa 2 nhận xét tiêu biểu cho tất cả sản phẩm chỉ trong 1 truy vấn SQL
     */
    public Map<Integer, String> loadProductReviewSummaries() {
        Map<Integer, List<String>> commentsByProd = new HashMap<>();
        Map<Integer, int[]> ratingStatsByProd = new HashMap<>();

        String sql = "SELECT product_id, rating, comment FROM reviews ORDER BY product_id ASC, rating DESC, review_date DESC";
        try (Connection conn = DatabaseDAO.getConnection();
             PreparedStatement ps = conn != null ? conn.prepareStatement(sql) : null;
             ResultSet rs = ps != null ? ps.executeQuery() : null) {
            if (rs != null) {
                while (rs.next()) {
                    int pId = rs.getInt("product_id");
                    int rating = rs.getInt("rating");
                    String comment = rs.getString("comment");

                    int[] st = ratingStatsByProd.computeIfAbsent(pId, k -> new int[2]);
                    st[0] += rating;
                    st[1] += 1;

                    if (comment != null && !comment.trim().isEmpty()) {
                        List<String> cList = commentsByProd.computeIfAbsent(pId, k -> new ArrayList<>());
                        if (cList.size() < 2) {
                            String cleaned = comment.replaceAll("\\s+", " ").trim();
                            if (cleaned.length() > 110) {
                                cleaned = cleaned.substring(0, 110) + "...";
                            }
                            cList.add("\"" + cleaned + "\" (" + rating + "★)");
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("[RagEmbeddingDAO] Lỗi tổng hợp reviews cho RAG: " + e.getMessage());
        }

        Map<Integer, String> summaries = new HashMap<>();
        for (Map.Entry<Integer, int[]> entry : ratingStatsByProd.entrySet()) {
            int pId = entry.getKey();
            int sum = entry.getValue()[0];
            int count = entry.getValue()[1];
            double avg = count > 0 ? (double) sum / count : 0.0;
            StringBuilder sb = new StringBuilder(String.format(Locale.US, "%.1f/5 sao (%d đánh giá)", avg, count));
            List<String> quotes = commentsByProd.get(pId);
            if (quotes != null && !quotes.isEmpty()) {
                sb.append(" | Khách nhận xét: ").append(String.join("; ", quotes));
            }
            summaries.put(pId, sb.toString());
        }
        return summaries;
    }

    private float[] parseVector(String json) {
        if (json == null || json.trim().isEmpty()) {
            return new float[0];
        }
        try {
            float[] arr = GSON.fromJson(json, float[].class);
            return arr != null ? arr : new float[0];
        } catch (Exception e) {
            return new float[0];
        }
    }
}
