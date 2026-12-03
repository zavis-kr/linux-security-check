#!/bin/bash
# 22501013 박혜성 - 취약점 진단 스크립트 01~19 일괄 실행
# 사용법: sudo bash run_all.sh

# /etc/shadow 등을 읽어야 하므로 root 권한 필요
if [ "$(id -u)" -ne 0 ]; then
    echo "root 권한으로 실행해 주세요: sudo bash run_all.sh"
    exit 1
fi

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
RESULT_DIR="$BASE_DIR/result_$(hostname)_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$RESULT_DIR"

# 각 스크립트가 현재 폴더에 결과 txt를 만들기 때문에 결과 폴더에서 실행
cd "$RESULT_DIR" || exit 1

# 하위 폴더에 있는 01~19번 스크립트를 번호 순서대로 실행
# (한글 폴더 이름을 직접 쓰지 않고 패턴으로 찾아서 OS별 한글 인코딩 차이를 피함)
{
    for script in "$BASE_DIR"/*/22501013_phs_*.sh; do
        [ -f "$script" ] || continue
        echo "##################################################"
        echo "# $(basename "$script")"
        echo "##################################################"
        bash "$script"
        echo
    done
} 2>&1 | tee "$RESULT_DIR/all_result.txt"

echo
echo "점검 완료. 결과 폴더: $RESULT_DIR"
echo "전체 결과 요약: $RESULT_DIR/all_result.txt"
