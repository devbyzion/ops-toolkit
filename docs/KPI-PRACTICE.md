# KPI practice plan

Four KPIs, four ladders. Do them in order — each one builds on the last.
Don't jump to deploying before the Git flow feels automatic.

## 1. Git

Goal: branch / commit / PR feels like second nature.

- [ ] Make a branch `add-version-endpoint`. Add a `/version` endpoint that
      returns a version string. Commit, push, open a PR, merge it.
- [ ] Make a deliberate mess: commit something wrong, then undo it two ways.
      Hint — what's the difference between `git revert` and `git reset`? Try each
      on throwaway commits and watch what happens to the history.
- [ ] Check yourself: can you explain out loud what `git push` actually sends,
      and where?

## 2. Jenkins

Goal: read a pipeline, and make it go red/green on purpose.

- [ ] Stand up Jenkins somewhere you control (a droplet works). Point a job at
      your repo's `Jenkinsfile`.
- [ ] Break a test on a branch. Does the pipeline go red? Fix it — green again?
- [ ] The Lint stage has `|| true` so it can't fail. Once your code is clean,
      remove it and feel what a real gate does.
- [ ] Check yourself: why does the Deploy stage have `when { branch 'main' }`?
      What would go wrong in a team without that line?

## 3. Cloud (DigitalOcean / AWS)

Goal: spin up, secure, and SSH a server starting from nothing.

- [ ] Create the cheapest Ubuntu droplet/instance. Add your SSH key *at creation*.
- [ ] SSH in as root. Read `scripts/provision.sh` first, then run it — never run
      what you don't understand.
- [ ] After it runs: is the firewall on? Can you still SSH? Is port 8000 open?
      Hint — `ufw status`.
- [ ] Check yourself: why create a `deploy` user instead of deploying as root?

## 4. Deployments

Goal: code → running service, repeatably and calmly.

- [ ] From your machine: `DEPLOY_HOST=<your-ip> ./scripts/deploy.sh`
- [ ] Open `http://<your-ip>:8000/health` in a browser. Green?
- [ ] Change the response, push to `main`, let the pipeline deploy it. Refresh.
- [ ] Check yourself: if a deploy breaks the service, what's your rollback?
      Try it — redeploy a known-good older commit.

---

When a rung starts to feel easy, bump the matching row in your scorecard.
