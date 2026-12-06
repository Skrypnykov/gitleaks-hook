#!/usr/bin/env bash

if [ ! -d ".git" ]; then
    echo "Error: run this command from the root of a Git repository."
    exit 1
fi

HOOK_PATH=".git/hooks/pre-commit"
RAW_URL="https://raw.githubusercontent.com/Skrypnykov/gitleaks-hook/main/hooks/pre-commit"

mkdir -p .git/hooks
curl -sSfL "$RAW_URL" -o "$HOOK_PATH" || { echo "Error: failed to download hook."; exit 1; }

chmod +x "$HOOK_PATH"
git config hooks.enable true

echo "Success: pre-commit hook installed and enabled."
