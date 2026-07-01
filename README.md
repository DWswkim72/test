# 윈도우 → 맥북 전환 설정 모음

윈도우 쓰다가 맥북으로 넘어온 분을 위한 설정입니다.
**스크롤 방향 / 한·영 전환 / Ctrl 단축키 / hosts** 를 윈도우처럼 맞춰줍니다.

## 빠르게 적용하기

맥북 터미널(응용 프로그램 → 유틸리티 → 터미널)을 열고, 이 저장소를 받은 폴더에서:

```bash
bash install.sh
```

스크롤 → 키보드 설정 파일 복사 → hosts 순서로 진행됩니다.

---

## 1. 스크롤 방향

> **로지텍 등 별도 마우스를 쓴다면 이 설정은 건드리지 마세요.**
> Logi Options+ 앱이 마우스 스크롤 방향을 따로 제어하기 때문에, 맥 시스템 설정과
> 겹치면 오히려 헷갈립니다. 마우스 스크롤 방향은 Logi Options+ 에서 조절하세요.

트랙패드만 쓰고 윈도우 방향으로 바꾸고 싶을 때만:
```bash
bash scripts/setup-scroll.sh      # 윈도우 방식(내추럴 스크롤 끄기)
```

맥 기본값으로 되돌리기 (로지텍 사용자 권장):
```bash
bash scripts/revert-scroll.sh     # 맥 기본값(내추럴 스크롤 켜짐)
```

- **로그아웃 후 재로그인 또는 재시동** 하면 완전히 적용됩니다.

## 2. 한/영 전환 + Ctrl 단축키 (Karabiner-Elements)

키보드 리매핑은 무료 앱 **Karabiner-Elements** 가 필요합니다.

1. https://karabiner-elements.pqrq.org/ 에서 설치
2. `bash install.sh` 를 실행하면 설정 파일이 자동 복사됩니다.
   (수동: `karabiner/win-like-keyboard.json` 을
   `~/.config/karabiner/assets/complex_modifications/` 에 복사)
3. **Karabiner-Elements 앱 → Complex Modifications → Add rule** 에서
   아래 두 규칙을 **Enable** 하세요.

포함된 규칙:

| 규칙 | 동작 |
|------|------|
| **오른쪽 Command = 한/영** | 오른쪽 ⌘ 키를 탭하면 한/영 전환. 누른 채 다른 키와 조합하면 원래 Command 로 동작 |
| **Ctrl 단축키 윈도우처럼** | `Ctrl+C/V/X/A/Z/S/F/N/O/P/W/T/R/L`, `Ctrl+Y`(다시실행) 를 윈도우처럼 사용. **터미널 앱에서는 원래 Ctrl 유지**(Ctrl+C = 중단) |

> 한/영 전환이 반대로 나오면 오른쪽 ⌘ 를 한 번 더 탭하면 동기화됩니다.
> Caps Lock 으로 전환하는 맥 기본 방식이 더 편하다면 이 규칙은 켜지 않아도 됩니다.

### (참고) Ctrl 과 Command 를 통째로 바꾸고 싶다면
Karabiner 없이 맥 기본 기능으로:
**시스템 설정 → 키보드 → 키보드 단축키… → 보조 키(Modifier Keys)** 에서
`Control (^)` 과 `Command (⌘)` 의 동작을 서로 맞바꾸면 됩니다.
(단, 이 방식은 앱 전환·터미널 등 다른 단축키 위치도 함께 바뀝니다.)

## 3. hosts 적용

윈도우에서 쓰던 hosts 항목을 맥의 `/etc/hosts` 로 옮깁니다.

```bash
bash scripts/install-hosts.sh
```

- 적용 전 `/etc/hosts` 를 **자동 백업**합니다. (`/etc/hosts.backup.<날짜시간>`)
- 관리 블록(마커) 사이만 갱신하므로 **여러 번 실행해도 중복되지 않습니다.**
- 관리자 비밀번호를 물어볼 수 있습니다.
- 적용 후 DNS 캐시를 초기화합니다.

되돌리기:
```bash
sudo cp /etc/hosts.backup.<날짜시간> /etc/hosts
```

### 정리하며 수정한 부분
- 원본 hosts 의 `112.175,239.239` → IP 에 쉼표가 있어 `112.175.239.239` 로 수정했습니다.
- `staging_pmc.danawa.com`(언더스코어) 은 위쪽 `staging-pmc.danawa.com` 과 표기가 달라
  `hosts/danawa-hosts.txt` 에 **확인 필요** 주석을 달아두었습니다. 맞는 표기로 정리해서 쓰세요.

---

## 파일 구성

```
install.sh                     # 전체 한 번에 실행
scripts/setup-scroll.sh        # 스크롤 방향 (윈도우식으로)
scripts/revert-scroll.sh       # 스크롤 방향 되돌리기 (맥 기본값 / 로지텍 사용자)
scripts/install-hosts.sh       # /etc/hosts 적용 (백업 포함)
karabiner/win-like-keyboard.json  # 한/영 + Ctrl 단축키 규칙
hosts/danawa-hosts.txt         # 적용할 hosts 항목
```
