#!/usr/bin/env bash
# GitHub 十大免费开源 AI 神器 - 一键浅克隆
# 用法: bash clone-all.sh [目标目录] [编号...]
#   bash clone-all.sh                 -> 默认 ./GitHub十大开源AI神器
#   bash clone-all.sh ~/ai-tools      -> 指定目录
#   bash clone-all.sh ~/ai-tools 01 03 -> 只下 01 和 03
# 环境变量 DIRECT=1 可跳过 gh-proxy 直连 github.com

set -u

TARGET="${1:-./GitHub十大开源AI神器}"
if [ "$#" -gt 0 ]; then shift; fi
ONLY=("$@")

repos=(
  "01|OpenClaw|https://github.com/openclaw/openclaw"
  "02|REA|https://github.com/morluto/rea"
  "03|PhotoCraft|https://github.com/storytold/photocraft"
  "04|UI-UX-Pro-Max|https://github.com/nextlevelbuilder/ui-ux-pro-max-skill"
  "05|ACE-Step-1.5|https://github.com/ACE-Music/ACE-Step-1.5"
  "06|Z-Image|https://github.com/Tongyi-MAI/Z-Image"
  "07|HyperFrames|https://github.com/heygen-com/hyperframes"
  "08|MiniMax-H3|https://github.com/MiniMax-AI/MiniMax-H3"
  "08b|WanGP|https://github.com/deepbeepmeep/WanGP"
  "09|VoiceStudio|https://github.com/debpalash/VoiceStudio"
  "10|PPT-Master|https://github.com/hugohe3/ppt-master"
)

if ! command -v git >/dev/null 2>&1; then
  echo "[error] git not found. Install Git first."
  exit 1
fi

mkdir -p "$TARGET"

want() {
  local id="$1"
  [ "${#ONLY[@]}" -eq 0 ] && return 0
  for x in "${ONLY[@]}"; do [ "$x" = "$id" ] && return 0; done
  return 1
}

failed=()
for entry in "${repos[@]}"; do
  IFS='|' read -r id name url <<< "$entry"
  want "$id" || continue

  dest="$TARGET/${id}-${name}"
  if [ -d "$dest/.git" ]; then
    echo "[skip] $name already exists: $dest"
    continue
  fi

  if [ "${DIRECT:-0}" = "1" ]; then
    urls=("${url}.git")
  else
    urls=("https://gh-proxy.com/${url}.git" "${url}.git")
  fi

  ok=0
  for u in "${urls[@]}"; do
    echo "[clone] $name <- $u"
    if git -c core.longpaths=true clone --depth 1 --quiet "$u" "$dest"; then
      ok=1
      break
    fi
    echo "[retry] $name failed, trying next URL..."
    rm -rf "$dest"
  done

  if [ "$ok" = "1" ]; then
    echo "[ok]    $name"
  else
    failed+=("$name")
    echo "[fail]  $name"
  fi
done

if [ "${#failed[@]}" -gt 0 ]; then
  echo
  echo "[done] Finished with failures: ${failed[*]}"
  exit 1
fi
echo
echo "[done] All selected repositories downloaded to: $TARGET"
