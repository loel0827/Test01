# AI Tools Directory

정적 사이트(`index.html`)와 Vite+React 앱(`react-ai-tools`)이 함께 있는 프로젝트입니다.

## 작업 구조 (로컬 ↔ GitHub)

| 구분 | 경로 / URL |
|------|------------|
| **로컬 작업 경로** | `G:\새 폴더\project\test` |
| **GitHub (커밋 대상)** | https://github.com/loel0827/Test01 |

1. **작업 시작** — `로컬작업준비.bat` 실행 (또는 Cursor에서 `G:\새 폴더\project\test` 열기)
2. **작업** — 해당 폴더에서 코드 수정
3. **작업 끝** — `깃허브에올리기.bat` 실행 → 기존 GitHub로 커밋·푸시

PowerShell 직접 실행:

```powershell
.\scripts\setup-local-work.ps1
.\scripts\finish-and-push.ps1
```

## React 개발 서버

```bash
cd react-ai-tools
npm install
npm run dev
```

또는 `웹으로보기-React.bat` 실행.

## GitHub

원격은 이미 연결되어 있습니다.

```text
origin  https://github.com/loel0827/Test01.git
```

새 클론이 필요하면:

```bash
git clone https://github.com/loel0827/Test01.git "G:\새 폴더\project\test"
```
