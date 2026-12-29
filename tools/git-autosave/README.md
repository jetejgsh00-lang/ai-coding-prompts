# Windows Git 자동 저장

Windows PowerShell 5.1과 Git for Windows가 필요합니다. 본인 계정으로 사용하는 PC에서 실행하세요.
대상은 jetejgsh00-lang 계정의 SpringMemberProject, SpringProductProject, ai-notes-fullstack입니다.

## 새 PC에서 설치

Git 사용자 이름과 이메일을 먼저 확인하세요. 값이 비어 있다면 본인 정보로 git config --global user.name 및 user.email을 설정하세요. GitHub 인증은 각 PC에서 직접 진행합니다.

~~~powershell
git config --global user.name
git config --global user.email
Set-Location $HOME
git clone https://github.com/jetejgsh00-lang/ai-coding-prompts.git
Set-Location .\ai-coding-prompts\tools\git-autosave
.\install.ps1 -NoSchedule
~~~

첫 실행은 시스템 드라이브의 git 폴더에 세 프로젝트를 복제하고 스크립트를 복사합니다. 각 프로젝트는 dev에서 시작하며 main도 로컬에 연결합니다. -NoSchedule은 예약 등록을 생략합니다. 다른 위치를 쓰려면 두 번 모두 동일한 -Root 경로를 지정하세요. 이미 저장소를 복제했다면 clone 단계는 생략하세요.

GitHub 쓰기 권한과 인증을 확인하려면 각 프로젝트에서 아래 명령을 실행하세요. 이 예시는 기본 설치 경로를 사용합니다.

~~~powershell
git -C C:\git\SpringMemberProject push --dry-run origin dev
git -C C:\git\SpringProductProject push --dry-run origin dev
git -C C:\git\ai-notes-fullstack push --dry-run origin dev
~~~

자동 업로드 범위를 확인했다면 설치 프로그램 폴더에서 예약 작업을 등록하세요.

~~~powershell
.\install.ps1
~~~

등록 후 현재 사용자로 로그인할 때와 30분마다 실행합니다. PC가 켜져 있고 사용자가 로그인한 동안 동작합니다. 회사나 학교의 실행 정책으로 차단되면 관리자에게 문의하세요.

## 자동으로 올라가는 내용

- 세 폴더에서 현재 선택한 main 또는 dev에 직접 커밋하고 푸시합니다. main으로 전환하면 main에도 바로 올라갑니다.
- Git이 무시하지 않는 새 파일, 수정, 삭제가 포함됩니다. 민감정보 검사는 일부 패턴만 감지합니다. 비밀번호, API 키, 개인 자료는 작업 폴더 밖에 보관하세요.
- 기존 폴더를 덮어쓰지 않습니다. 설치 시 기존 프로젝트는 올바른 원격에 연결된 깨끗한 dev 상태여야 합니다. 다른 PC의 DB 설정이나 인증 정보는 복사하지 않습니다.
- 다른 PC에서 작업을 시작하기 전 각 프로젝트에서 git status를 확인하고 작업 트리가 깨끗하면 git pull --ff-only로 최신 커밋을 받으세요.
- 직접 스테이징한 파일, 병합 중인 작업, 원격 기록 차이가 있으면 해당 프로젝트를 건너뜁니다. 푸시 실패로 로컬 커밋만 남으면 git status와 git log를 확인하고 충돌을 정리한 뒤 직접 git push 하세요. 강제 푸시하지 않습니다.

## 확인과 중지

~~~powershell
C:\git\git-save.ps1 -All -Preview
Get-Content "$env:LOCALAPPDATA\GitAutoSave\last-run.log" -Tail 20
$name = "GitAutoSave-$env:USERNAME"
Get-ScheduledTaskInfo -TaskName $name
~~~

잠시 중지할 때는 아래 명령을 사용하세요.

~~~powershell
Disable-ScheduledTask -TaskName "GitAutoSave-$env:USERNAME"
~~~

다시 시작하려면 Enable-ScheduledTask를 사용하세요. 아래 명령으로 예약만 해제할 수 있습니다. 프로젝트와 스크립트는 유지됩니다.

~~~powershell
Unregister-ScheduledTask -TaskName "GitAutoSave-$env:USERNAME"
~~~
