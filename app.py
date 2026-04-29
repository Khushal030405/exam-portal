from flask import Flask, render_template, request
import pymysql
import os

app = Flask(__name__)

# ─── DB CONFIG (set via environment variables on EC2) ────────────────────────
DB_HOST = os.environ.get("DB_HOST", "localhost")       # Your RDS endpoint
DB_USER = os.environ.get("DB_USER", "admin")
DB_PASS = os.environ.get("DB_PASS", "password123")
DB_NAME = os.environ.get("DB_NAME", "examresults")

def get_db_connection():
    return pymysql.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASS,
        database=DB_NAME,
        cursorclass=pymysql.cursors.DictCursor
    )

@app.route("/", methods=["GET"])
def index():
    return render_template("index.html")

@app.route("/result", methods=["POST"])
def result():
    roll_number = request.form.get("roll_number", "").strip().upper()

    if not roll_number:
        return render_template("index.html", error="Please enter a Roll Number.")

    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute(
                "SELECT * FROM results WHERE roll_number = %s", (roll_number,)
            )
            student = cursor.fetchone()
        conn.close()
    except Exception as e:
        return render_template("index.html", error=f"Database error: {str(e)}")

    if not student:
        return render_template("index.html", error=f"No result found for Roll Number: {roll_number}")

    return render_template("result.html", student=student)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)