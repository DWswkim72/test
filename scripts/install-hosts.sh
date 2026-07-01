#!/usr/bin/env bash
#
# hosts/danawa-hosts.txt 의 내용을 맥의 /etc/hosts 에 적용합니다.
# - 적용 전에 /etc/hosts 를 백업합니다.
# - 관리 블록(마커) 사이만 갱신하므로 여러 번 실행해도 중복되지 않습니다.
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BLOCK_FILE="$SCRIPT_DIR/../hosts/danawa-hosts.txt"
HOSTS="/etc/hosts"
BEGIN="# >>> danawa managed block >>>"
END="# <<< danawa managed block <<<"

if [[ ! -f "$BLOCK_FILE" ]]; then
  echo "❌ 블록 파일을 찾을 수 없습니다: $BLOCK_FILE" >&2
  exit 1
fi

echo "▶ /etc/hosts 를 수정합니다. (관리자 권한이 필요해 비밀번호를 물어볼 수 있습니다)"

# 1) 백업
BACKUP="/etc/hosts.backup.$(date +%Y%m%d%H%M%S)"
sudo cp "$HOSTS" "$BACKUP"
echo "  백업 생성: $BACKUP"

# 2) 기존 관리 블록 제거 (있으면)
TMP="$(mktemp)"
sudo awk -v b="$BEGIN" -v e="$END" '
  $0==b {skip=1}
  skip!=1 {print}
  $0==e {skip=0}
' "$HOSTS" > "$TMP"

# 3) 새 블록 추가
{
  echo ""
  echo "$BEGIN"
  cat "$BLOCK_FILE"
  echo "$END"
} >> "$TMP"

# 4) 반영
sudo cp "$TMP" "$HOSTS"
rm -f "$TMP"

# 5) DNS 캐시 초기화
sudo dscacheutil -flushcache 2>/dev/null || true
sudo killall -HUP mDNSResponder 2>/dev/null || true

echo "✅ /etc/hosts 적용 완료 (DNS 캐시도 초기화했습니다)."
echo "   되돌리려면:  sudo cp $BACKUP /etc/hosts"
