#!/bin/bash
# GitHub-Repo für PortVoid erstellen + pushen
# Aufruf: GITHUB_TOKEN=ghp_xxx bash push-to-github.sh   (Token nie ins Repo!)
set -e
cd ~/pv-repo

# Token finden (ohne ihn anzuzeigen)
TOKEN=""
if [ -n "$GITHUB_TOKEN" ]; then TOKEN="$GITHUB_TOKEN"; fi
if [ -z "$TOKEN" ]; then
  for f in ~/.config/gh/hosts.yml ~/.netrc ~/.hermes/config.yaml; do
    [ -f "$f" ] && TOKEN=$(grep -oE 'gh[pous]_[A-Za-z0-9]+|github_pat_[A-Za-z0-9_]+' "$f" 2>/dev/null | head -1) && break
  done
fi
if [ -z "$TOKEN" ]; then echo "KEIN_TOKEN_GEFUNDEN"; exit 1; fi

USER=$(curl -s -H "Authorization: token $TOKEN" https://api.github.com/user | grep '"login"' | head -1 | sed 's/[^\"]*\"\([^\"]*\)\".*/\1/')
echo "GITHUB_USER=$USER"

# Repo anlegen (ignoriert 422 = existiert schon)
CODE=$(curl -s -o /tmp/ghresp.json -w "%{http_code}" -X POST -H "Authorization: token $TOKEN" \
  -d '{"name":"portvoid","description":"Portable Void-Linux rescue SSD — gebaut von Mensch + Agent","has_issues":true,"license_template":"mit"}' \
  https://api.github.com/user/repos)
echo "REPO_HTTP=$CODE"

git remote remove origin 2>/dev/null || true
git remote add origin "https://x-access-token:${TOKEN}@github.com/${USER}/portvoid.git"
git push -u origin main 2>&1 | grep -v "x-access-token" | tail -3
echo "URL=https://github.com/${USER}/portvoid"
