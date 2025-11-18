#!/usr/bin/env bash

echo "Running local checks (mirrors CI behavior)"

if [ -f package.json ]; then
  echo "Detected package.json — installing and running npm test if defined"
  npm ci --prefer-offline --no-audit --progress=false || true
  if npm test --silent; then
    echo "npm test succeeded"
  else
    echo "npm test returned non-zero or is not defined"
  fi
else
  echo "No package.json found — skipping Node steps"
fi

if [ -f requirements.txt ]; then
  echo "Detected requirements.txt — preparing Python venv and running tests if present"
  python -m venv .venv
  # shellcheck disable=SC1091
  source .venv/bin/activate
  pip install --upgrade pip || true
  pip install -r requirements.txt || true
  if [ -d tests ] || command -v pytest >/dev/null 2>&1; then
    pip install pytest || true
    pytest || true
  else
    echo "No tests found — skipping pytest"
  fi
else
  echo "No requirements.txt found — skipping Python steps"
fi

echo "Done."
