SELECT
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
LEFT JOIN documents d
    ON u.id = d.user_id
GROUP BY u.id, u.full_name
ORDER BY total_documents DESC;

-- =====================================
-- QUERY 2: DOCUMENTS PER CATEGORY
-- =====================================

SELECT
    c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories c
LEFT JOIN documents d
    ON c.id = d.category_id
GROUP BY c.id, c.name
ORDER BY total_documents DESC;

-- =====================================
-- QUERY 3: MOST USED TAGS
-- =====================================

SELECT
    t.name AS tag_name,
    COUNT(dt.document_id) AS total_documents
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY total_documents DESC;

-- =====================================
-- QUERY 4: CATEGORIES WITH MORE THAN 3 DOCUMENTS
-- =====================================

SELECT
    c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories c
INNER JOIN documents d
    ON c.id = d.category_id
GROUP BY c.id, c.name
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;

-- =====================================
-- QUERY 5: DOCUMENT DETAILS AND TAG COUNTS
-- =====================================

SELECT
    d.title AS document_title,
    u.full_name AS author,
    c.name AS category,
    COUNT(dt.tag_id) AS total_tags
FROM documents d
INNER JOIN users u
    ON d.user_id = u.id
INNER JOIN categories c
    ON d.category_id = c.id
LEFT JOIN document_tags dt
    ON d.id = dt.document_id
GROUP BY
    d.id,
    d.title,
    u.full_name,
    c.name
ORDER BY total_tags DESC;