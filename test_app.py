import pytest
import json
from app import app

@pytest.fixture
def client():
    app.config['TESTING'] = True
    with app.test_client() as client:
        yield client

def test_health_check(client):
    response = client.get('/health')
    assert response.status_code == 200
    data = json.loads(response.data)
    assert data['status'] == 'healthy'

def test_get_users(client):
    response = client.get('/api/users')
    assert response.status_code == 200
    data = json.loads(response.data)
    assert len(data) >= 2

def test_create_user(client):
    new_user = {"name": "Test User", "email": "test@email.com"}
    response = client.post('/api/users', 
                          data=json.dumps(new_user),
                          content_type='application/json')
    assert response.status_code == 201
    data = json.loads(response.data)
    assert data['name'] == 'Test User'

def test_create_user_invalid(client):
    response = client.post('/api/users', 
                          data=json.dumps({}),
                          content_type='application/json')
    assert response.status_code == 400