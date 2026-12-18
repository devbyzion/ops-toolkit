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


if __name__ == "__main__":
    # Dev server only. Production runs via gunicorn (see scripts/provision.sh).
    app.run(host="0.0.0.0", port=8000)
