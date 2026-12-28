#!/usr/bin/env bash
# Перерисовывает SVG-файлы из всех доступных Mermaid-исходников.
# Без mmdc компиляция Typst использует уже лежащие в репозитории SVG.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"

if ! command -v mmdc >/dev/null 2>&1; then
  echo "mmdc не найден. Существующие SVG не изменены" >&2
  echo "Установка: npm install -g @mermaid-js/mermaid-cli" >&2
  exit 0
fi

count=0
while IFS= read -r src; do
  out="${src%.mmd}.svg"
  mmdc -i "$src" -o "$out" -b white
  echo "Записан $out"
  count=$((count + 1))
done < <(find "$root/examples" -type f -name "*.mmd" | sort)

echo "Перерисовано схем: $count"
