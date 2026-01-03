from flask import Flask, jsonify, request
from prometheus_flask_exporter import PrometheusMetrics
import logging
import os

app = Flask(__name__)
metrics = PrometheusMetrics(app)

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

users = [
    {"id": 1, "name": "João", "email": "joao@email.com"},
    {"id": 2, "name": "Maria", "email": "maria@email.com"}
]

@app.route('/health')
def health():
    return jsonify({"status": "healthy", "version": "1.0.0"})

@app.route('/api/users', methods=['GET'])
def get_users():
    logger.info("Listando usuários")
    return jsonify(users)

@app.route('/api/users', methods=['POST'])
def create_user():
    data = request.get_json()
    if not data or 'name' not in data or 'email' not in data:
        return jsonify({"error": "Nome e email são obrigatórios"}), 400
    
    new_user = {
        "id": len(users) + 1,
        "name": data['name'],
        "email": data['email']
    }
    users.append(new_user)
    logger.info(f"Usuário criado: {new_user}")
    return jsonify(new_user), 201

@app.route('/api/users/<int:user_id>')
def get_user(user_id):
    user = next((u for u in users if u['id'] == user_id), None)
    if not user:
        return jsonify({"error": "Usuário não encontrado"}), 404
    return jsonify(user)

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port, debug=False)