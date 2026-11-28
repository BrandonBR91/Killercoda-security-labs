# Publishing these labs on Killercoda

Follow these steps once to turn this repository into live, launchable labs on your own Killercoda creator profile.

## 1. Put this repo on GitHub

Create a new **public** repository (e.g. `killercoda-security-labs`) under your account and push these files:

```
git init
git add .
git commit -m "Interactive security labs: RHCSA, privilege escalation, SOC triage"
git branch -M main
git remote add origin https://github.com/BrandonBR91/killercoda-security-labs.git
git push -u origin main
```

A public repo is what makes this resume-worthy — anyone (including a hiring manager) can read the scenarios.

## 2. Register the repo on Killercoda

1. Go to <https://killercoda.com> and sign in (GitHub login works).
2. Open the **Creators** area: <https://killercoda.com/creators>.
3. Add your repository (owner + repo name + branch `main`).
4. Killercoda reads each top-level folder that contains an `index.json` as one scenario.

## 3. Enable auto-sync (optional but recommended)

Add the webhook Killercoda gives you to your GitHub repo (**Settings → Webhooks**, content type `application/json`). After that, every `git push` updates your live labs automatically.

## 4. Launch & share

Each scenario gets its own URL, e.g.
`https://killercoda.com/brandonbr91/scenario/soc-brute-force-log-triage`

Put those links in your portfolio, your resume, or your LinkedIn.

---

## Before you push — a 1-minute checklist

- Your GitHub username (**BrandonBR91**) is already filled in throughout the repo, including the `git remote` and Killercoda URLs below.
- (Optional) In `README.md` and `LICENSE`, swap the author handle **BrandonBR91** for your real/legal name if you'd prefer that on the copyright line.
- (Optional) Rename the repo folder if you want a different project name.

## Editing or adding a lab

- Change a task: edit that step's `text.md`.
- Change how it's graded: edit that step's `verify.sh` — it passes when the script exits `0`.
- Change the starting environment: edit `intro/background.sh`.
- Add a lab: copy an existing scenario folder, update its `index.json`, and push.

The backend image is set per scenario in `index.json` (`"backend": {"imageid": "ubuntu"}`). Killercoda also offers CentOS and other images if you want a closer match to RHEL for the RHCSA lab.
