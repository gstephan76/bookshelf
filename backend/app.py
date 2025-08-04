import os
import mysql.connector
from flask import Flask, jsonify, request
from flask_cors import CORS

app = Flask(__name__)
CORS(app) # Enable Cross-Origin Resource Sharing

def get_db_connection():
    """Establishes a connection to the database."""
    try:
        conn = mysql.connector.connect(
            host=os.environ.get('DB_HOST'),
            user=os.environ.get('DB_USER'),
            password=os.environ.get('DB_PASSWORD'),
            database=os.environ.get('DB_NAME')
        )
        return conn
    except mysql.connector.Error as err:
        print(f"Error connecting to database: {err}")
        return None

@app.route('/api/books')
def get_books():
    """API endpoint to get books with pagination."""
    try:
        # Get page and per_page from query parameters, with default values
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 3, type=int) # Default is 3 as requested

        # Ensure page and per_page are positive
        if page < 1: page = 1
        if per_page < 1: per_page = 3

        offset = (page - 1) * per_page

        conn = get_db_connection()
        if not conn:
            return jsonify({"error": "Database connection failed"}), 500

        cursor = conn.cursor(dictionary=True)

        # Query to get the total number of books
        cursor.execute("SELECT COUNT(*) as total FROM books")
        total_items = cursor.fetchone()['total']
        total_pages = (total_items + per_page - 1) // per_page

        # Query to get the paginated list of books
        query = "SELECT id, title, author, description FROM books ORDER BY id LIMIT %s OFFSET %s"
        cursor.execute(query, (per_page, offset))
        books = cursor.fetchall()

        cursor.close()
        conn.close()

        return jsonify({
            'books': books,
            'total_items': total_items,
            'total_pages': total_pages,
            'current_page': page,
            'per_page': per_page
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    # The host '0.0.0.0' makes the server publicly available
    app.run(host='0.0.0.0', port=5000)
