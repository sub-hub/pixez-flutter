# PixEz+

upstream PixEz master에 아직 머지되지 않은 PR이나 내 브랜치를 합쳐서 빌드하는 개인용 APK.
공식 앱과 따로 설치된다 (패키지 `com.perol.pixez.plus`, 이름 PixEz+, 청록 아이콘).

## 구조

| 파일 | 역할 |
|---|---|
| `.github/workflows/pixez_plus.yml` | 6시간마다(또는 수동 실행, 이 폴더 push 시) upstream master를 받아 목록을 합치고, 바뀐 게 있을 때만 빌드해서 Releases에 올린다 |
| `merge-list.txt` | 합칠 PR 번호(`1409`)나 이 포크의 브랜치(`branch:NAME`). 위에서부터 차례로 합친다 |
| `apply.sh` | 패키지 suffix, 앱 이름, 아이콘을 바꾼다. upstream이 해당 줄을 바꾸면 빌드를 실패시킨다 |
| `res/` | 청록색 런처 아이콘 (upstream 아이콘의 색상만 돌린 것) |

변경 감지: upstream master, 목록 항목 각각의 커밋, 이 설정 커밋을 묶은 해시를 릴리스 본문 `state:` 줄에 남기고, 다음 실행 때 같으면 빌드를 건너뛴다.
릴리스는 최근 5개만 남긴다.

## 자주 하는 일

- PR 추가, 빼기: `merge-list.txt`를 고쳐 master에 push하면 바로 빌드된다.
- 충돌로 빌드 실패: Actions 로그에 어떤 항목이 어떤 파일에서 충돌했는지 나온다.
  upstream master에 그 PR을 직접 합쳐 충돌을 푼 브랜치를 이 포크에 올리고, 목록의 PR 번호를 `branch:그브랜치`로 바꾼다.
  PR이 upstream에 머지되면 목록에서 지운다.
- 강제 빌드: Actions 탭에서 PixEz+ build, Run workflow, force 체크.

## 서명

Secrets `PLUS_KEYSTORE_B64`(jks를 base64로), `PLUS_KEYSTORE_PASSWORD`, `PLUS_KEY_ALIAS`, `PLUS_KEY_PASSWORD`.
키를 잃으면 업데이트 설치가 안 되고, 앱을 지웠다 다시 깔아야 해서 앱 데이터가 사라진다. 키 파일은 저장소 밖에 따로 보관한다.
