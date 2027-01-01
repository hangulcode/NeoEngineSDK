# 첫 프로젝트 만들기

Windows x64에서 에디터와 함께 받은 [FirstGame](../Examples/FirstGame/assets/project.json)을 쓰기 가능한 폴더로 복사합니다. 게임 데이터나 네트워크 없이 스크립트가 실행되는지 로그로 확인하는 예제입니다. 화면에는 카메라만 있으므로 배경만 보이는 것이 정상입니다.

SDK 루트에서 새 경로를 골라 실행합니다. 아래 코드는 기존 게임을 덮어쓰지 않습니다.

```powershell
$game = Join-Path $HOME 'FirstGame'
if (Test-Path -LiteralPath $game) { throw '비어 있는 새 경로를 지정하세요.' }
Copy-Item -LiteralPath .\Docs\Examples\FirstGame -Destination $game -Recurse
.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check "$game\assets\scripts\start.nc"
.\NeoEditor.exe --project "$game" --fixed-fps 60 --script "$PWD\Docs\Examples\play.txt"
Get-Content "$game\.build\editor\neoeditor.log" -Tail 20
```

[실행 시나리오](../Examples/play.txt)는 재생을 시작해 5틱 진행합니다. `FirstGame ready`와 `FirstGame tick 3`가 나오는지 확인합니다. `failed=0`은 스크립트 준비가 성공했다는 뜻입니다.

```powershell
.\NeoEditor.exe --project "$game" --build pc
if ($LASTEXITCODE) { throw 'PC 빌드 실패' }
$steps = "$PWD\Docs\Examples\steps.txt"
Push-Location "$game\.build\pc"
try {
    & .\FirstGame.exe --fixed-fps 60 --script "$steps" /log
    Get-Content .\log.txt -Tail 20
} finally { Pop-Location }
```

일반 편집은 `NeoEditor.exe`를 인자 없이 시작하고 복사한 프로젝트를 여세요. [시작 스크립트](../Examples/FirstGame/assets/scripts/start.nc)의 로그 문구를 바꾼 다음 다시 재생해 보세요. 게임 폴더 이름이 달라지면 출력 실행 파일의 이름도 바뀝니다. 독립 프로젝트로 발전시킬 때는 [설정](ProjectSettings.md)에서 저장 데이터가 겹치지 않도록 `ProjectId`도 변경합니다.
