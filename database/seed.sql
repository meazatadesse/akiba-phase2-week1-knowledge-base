-- =====================================
-- INSERT USERS
-- =====================================

INSERT INTO users (full_name, email, password_hash)
VALUES
('Abebe Kebede', 'abebe@example.com', 'DEMO_HASH_001'),
('Sara Mohammed', 'sara@example.com', 'DEMO_HASH_002'),
('Daniel Tesfaye', 'daniel@example.com', 'DEMO_HASH_003'),
('Hana Ali', 'hana@example.com', 'DEMO_HASH_004'),
('Mekdes Girma', 'mekdes@example.com', 'DEMO_HASH_005');


-- =====================================
-- INSERT CATEGORIES
-- =====================================

INSERT INTO categories (name, description)
VALUES
('Python', 'Python programming guides and tutorials'),
('Database', 'Database design and management documentation'),
('Backend Development', 'Backend development and server-side guides'),
('API Documentation', 'API usage and integration guides'),
('Troubleshooting', 'Solutions to common technical problems');


-- =====================================
-- INSERT TAGS
-- =====================================

INSERT INTO tags (name)
VALUES
('beginner'),
('advanced'),
('python'),
('sql'),
('postgresql'),
('fastapi'),
('authentication'),
('security'),
('performance'),
('tutorial'),
('api'),
('troubleshooting');

-- =====================================
-- INSERT DOCUMENTS
-- =====================================

INSERT INTO documents
(title, content, user_id, category_id)
VALUES

-- Python documents (category_id = 1)
('Introduction to Python',
 'Python is a high-level programming language used for software development and automation.',
 1, 1),

('Python Variables',
 'Variables are names used to store and reference values in Python.',
 2, 1),

('Python Functions',
 'Functions are reusable blocks of code that perform specific tasks.',
 3, 1),

('Python Data Types',
 'Python supports data types such as strings, integers, floats, lists, and dictionaries.',
 4, 1),

-- Database documents (category_id = 2)
('Introduction to Databases',
 'A database is an organized collection of information that can be stored and retrieved.',
 1, 2),

('SQL Basics',
 'SQL is a language used to communicate with relational database systems.',
 2, 2),

('Primary Keys and Foreign Keys',
 'Primary keys uniquely identify records while foreign keys establish relationships between tables.',
 3, 2),

('Database Normalization',
 'Normalization organizes database tables to reduce duplication and improve data integrity.',
 4, 2),

-- Backend Development documents (category_id = 3)
('Introduction to Backend Development',
 'Backend development focuses on server-side logic, databases, and application functionality.',
 5, 3),

('Understanding FastAPI',
 'FastAPI is a Python framework used to build web APIs.',
 1, 3),

('HTTP Request Methods',
 'HTTP methods such as GET, POST, PUT, and DELETE define operations performed on resources.',
 2, 3),

('Handling Errors in Python',
 'Exception handling helps applications respond to unexpected errors safely.',
 3, 3),

-- API Documentation documents (category_id = 4)
('Introduction to REST APIs',
 'REST APIs allow applications to communicate through standard HTTP requests.',
 4, 4),

('API Authentication',
 'API authentication verifies the identity of clients accessing protected resources.',
 5, 4),

('API Status Codes',
 'HTTP status codes communicate the result of an API request.',
 1, 4),

('API Testing Guide',
 'API testing checks whether endpoints return expected responses.',
 2, 4),

-- Troubleshooting documents (category_id = 5)
('Fixing Database Connection Errors',
 'Database connection problems can result from incorrect credentials or unavailable servers.',
 3, 5),

('Fixing Python Import Errors',
 'Import errors may occur when modules are missing or incorrectly referenced.',
 4, 5),

('Troubleshooting API Errors',
 'API errors can be investigated by checking request data, response codes, and server logs.',
 5, 5),

('Debugging Common SQL Errors',
 'SQL errors can be resolved by checking query syntax, table names, and database constraints.',
 1, 5);

 -- =====================================
-- INSERT DOCUMENT-TAG RELATIONSHIPS
-- =====================================

INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (
    VALUES
        ('Introduction to Python', 'python'),
        ('Introduction to Python', 'beginner'),
        ('Introduction to Python', 'tutorial'),

        ('Python Variables', 'python'),
        ('Python Variables', 'beginner'),

        ('Python Functions', 'python'),
        ('Python Functions', 'advanced'),

        ('Python Data Types', 'python'),
        ('Python Data Types', 'beginner'),

        ('Introduction to Databases', 'sql'),
        ('Introduction to Databases', 'beginner'),

        ('SQL Basics', 'sql'),
        ('SQL Basics', 'beginner'),

        ('Primary Keys and Foreign Keys', 'sql'),
        ('Primary Keys and Foreign Keys', 'postgresql'),

        ('Database Normalization', 'sql'),
        ('Database Normalization', 'advanced'),

        ('Introduction to Backend Development', 'advanced'),
        ('Introduction to Backend Development', 'tutorial'),

        ('Understanding FastAPI', 'fastapi'),
        ('Understanding FastAPI', 'python'),

        ('HTTP Request Methods', 'api'),
        ('Handling Errors in Python', 'python'),

        ('Introduction to REST APIs', 'tutorial'),
        ('Introduction to REST APIs', 'advanced'),

        ('API Authentication', 'authentication'),
        ('API Authentication', 'security'),

        ('API Status Codes', 'tutorial'),
        ('API Testing Guide', 'advanced'),

        ('Fixing Database Connection Errors', 'postgresql'),
        ('Fixing Database Connection Errors', 'troubleshooting'),

        ('Fixing Python Import Errors', 'python'),
        ('Fixing Python Import Errors', 'troubleshooting'),

        ('Troubleshooting API Errors', 'security'),
        ('Troubleshooting API Errors', 'advanced'),

        ('Debugging Common SQL Errors', 'sql'),
        ('Debugging Common SQL Errors', 'troubleshooting')
) AS pairs(document_title, tag_name)
JOIN documents d ON d.title = pairs.document_title
JOIN tags t ON t.name = pairs.tag_name;