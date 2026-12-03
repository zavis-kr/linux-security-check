# linux-security-check
22501013 - 박혜성 취약점 진단 실무 과제

01.Default 계정 점검부터 19.Session Time Out 설정까지 Linux 취약점 진단 스크립트 작성

## 실행 환경
- macOS의 UTM 가상머신
- CentOS 09.ver
- Bash Shell

## 파일 구성
- `run_all.sh` : 01~19번 진단 스크립트 일괄 실행
- `취약점 진단 실무 .sh 파일/` : 22501013_phs_01.sh ~ 22501013_phs_19.sh 항목별 진단 스크립트
- `취약점 진단 실무 .txt 파일/` : 항목별 실행 결과 예시

## 한 번에 실행하기 (01~19번 전체)
CentOS 터미널에서 아래 명령어를 그대로 붙여 넣으면 됩니다.

```bash
git clone https://github.com/zavis-kr/linux-security-check.git && cd linux-security-check && sudo bash run_all.sh
```

- git이 없다면 먼저 설치: `sudo dnf install -y git`
- 이미 받아 둔 경우: `cd linux-security-check` 후 `sudo bash run_all.sh`
- `/etc/shadow` 등 시스템 파일을 점검하므로 root 권한(sudo)이 필요합니다.

### 실행 결과
- `result_호스트이름_날짜시간/` 폴더가 생성되고 항목별 결과 txt 파일이 그 안에 저장됩니다.
- 화면에 출력된 전체 결과는 같은 폴더의 `all_result.txt`에 한 번에 저장됩니다.

## 항목별로 하나씩 실행하기
```bash
cd linux-security-check/*sh*/
sudo bash 22501013_phs_01.sh
```
※ 한글 폴더 이름은 직접 입력하면 인식되지 않을 수 있으므로 `*sh*` 패턴이나 Tab 자동완성을 사용하세요.

각 스크립트는 실행 결과를 txt 파일로 저장합니다.
