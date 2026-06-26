import os

from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "py-pipfile-flask-miss (Flask declared only in Pipfile)"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 5000)))
