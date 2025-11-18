# Workflow Init

This folder contains a minimal GitHub Actions workflow created by the `*workflow-init` helper.

Files created:

- `.github/workflows/ci.yml` — a minimal CI workflow that runs on `push` and `pull_request` and performs basic Node/Python checks when `package.json` or `requirements.txt` are present.
- `ci/run-local.sh` — a script you can run locally to mirror the CI checks.

Quick start (from your shell):

```bash
cd ~/workflow-init
bash ci/run-local.sh
```

To enable in a repository:

- Move the `.github` folder into the root of your repository, or copy the `ci` scripts and the workflow file into your project.
- Commit the files and push to GitHub; the workflow triggers on `push`/`pull_request`.

Suggested next steps:

- Customize `.github/workflows/ci.yml` for your project's build/test steps.
- Add language-specific setup (e.g., `actions/setup-node`, `actions/setup-python`) if you want tighter control.
- Remove `|| true` in the workflow once the commands are stable to have failing tests cause job failure.

If you want, I can:

- Add Node/Python-specific job matrices,
- Make the local script executable and set up a quick `Makefile` target,
- Or initialize a git repo and create an initial commit for you.
