#!/usr/bin/env bash
# scripts/pro/09_pipeline.sh — мини-CI/CD: публикация → деплой → проверка
# Использование: scripts/pro/09_pipeline.sh <версия>
set -euo pipefail

VERSION="${1:?Использование: scripts/pro/09_pipeline.sh <версия>}"

echo "=== Этап 1: публикация $VERSION ==="
./scripts/pro/02_publish.sh $VERSION

echo "=== Этап 2: деплой ==="
./scripts/pro/03_deploy.sh

echo "=== Этап 3: проверка ==="
ACTUAL=$(cat deploy/VERSION)
# 3. ВПИШИТЕ условие: развёрнутая версия должна равняться запрошенной:
if [[ "$ACTUAL" == "$VERSION" ]]; then
  echo "OK: в продуктиве версия $ACTUAL"
else
  echo "ПРОВАЛ: просили $VERSION, а развернулась $ACTUAL" >&2
  exit 1
fi
