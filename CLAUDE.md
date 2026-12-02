# English 프로젝트 지침

영어 공부를 위한 개인 프로젝트.

## 원격 저장소

- GitHub: https://github.com/MingyuKwon/English.git
- remote 이름: `origin`, 기본 브랜치: `main`
- 작업 내용은 이 저장소와 동기화한다.
- Stop hook(`.claude/hooks/auto-sync.sh`)이 응답이 끝날 때마다 변경사항을 자동으로 commit + push 한다. 의미 있는 단위의 작업은 직접 커밋 메시지를 써서 커밋해도 된다.

## 구조

- 기본 지식은 주제별 폴더(`vocabulary/`, `grammar/`, `expressions/`, `reading/`)에 마크다운으로 정리한다. 형식은 각 폴더의 `README.md` 를 따른다.
- `grammar/` 는 **S + V 뼈대 지도**(`grammar/README.md`)를 최상위 원칙으로 삼는다. 모든 문법 노트는 `0-core/ ~ 5-linking/` 번호 폴더 중 하나에 두고, 노트 맨 위에 `> 지도 위치:` 한 줄을 쓴다. grammar 목차는 하위 폴더별 README 없이 `grammar/README.md` 하나에서 관리한다.
- 폴더에 파일을 추가·수정·삭제하면 **그 파일이 속한 폴더의 `README.md` 목차도 같이 갱신**한다. 목차는 `| [파일](파일) | 내용 요약 |` 표 형식이다.
- 퀴즈는 `/quiz` 스킬(`.claude/skills/quiz/SKILL.md`)로 진행하며, 노트에 있는 내용에서만 출제한다.
- 퀴즈 결과는 `quiz/history/YYYY-MM-DD.md`, 오답은 `quiz/wrong-answers.md` 에 기록한다.
