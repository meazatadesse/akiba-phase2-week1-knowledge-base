-- =====================================
-- DATABASE INDEXES
-- =====================================

-- Index to support queries joining documents
-- with categories using category_id.

CREATE INDEX IF NOT EXISTS idx_documents_category_id
ON documents(category_id);