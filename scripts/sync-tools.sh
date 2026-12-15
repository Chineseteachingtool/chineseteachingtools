#!/usr/bin/env bash
# 把每個工具 repo 的最新檔案複製到 public/tools/<資料夾>/
# - 只新增或覆蓋檔案，不刪除網站上獨有的檔案（例如 daily-story/guide/ 使用說明頁）
# - 不複製 README、說明文件、排程腳本等網站用不到的檔案
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OWNER="Chineseteachingtool"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
EXCLUDE='^(README\.md|\.nojekyll|\.gitattributes|\.gitignore|start-story\.bat|used\.json|LICENSE)$|^scripts/|^\.github/|\.gs$'

grep -vE '^\s*(#|$)' "$ROOT/scripts/tools.txt" | while read -r repo dest; do
  echo "▶ $repo → public/tools/$dest"
  git clone -q --depth 1 "https://github.com/$OWNER/$repo.git" "$TMP/$repo"
  (cd "$TMP/$repo" && git ls-files) | grep -vE "$EXCLUDE" | while read -r f; do
    mkdir -p "$ROOT/public/tools/$dest/$(dirname "$f")"
    cp "$TMP/$repo/$f" "$ROOT/public/tools/$dest/$f"
  done
done
