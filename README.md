# Knowledge Base Database Project

## Project Description

This project implements the database foundation for a Knowledge Base / Support Documentation API using PostgreSQL, raw SQL, and Python.

The database manages users, documents, categories, and tags. It supports analytical queries and demonstrates database indexing and Python–PostgreSQL integration.

## Database Structure

The database contains five tables:

| Table | Purpose |
|---|---|
| users | Stores user information. |
| categories | Stores document categories. |
| documents | Stores support documents and their authors and categories. |
| tags | Stores reusable document tags. |
| document_tags | Connects documents with tags. |

## Entity Relationship Diagram (ERD)

The following diagram illustrates the database tables,
their attributes, primary keys, foreign keys, and relationships.

![Knowledge Base Database ERD](docs/knowledge_base_erd.png)

### Table Relationships

- One user can create many documents.
- One category can contain many documents.
- One document can have many tags.
- One tag can belong to many documents.
- The `document_tags` table manages the many-to-many relationship.

## Project Structure

```text
week-1-knowledge-base/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
│
├── scripts/
│   └── connect_db.py
│
├── .env
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Database Setup

### 1. Create the Database

Open PostgreSQL using the terminal and connect as your PostgreSQL user:

```bash
psql -U postgres
```

Create the database:

```sql
CREATE DATABASE knowledge_base;
```

Exit PostgreSQL:

```sql
\q
```

### 2. Create the Tables

From the project root, execute:

```bash
psql -U postgres -d knowledge_base -f database/schema.sql
```

### 3. Insert Sample Data

```bash
psql -U postgres -d knowledge_base -f database/seed.sql
```

### 4. Create Database Indexes

```bash
psql -U postgres -d knowledge_base -f database/indexes.sql
```

### 5. Execute Analytical Queries

```bash
psql -U postgres -d knowledge_base -f database/queries.sql
```

The database is now ready for analytical queries and Python integration.

## Database Indexing and Performance Analysis

### Index Created

An index was created on the `category_id` column of the `documents` table.

```sql
CREATE INDEX IF NOT EXISTS idx_documents_category_id
ON documents(category_id);
```

### Performance Comparison

The `EXPLAIN ANALYZE` command was used to examine the execution plan before and after creating the index.

| Measurement | Before Index | After Index |
|---|---:|---:|
| Execution Time | 76.288 ms | 0.458 ms |
| Documents Scan | Sequential Scan | Sequential Scan |
| Categories Scan | Sequential Scan | Sequential Scan |

### Analysis

PostgreSQL continued using sequential scans after the index was created.

This is because the database contains only 20 documents and 5 categories. Reading such a small number of records sequentially can be more efficient than using an index.

Although the second execution showed a lower execution time, this does not prove that the index caused the improvement. Cached data and other execution conditions can affect query timing.

The index is still useful for larger datasets and queries that filter or join documents using `category_id`.

**Conclusion:** Indexes can improve database query performance, but PostgreSQL's query planner decides whether using an index is more efficient for a particular query.

## Python and PostgreSQL Integration

The project uses Python and the Psycopg PostgreSQL adapter to connect the application to the PostgreSQL database.

### Requirements

- Python 3.14 or compatible version
- PostgreSQL
- Psycopg
- python-dotenv

### Installation

Install the required Python packages:

```bash
python -m pip install -r requirements.txt
```

### Environment Configuration

Create a `.env` file in the project root and configure the database connection:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=knowledge_base
DB_USER=postgres
DB_PASSWORD=your_password
```

Do not commit the `.env` file to GitHub.

### Running the Python Script

Execute the following command from the project root:

```bash
python scripts/connect_db.py
```

The Python script:

1. Loads database credentials from the `.env` file.
2. Establishes a connection to PostgreSQL.
3. Reads analytical SQL statements from `database/queries.sql`.
4. Executes the five SQL queries.
5. Retrieves and displays query results.
6. Handles database and file errors.

### Expected Output

The program displays the results of all five analytical queries, including documents per user, documents per category, most-used tags, categories with more than three documents, and document details with tag counts.