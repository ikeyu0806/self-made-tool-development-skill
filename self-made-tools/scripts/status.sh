#!/bin/bash
# 全ツールのブランチ、未コミットの変更、リモートとの差を表示する（fetch 以外は読み取りのみ）。
for dir in "${WORKSPACE:-$HOME/workspace}"/self-made-*/; do
  [ -e "$dir/.git" ] || continue
  echo "== $(basename "$dir")"
  if git -C "$dir" remote get-url origin >/dev/null 2>&1; then
    git -C "$dir" fetch --quiet origin || echo "   fetch に失敗"
  else
    echo "   リモート未設定"
  fi
  git -C "$dir" status --short --branch
done
