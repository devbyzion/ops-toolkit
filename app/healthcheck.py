"""A tiny health-check service. One endpoint, nothing clever."""
import datetime

from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/health")
def health():
    now = datetime.datetime.now(datetime.timezone.utc)
    return jsonify(
        status="ok",
        service="ops-toolkit",
        time=now.strftime("%Y-%m-%dT%H:%M:%SZ"),
    )
#Added /version so that users know exactly what is getting pulled
@app.get("/version")
def version():
    return jsonify(
        version="Version 0"
    )


if __name__ == "__main__":
    # Dev server only. Production runs via gunicorn (see scripts/provision.sh).
    app.run(host="0.0.0.0", port=8000)
