#!/usr/bin/env bash
#
# 스크롤 방향을 윈도우처럼 바꿉니다 (내추럴 스크롤 끄기).
# 트랙패드 / 마우스 모두 적용됩니다.
#
set -euo pipefail

echo "▶ 스크롤 방향을 윈도우 방식(내추럴 스크롤 끄기)으로 변경합니다..."

# 내추럴 스크롤 끄기 (윈도우처럼: 아래로 굴리면 아래로 이동)
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

echo "✅ 완료했습니다."
echo
echo "⚠️  이 설정은 '로그아웃 후 다시 로그인' 하거나 '재시동' 해야 완전히 적용됩니다."
echo "    바로 확인하고 싶으면:  시스템 설정 → 트랙패드 → 스크롤 및 확대/축소 에서"
echo "    '자연스러운 스크롤 방향' 체크가 해제되어 있는지 확인하세요."
