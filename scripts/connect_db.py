
import psycopg
from dotenv import load_dotenv
import os
from pathlib import Path


# Find the main project folder
PROJECT_ROOT = Path(__file__).resolve().parents[1]

# Load environment variables
load_dotenv(PROJECT_ROOT / ".env")


# Read database configuration
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")

# Locate the SQL queries file
SQL_FILE = PROJECT_ROOT / "database" / "queries.sql"


try:
    # Connect to PostgreSQL
    with psycopg.connect(
        host=DB_HOST,
        port=DB_PORT,
        dbname=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD
    ) as connection:

        print("Successfully connected to PostgreSQL!")

        # Read SQL file
        sql_content = SQL_FILE.read_text(encoding="utf-8")

        # Separate individual SQL statements
        queries = sql_content.split(";")

        # Create a cursor
        with connection.cursor() as cursor:

            query_number = 1

            for query in queries:

                # Skip empty statements and comments
                if not query.strip() or not any(
                    line.strip() and not line.strip().startswith("--")
                    for line in query.splitlines()
                ):
                    continue

                # Execute the query
                cursor.execute(query)

                # Retrieve query results
                results = cursor.fetchall()

                print(f"\n========== QUERY {query_number} RESULTS ==========")

                # Display column names
                columns = [column.name for column in cursor.description]
                print(" | ".join(columns))

                # Display rows
                for row in results:
                    print(row)

                query_number += 1

        print("\nAll queries executed successfully!")

except (psycopg.Error, OSError) as error:
    print("An error occurred:", error)
