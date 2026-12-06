#!/usr/bin/env bash

if [ ! -d ".git" ]; then
    echo "Error: run this command from the root of a Git repository."
    exit 1
fi

mkdir -p .git/hooks
curl -sSfL "https://raw.githubusercontent.com/Skrypnykov/git-gitleaks-hook/refs/heads/main/hooks/pre-commit" -o .git/hooks/pre-commit || { echo "Error: failed to download hook."; exit 1; }

chmod +x .git/hooks/pre-commit
git config hooks.enable true

echo "Success: pre-commit hook installed and enabled."
