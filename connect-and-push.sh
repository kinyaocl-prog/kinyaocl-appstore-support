#!/bin/bash
# 用法：先在 github.com 建立「空白、公開」倉庫，再執行：
#   ./connect-and-push.sh 你的GitHub帳號 倉庫名
# 例：./connect-and-push.sh areskin kinyaocl-appstore-support

set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

USER="${1:-}"
REPO="${2:-}"

# 單一參數「帳號/倉庫」：例 ./connect-and-push.sh areskin/kinyaocl-appstore-support
if [[ -n "$USER" && -z "$REPO" && "$USER" == */* ]]; then
  REPO="${USER#*/}"
  USER="${USER%%/*}"
fi

if [[ -z "$USER" || -z "$REPO" ]]; then
  echo "用法（二擇一）："
  echo "  $0 <GitHub使用者名稱> <倉庫名稱>"
  echo "  $0 <GitHub使用者名稱>/<倉庫名稱>"
  echo "例:"
  echo "  $0 areskin kinyaocl-appstore-support"
  echo "  $0 areskin/kinyaocl-appstore-support"
  exit 1
fi

URL="https://github.com/${USER}/${REPO}.git"

if git remote get-url origin &>/dev/null; then
  echo "已存在 origin，改為設定為: $URL"
  git remote set-url origin "$URL"
else
  git remote add origin "$URL"
fi

echo "Remote: $URL"
echo "即將執行: git push -u origin main"
echo "（若要求登入，請依螢幕提示用瀏覽器或 Personal Access Token 完成）"
git push -u origin main
