#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Checking formatting..."
dart format --output=none --set-exit-if-changed lib test example/lib example/test

echo "==> Analyzing package..."
flutter analyze

echo "==> Running package tests..."
flutter test

echo "==> Analyzing example..."
(cd example && flutter analyze)

echo "==> Running example tests..."
(cd example && flutter test)

echo "All checks passed."
