-- Bảng lưu trữ Vector Embeddings cho hệ thống Hybrid RAG (Sản phẩm & Tri thức da liễu)
CREATE TABLE IF NOT EXISTS rag_embeddings (
    doc_key VARCHAR(120) NOT NULL PRIMARY KEY,
    doc_type VARCHAR(32) NOT NULL,
    ref_id INT DEFAULT NULL,
    title VARCHAR(255) NOT NULL,
    content_text TEXT NOT NULL,
    content_hash CHAR(64) NOT NULL,
    embedding_json MEDIUMTEXT NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_rag_doc_type (doc_type),
    INDEX idx_rag_ref_id (ref_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
