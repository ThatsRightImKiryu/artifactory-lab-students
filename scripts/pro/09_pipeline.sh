#!/usr/bin/env bash
# scripts/pro/09_pipeline.sh — мини-CI/CD: публикация → деплой → проверка
# Использование: scripts/pro/09_pipeline.sh <версия>
set -euo pipefail

VERSION="${1:?Использование: scripts/pro/09_pipeline.sh <версия>}"

echo "=== Этап 1: публикация $VERSION ==="
# 1. ВПИШИТЕ вызов скрипта публикации из scripts/pro/02_publish.sh с передачей версии:
____

echo "=== Этап 2: деплой ==="
# 2. ВПИШИТЕ вызов скрипта деплоя из scripts/pro/03_deploy.sh:
____

echo "=== Этап 3: проверка ==="
ACTUAL=$(cat deploy/VERSION)
# 3. ВПИШИТЕ условие: развёрнутая версия должна равняться запрошенной:
if ____; then
  echo "OK: в продуктиве версия $ACTUAL"
else
  echo "ПРОВАЛ: просили $VERSION, а развернулась $ACTUAL" >&2
  exit 1
fi
