#!/usr/bin/env bash
#
# 스크롤 방향을 맥 기본값(내추럴 스크롤 켜짐)으로 되돌립니다.
# 로지텍 마우스는 Logi Options+ 에서 스크롤 방향을 따로 제어하므로,
# 맥 시스템 설정은 기본값으로 두는 것이 헷갈리지 않습니다.
#
set -euo pipefail

echo "▶ 스크롤 방향을 맥 기본값(내추럴 스크롤 켜짐)으로 되돌립니다..."

defaults write NSGlobalDomain com.apple.swipescrolldirection -bool true

echo "✅ 완료했습니다."
echo
echo "⚠️  '로그아웃 후 다시 로그인' 하거나 '재시동' 해야 완전히 적용됩니다."
echo "    마우스 스크롤 방향은 Logi Options+ 앱에서 조절하세요."
