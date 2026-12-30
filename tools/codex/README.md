# 다른 PC에 Codex 공통 지침 설치하기

Windows PowerShell 5.1 또는 PowerShell 7과 Git이 필요합니다. Codex와 같은 사용자 계정에서 실행합니다.

~~~powershell
Set-Location $HOME
git clone https://github.com/jetejgsh00-lang/ai-coding-prompts.git
Set-Location .\ai-coding-prompts
.\tools\codex\setup.ps1 -Action Preview
.\tools\codex\setup.ps1
.\tools\codex\setup.ps1 -Action Status
~~~

이미 복제한 경우 해당 폴더에서 git pull --ff-only 후 설치 단계를 실행합니다. Installed와 Current가 True이면 새 Codex 대화를 시작하세요. 별도 프로젝트에서도 공통 지침을 사용합니다. 프로젝트별 규칙은 해당 저장소의 AGENTS.md에 둡니다.

## 작동 방식

- CODEX_HOME이 지정되면 그 위치를, 기본적으로는 사용자 홈의 .codex를 사용합니다. 내용이 있는 AGENTS.override.md가 있으면 우선하고, 없으면 AGENTS.md에 관리 구역을 추가합니다. 변경 전 기존 파일은 같은 폴더에 시간 표시가 있는 .bak으로 복사합니다.
- 공통 지침은 짧게 유지합니다. 코드 검색과 필요한 범위의 테스트를 우선하고 관련 가이드는 작업에 맞춰 부분적으로 참고하도록 요청합니다. 모든 문서가 자동 로드되지는 않습니다. 복제한 가이드 폴더를 유지하고, 위치를 옮기거나 defaults.md를 변경했다면 설치를 다시 실행하세요.
- 현재 PC의 설정만 변경합니다. 다른 PC에는 따로 설치하세요. 계정, API 키, 모델, Git 자동 업로드 설정은 변경하지 않습니다. 실제 사용량에는 대화와 작업량도 영향을 줍니다.

## 확인 및 해제

~~~powershell
# 임시 폴더에서 설치 테스트
.\tools\codex\test.ps1

# 공통 지침 구역만 제거
.\tools\codex\setup.ps1 -Action Remove
~~~

설치 후 override 파일을 추가하거나 교체했다면 Status 출력의 File 경로가 설치 당시와 같은지 먼저 확인하세요. 제거 후 새 대화를 시작하세요. 원래 파일이 없었으면 빈 파일이 남습니다.
