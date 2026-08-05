# Agent notes

## Local work path (Windows)

- **작업 경로:** `G:\새 폴더\project\test`
- **원격 저장소:** `https://github.com/loel0827/Test01.git` (기존 GitHub)

로컬에서는 위 폴더에서 작업하고, 끝나면 `깃허브에올리기.bat` 또는 `scripts/finish-and-push.ps1`로 기존 GitHub에 커밋/푸시합니다.

처음 한 번: `로컬작업준비.bat` → 해당 경로에 clone/동기화.

## Cloud agents

Cloud Agent는 Windows `G:\` 에 접근하지 않습니다. GitHub `loel0827/Test01` 를 clone 해서 작업하고 브랜치/PR로 푸시합니다. 로컬 경로 변경은 Desktop Cursor에서 `G:\새 폴더\project\test` 를 열어 진행하세요.
