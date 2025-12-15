from flask import Flask, request, jsonify
from datetime import datetime

app = Flask(__name__)

@app.route("/", methods=["GET"])
def home():
    client_ip = request.headers.get("X-Forwarded-For", request.remote_addr)
    return jsonify({
        "timestamp": datetime.utcnow().isoformat() + "Z",
        "ip": client_ip
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
