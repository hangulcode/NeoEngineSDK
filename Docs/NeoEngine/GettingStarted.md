# 첫 프로젝트 만들기

**그림이 보이는 예제로 시작하려면** [셰이더와 재질](Shaders.md)의 First2D(나침반), First3D(회전하는 보석) 또는 FirstModels(스킨 애니메이션과 인스턴스)를 선택하세요. 아래 FirstGame은 로그 확인용입니다.

버튼·입력창·게임 상태 표시를 만들려면 [FirstUI](UI.md)를 복사하세요. [한글과 다국어 글꼴](Fonts.md) 실습을 같은 사본에서 이어갈 수 있습니다.

Windows x64에서 에디터와 함께 받은 [FirstGame](../Examples/FirstGame/assets/project.json)을 쓰기 가능한 폴더로 복사합니다. 게임 데이터나 네트워크 없이 스크립트가 실행되는지 로그로 확인하는 예제입니다. 카메라만 있는 씬이라 남색 배경만 보입니다. [카메라 배경색](Usage.md#카메라-배경색)에서 직접 색을 바꿔 보세요.

프로젝트 경로에는 한글과 공백을 쓸 수 있습니다. [에셋 이름 규칙](ProjectSettings.md#경로와-등록부)에 따라 `assets` 아래 폴더명과 파일명에는 영문·숫자와 허용된 ASCII 기호만 쓰세요. 다국어 이름은 지원하지 않습니다. 예를 들어 `작은 게임/assets/scripts/start.nc`는 사용할 수 있습니다.

SDK 루트에서 새 경로를 골라 실행합니다. 아래 코드는 기존 게임을 덮어쓰지 않습니다.

```powershell
$game = Join-Path $HOME 'FirstGame'
if (Test-Path -LiteralPath $game) { throw '비어 있는 새 경로를 지정하세요.' }
Copy-Item -LiteralPath .\Docs\Examples\FirstGame -Destination $game -Recurse
.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check "$game\assets\scripts\start.nc"
if ($LASTEXITCODE) { throw "스크립트 검사 실패 ($LASTEXITCODE)" }
.\NeoEditor.exe --project "$game" --fixed-fps 60 --script "$PWD\Docs\Examples\play.txt" | Out-Host
if ($LASTEXITCODE) { throw '에디터 실행 실패' }
Get-Content "$game\.build\editor\neoeditor.log" -Encoding UTF8 -Tail 20
```

[실행 시나리오](../Examples/play.txt)는 재생을 시작해 5틱 진행합니다. `FirstGame ready`와 `FirstGame tick 3`가 나오는지 확인합니다. `failed=0`은 스크립트 준비가 성공했다는 뜻입니다.

```powershell
.\NeoEditor.exe --project "$game" --build pc | Out-Host
if ($LASTEXITCODE) { throw 'PC 빌드 실패' }
$steps = "$PWD\Docs\Examples\steps.txt"
Push-Location "$game\.build\pc"
try {
    & .\FirstGame.exe --fixed-fps 60 --script "$steps" /log | Out-Host
    if ($LASTEXITCODE) { throw "게임 실행 실패 ($LASTEXITCODE). .\log.txt를 확인하세요." }
    Get-Content .\log.txt -Encoding UTF8 -Tail 20 -ErrorAction Stop
} finally { Pop-Location }
```

PowerShell에서는 `| Out-Host`를 유지하세요. 에디터와 게임이 종료된 뒤 `$LASTEXITCODE`를 확인해야 새 로그를 읽을 수 있습니다. 두 번째 실행에서도 `FirstGame ready`와 `FirstGame tick 3`를 확인하세요. PC 게임은 `log.txt`에 이어 쓰므로 끝부분의 최신 실행을 확인합니다. [시나리오 오류와 종료 코드](Automation.md#시나리오-오류와-종료-코드)를 참고하세요.

일반 편집은 `NeoEditor.exe`를 인자 없이 시작하고 복사한 프로젝트를 여세요. [시작 스크립트](../Examples/FirstGame/assets/scripts/start.nc)의 로그 문구를 바꾼 다음 다시 재생해 보세요. 게임 폴더 이름이 달라지면 출력 실행 파일의 이름도 바뀝니다. 독립 프로젝트로 발전시킬 때는 [설정](ProjectSettings.md)에서 저장 데이터가 겹치지 않도록 `ProjectId`도 변경합니다.
