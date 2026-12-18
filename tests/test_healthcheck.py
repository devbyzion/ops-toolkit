from app.healthcheck import app


def test_health_returns_ok():
    client = app.test_client()
    resp = client.get("/health")

    assert resp.status_code == 200
    assert resp.get_json()["status"] == "ok"
