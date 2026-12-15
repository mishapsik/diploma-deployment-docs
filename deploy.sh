#!/bin/bash
set -e
# Проверка отсутствия неутвержденных изменений
if [ -n "$(git status --porcelain)" ]; then
  echo "Ошибка: есть незафиксированные изменения!"
  exit 1
fi
docker compose pull && docker compose up -d
