from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
	return jsonify({"message": "Welcome to our devops project", "status": "Application is running"})

@app.route("/health")
def health():
	return jsonify({"status": "healthy"}), 200

