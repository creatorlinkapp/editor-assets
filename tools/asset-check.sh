#!/bin/sh
# 새로 추가한 파일 형식 검사 — 사진은 webp · 영상은 mp4(규칙: AGENTS.md). POSIX sh(bash · dash 둘 다)
# 사용: sh tools/asset-check.sh <범위>   예) origin/main..HEAD · <before>..<after> · <base>...HEAD
RANGE="${1:-HEAD~1..HEAD}"
BAD_RE='\.(jpe?g|png|gif|mov|avi|bmp|tiff?|heic)$'
IMG_MAX=1048576
VID_MAX=10485760
LIST=$(mktemp)
OUT=$(mktemp)

if ! git -c core.quotepath=off diff --name-only --diff-filter=A "$RANGE" -- . ':(exclude)_src/' ':(exclude)Claude outputs/' > "$LIST"; then
  echo "범위를 읽지 못했습니다: $RANGE"; rm -f "$LIST" "$OUT"; exit 2
fi
echo "검사 범위 $RANGE · 새 파일 $(grep -c . "$LIST")개"

while IFS= read -r f; do
  [ -z "$f" ] && continue
  if printf '%s\n' "$f" | grep -qiE "$BAD_RE"; then
    echo "x" >> "$OUT"
    echo "::error file=$f::올리지 않는 형식입니다. 사진은 webp, 영상은 mp4 로 바꿔서 올려 주세요(AGENTS.md)."
    echo "  ✕ $f"
    continue
  fi
  [ -f "$f" ] || continue
  size=$(wc -c < "$f" | tr -d ' ')
  if printf '%s\n' "$f" | grep -qiE '\.webp$' && [ "$size" -gt "$IMG_MAX" ]; then
    echo "::warning file=$f::사진이 1MB 를 넘습니다($((size/1024))KB). 크기(긴 변 2560px 이하) · 품질을 확인해 주세요."
  fi
  if printf '%s\n' "$f" | grep -qiE '\.(mp4|webm)$' && [ "$size" -gt "$VID_MAX" ]; then
    echo "::warning file=$f::영상이 10MB 를 넘습니다($((size/1048576))MB). 1080p · CRF 24 안팎으로 다시 인코딩해 주세요."
  fi
done < "$LIST"

bad=$(grep -c . "$OUT")
rm -f "$LIST" "$OUT"
if [ "$bad" -gt 0 ]; then
  echo "올리지 않는 형식 ${bad}개 — 사진은 webp, 영상은 mp4 로 바꿔서 다시 올려 주세요."
  exit 1
fi
echo "형식 문제 없음"
