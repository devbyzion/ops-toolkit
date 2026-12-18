# ops-toolkit

A tiny but realistic practice project for the IT support → DevOps KPIs:
**Git, Jenkins, cloud (DigitalOcean/AWS), and deployments.**

It's a small Python (Flask) service with one `/health` endpoint, a test, a
Jenkins pipeline that lints + tests + deploys, and shell scripts that
provision and deploy it to a real server. Small on purpose — the point is the
*workflow*, not the app.

## Run it in the browser (no install)

1. Create a new empty repo on GitHub (e.g. `ops-toolkit`).
2. Open it in a **Codespace** (green *Code* button → *Codespaces*).
3. Drag this zip into the file explorer, then in the terminal:

   ```
   unzip ops-toolkit.zip && rm ops-toolkit.zip
   git add . && git commit -m "Initial scaffold" && git push
   ```

## Run the app

```
python3 -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
python -m app.healthcheck        # then open http://localhost:8000/health
```

## Run the tests

```
pytest -q
```

## The workflow to practise

- Never commit straight to `main`: branch → commit → push → open a PR → merge.
- The Jenkins pipeline (`Jenkinsfile`) runs on every push — install → lint →
  test — and only **deploys when the branch is `main`**.
- `scripts/provision.sh` sets up a fresh server once; `scripts/deploy.sh` ships
  new code to it.

See `docs/KPI-PRACTICE.md` for step-by-step exercises mapped to each KPI.
