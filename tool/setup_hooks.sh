#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

chmod +x .githooks/pre-push tool/check.sh tool/setup_hooks.sh
git config core.hooksPath .githooks

echo "Git hooks installed (core.hooksPath=.githooks)."
echo "Checks will now run automatically before every git push."
