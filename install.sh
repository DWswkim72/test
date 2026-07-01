#!/usr/bin/env bash
#
# 윈도우 → 맥북 전환 설정 한 번에 적용하기
#   1) 스크롤 방향 (윈도우처럼)
#   2) 키보드 설정 파일(Karabiner) 설치
#   3) hosts 적용
#
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo "  윈도우 → 맥북 설정 도우미"
echo "=================================================="
echo

# 1) 스크롤
echo "▶ 스크롤 방향 설정"
echo "  로지텍 등 별도 마우스 소프트웨어(Logi Options+)를 쓰면 여기서 건드리지 않는 게 좋습니다."
read -r -p "  맥 자체 스크롤을 윈도우 방식으로 바꿀까요? (y/N, 기본은 건너뜀) " scr
if [[ "${scr:-}" =~ ^[Yy]$ ]]; then
  bash "$SCRIPT_DIR/scripts/setup-scroll.sh"
else
  echo "  건너뜁니다. (되돌리려면:  bash scripts/revert-scroll.sh)"
fi
echo

# 2) Karabiner 설정 파일 복사
KARABINER_DIR="$HOME/.config/karabiner/assets/complex_modifications"
echo "▶ 키보드(Ctrl 단축키) 설정 파일을 Karabiner 폴더로 복사합니다..."
if [[ ! -d "$HOME/.config/karabiner" ]]; then
  echo "  ⚠️  Karabiner-Elements 가 설치되어 있지 않은 것 같습니다."
  echo "     먼저 https://karabiner-elements.pqrq.org/ 에서 설치 후 다시 실행하세요."
  echo "     (설치를 안 해도 스크롤/hosts 설정은 계속 진행됩니다)"
else
  mkdir -p "$KARABINER_DIR"
  cp "$SCRIPT_DIR/karabiner/win-like-keyboard.json" "$KARABINER_DIR/"
  echo "  ✅ 복사 완료: $KARABINER_DIR/win-like-keyboard.json"
  echo "     이제 Karabiner-Elements 앱 → Complex Modifications → Add rule 에서"
  echo "     'Ctrl 단축키' 규칙을 Enable 하세요. (한/영은 맥 기본 Caps Lock 사용)"
fi
echo

# 3) hosts
read -r -p "▶ /etc/hosts 도 지금 적용할까요? (y/N) " ans
if [[ "${ans:-}" =~ ^[Yy]$ ]]; then
  bash "$SCRIPT_DIR/scripts/install-hosts.sh"
else
  echo "  건너뜁니다. 나중에:  bash scripts/install-hosts.sh"
fi

echo
echo "=================================================="
echo "  끝났습니다! 스크롤 설정은 로그아웃/재시동 후 완전히 적용됩니다."
echo "=================================================="
