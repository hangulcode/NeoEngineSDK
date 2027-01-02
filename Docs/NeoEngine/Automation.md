# 자동화와 재현

## Windows에서 에디터 실행

`NeoEditor.exe`를 열면 별도 콘솔 창 없이 프로젝트 선택 창이 열립니다. 편집 중에는 **Log** 패널을 사용하세요. 프로젝트를 열면 `.build/editor/neoeditor.log`에도 로그를 기록합니다.

PowerShell에서 에디터와 PC 게임을 실행할 때는 아래처럼 `| Out-Host`를 붙여 종료를 기다린 뒤 `$LASTEXITCODE`를 확인하세요. 기다리지 않으면 로그가 생기기 전에 다음 줄이 실행되거나 이전 실행의 로그를 읽을 수 있습니다. `cmd.exe` 대화형 창에서는 `start "" /wait NeoEditor.exe ...`로 기다릴 수 있습니다. 자동화 도구에서는 프로세스 종료를 기다리고 종료 코드와 표준 출력·오류를 읽으세요.

## 고정 시간 재생과 입력 자동화 (Windows)

게임 이동을 재현할 때는 두 실행 파일에 같은 UTF-8 명령 파일을 넘깁니다. `--fixed-fps`는 초당 게임 틱 수(10~1000의 정수)를 지정합니다. 한 틱은 게임 갱신과 물리 처리, 렌더 패킷 전달까지 한 번 진행한 단위입니다. 재생 속도는 PC 부하에 따라 달라져도 한 틱에 게임으로 전달되는 시간은 같습니다.

```powershell
# SDK 루트에서 실행합니다. 상위 폴더에 walk.txt와 PC 빌드를 마친 Example 프로젝트를 둡니다.
$walk = (Resolve-Path -LiteralPath ..\walk.txt -ErrorAction Stop).Path
.\NeoEditor.exe --project "..\Example" --fixed-fps 60 --script "$walk" | Out-Host
if ($LASTEXITCODE) { throw "에디터 실행 실패 ($LASTEXITCODE)" }
Push-Location -LiteralPath "..\Example\.build\pc" -ErrorAction Stop
try {
    .\Example.exe --fixed-fps 60 --script "$walk" | Out-Host
    if ($LASTEXITCODE) { throw "게임 실행 실패 ($LASTEXITCODE)" }
    Get-Content .\log.txt -Encoding UTF8 -Tail 20 -ErrorAction Stop
} finally { Pop-Location }
```

다음 `walk.txt`는 첫 틱을 진행하고 W를 6틱 유지한 뒤 키를 뗀 상태로 한 틱 더 진행합니다. 마지막 `tick`의 결과는 8입니다. 메뉴나 로딩 화면이 있는 게임에서는 이동 입력 전에 해당 화면을 통과하는 명령도 넣으세요.

```text
play
step 1
key w 0.1
step 1
tick
stop
quit
```

- `step N`은 정확히 N틱, `wait 초`는 게임 시간만큼 진행합니다. 초 단위 명령은 가장 가까운 틱으로 반올림하고 잔여분을 다음 초 단위 명령에 반영합니다. 매번 같은 틱 수가 중요할 때는 `step`을 사용하세요.
- `key w down`, `key a down`, `step 9`, `key w up`, `key a up`을 각 줄에 쓰면 두 키가 같은 9틱 동안 눌립니다. `down`과 `up` 자체는 시간을 진행하지 않습니다. `key w tap`은 0.05초이며 한 틱보다 짧은 양의 키 입력은 최소 한 틱 동안 유지합니다.
- 마우스는 `mouse begin 100 100`, `mouse left 100 100 down`, `step 2`, `mouse left 100 100 up`, `step 1`, `mouse end`처럼 사용합니다. 좌표는 게임 화면 기준입니다. 씬을 교체하면 이전 화면의 가상 마우스가 해제되므로 새 씬에서 `mouse begin`으로 다시 시작하세요.
- `tick`은 완료한 틱 수를 로그에 남깁니다. `wait-real 0.2`는 게임을 진행하지 않고 실제 시간으로 0.2초 기다립니다. 시나리오 재생 중에는 실제 키보드·마우스·게임패드 입력이 게임에 섞이지 않습니다.

**NeoEditor**에서는 `--project`가 필요합니다. `play`마다 0틱으로 시작하며 첫 양의 틱을 요청하면 게임 스크립트가 시작됩니다. 명령이 없으면 다음 요청까지 게임 시간이 멈춥니다. `.build/editor/neoeditor.cmd`를 통한 외부 제어도 가능하며 이때는 `--seconds 1800` 등으로 대기 한도를 지정하세요. 재생 전이나 일시정지 중의 `wait`는 실제 시간 기준입니다. `--frames`는 에디터 화면 기준이며 게임 틱 수는 `tick`으로 확인합니다. 로그는 `.build/editor/neoeditor.log`에 기록됩니다.

**NeoPlayer**에서는 `--fixed-fps`만 지정하면 창에서 직접 조작하며 고정 간격으로 진행합니다. `--script`를 함께 지정하면 창을 띄우지 않고 PC 번들을 로드해 한 번 재생합니다. 첫 줄의 `play`는 생략할 수 있습니다. `stop`, `quit` 또는 파일 끝에서 종료하며 잘못된 명령은 종료 코드 2와 `log.txt`에서 확인합니다. 에디터 창 조작과 캡처 명령은 에디터에서만 사용하세요.

일반 실행에서 `Services.Render.SetFrameLimit(fps)`는 최대 프레임을 제한합니다. 0은 기본 동작을 복원합니다. 에디터에서는 재생 중에만 적용되고 정지하면 해제됩니다. 고정 시간 시나리오에서는 이 상한에 맞춰 대기하지 않습니다. 오디오 재생과 배경음의 페이드·곡 간 대기는 실제 시간을 사용합니다. `wait-real`로 게임 틱을 멈춘 동안에도 재생 중인 소리와 대기 중인 음성 출력을 처리합니다. 명시적 일시정지와 포커스 정책은 유지됩니다. NeoCore의 `sleep`은 실제 시간을 사용합니다. 외부 통신, 실시간 오디오, 비동기 로드와 난수 결과도 별도로 달라질 수 있습니다. 같은 저장 상태와 난수 시드를 준비하고 로딩 완료를 확인한 뒤 비교하세요.

## 시나리오 오류와 종료 코드

- 에디터와 PC 게임의 `--script` 실행에서 파일을 읽지 못하거나 알 수 없는 명령, 잘못된 키 이름 또는 시간 값을 만나면 이후 명령을 중단하고 종료 코드 `2`를 반환합니다. 파일은 UTF-8로 저장하세요. 행 번호는 빈 줄과 주석을 포함해 1부터 셉니다. 첫 공백을 건너뛴 뒤 `#`로 시작하는 줄 전체가 주석입니다. 예를 들어 `# 첫 이동`은 주석이고 `// 첫 이동`은 알 수 없는 명령입니다. 명령 뒤에는 주석을 덧붙이지 마세요.
- 에디터는 표준 오류와 프로젝트의 `.build/editor/neoeditor.log`에 원인을 기록합니다. 예를 들어 `walk.txt:3: key: unknown name 'spac' [key spac tap]`은 3행을 `key space tap`으로 고치면 됩니다. PC 게임은 `log.txt`에서 이번 실행의 마지막 `[Playback]` 오류를 확인하세요. 파일 경로, 행 번호, 원인과 해당 명령을 함께 기록합니다. 예를 들어 `walk.txt:3: key: unknown name 'spac' [key spac tap] (line 3)`처럼 표시합니다.
- 에디터가 배치로 요청받은 화면을 읽을 수 없거나 PNG 파일 저장에 실패해도 종료 코드는 `2`입니다. `quit` 바로 앞에 캡처를 요청해도 이미 접수한 저장 작업을 모두 마친 뒤 종료합니다. 캡처를 기다리기 위한 `wait-real`은 필요 없습니다. 저장 오류는 나중에 확인될 수 있어 뒤의 명령 일부가 이미 실행됐을 수 있습니다.
- `neoeditor.cmd`로 실행 중에 보낸 명령은 별도로 처리합니다. 잘못된 명령이나 캡처 실패를 로그에 남기고 다음 명령을 받습니다. 같은 세션에서 실행 중인 `--script`의 종료 코드에는 반영하지 않습니다.
- 종료 코드 `0`은 실행이 완료됐다는 뜻입니다. 게임의 기대 동작이나 개별 진단 결과는 로그와 캡처로 확인하세요. 빌드 실패는 `4`, JIT 준비 실패는 `5`입니다.

## 에셋 가져오기와 글꼴 생성

Windows NeoEditor에서 Play를 멈추고 실행하세요. `--script`로 실행한 `import-asset` 또는 `font-build`가 실패하면 해당 줄에서 배치를 중단하고 **종료 코드 `2`**를 반환합니다. 파일이나 설정이 없거나, Play 중이거나, 인자가 잘못됐거나, 실제 가져오기·생성이 실패한 경우 모두 적용됩니다. `ERROR` 로그와 표준 오류에 시나리오 파일, 행 번호, 원인, 명령이 남습니다. 이미 성공한 작업은 유지됩니다. 실행 중인 에디터의 `.build/editor/neoeditor.cmd`로 보낸 명령은 같은 오류를 로그에 기록한 뒤 다음 명령을 처리합니다. 실행 중인 배치의 종료 코드는 바뀌지 않습니다.

상대 경로는 실행한 프로세스의 작업 폴더 기준입니다. 공백이 들어간 경로는 큰따옴표로 감싸세요. Windows 경로 구분자는 `\` 또는 `/`를 쓸 수 있습니다. 원본이 있는 상위 폴더에 다국어가 있어도 [프로젝트의 `assets` 아래 이름](ProjectSettings.md#경로와-등록부)은 ASCII만 지원합니다.

### 모델과 파일 가져오기

```text
import-asset "D:/Source Art/robot@run.fbx" 0.01 recalc
quit
```

`import-asset <원본 경로> [배율] [recalc]`는 현재 Content Browser에서 선택한 폴더에 파일을 가져옵니다. [FBX 가져오기](Animation.md#fbx-가져오기)는 부품 합치기와 모델 생성을 켭니다. 배율은 유한한 양수이며 기본값은 `0.01`입니다. 원본 법선을 유지하려면 `recalc`를 생략합니다. 다시 계산하려면 배율 뒤에 `recalc`를 적습니다. `0.01oops`, `0`, `NaN`, 알 수 없는 옵션과 추가 인자는 거부됩니다. 성공하면 `import-asset …: ok`가 기록됩니다.

배율 오류에서 `Invalid scale` 뒤의 값은 에디터가 배율로 읽은 부분입니다. 따옴표를 빠뜨린 것으로 보이면 경로 안내도 표시합니다. 경로를 임의로 합치거나 잘못된 배율에 기본값을 적용하지 않습니다.

| 입력과 오류 메시지 | 고치는 방법 |
| --- | --- |
| `import-asset D:/Source Art/box.fbx 0.01` → `Invalid scale 'Art/box.fbx'. Enclose file paths containing spaces in double quotes.` | 경로 전체를 큰따옴표로 감싸고 배율은 밖에 씁니다. `import-asset "D:/Source Art/box.fbx" 0.01` |
| `import-asset "D:/Source Art/box.fbx" 0.01oops` → `Invalid scale '0.01oops'. Expected a finite positive number.` | 배율을 `0.01`처럼 유한한 양수로 고치거나 기본값을 쓰려면 배율을 생략합니다. |

### 프로젝트 글꼴 생성

```text
font-build sdf 1 harbor_ko 32 6 set "fonts/harbor_ko.fontset.json"
font-build mtsdf 2 caption 40 8 32 126 "D:/Font Files/caption.ttf"
```

- `font-build sdf|mtsdf <ID> <이름> <높이> <거리> set <설정 파일>`은 `.fontset.json`에 적힌 글꼴과 글자 목록을 사용합니다.
- `font-build sdf|mtsdf <ID> <이름> <높이> <거리> <시작> <끝> <폰트 파일>`은 TTF·OTF·TTC에서 지정한 범위를 굽습니다. 기존 시나리오의 마지막 경로는 따옴표가 없어도 줄 끝까지 읽습니다.
- ID는 양의 정수이며 `0`은 시스템용입니다. 이름은 영문·숫자·`_`·`-`로 최대 63자입니다. 높이는 8~96px, 거리장은 2~32px, 시작과 끝은 양 끝을 포함하는 유니코드 값입니다. `0 ≤ 시작 ≤ 끝 ≤ 65535`를 지키고 모두 10진 정수로 적으세요. `32oops` 같은 오타는 거부합니다.
- 성공하면 `font-build ok`가 기록됩니다. 새 글꼴은 `assets/media`에 생성하고 `project.json`에 등록합니다. 같은 이름의 등록된 글꼴을 갱신할 때는 기존 ID를 사용하세요. [글꼴 예제와 누락 검사](Fonts.md)도 확인하세요.
- 엔진 소스 작업용 `font-build system <높이> <거리> <시작> <끝> <출력.cpp> <폰트 파일>` 또는 `font-build system <높이> <거리> set <출력.cpp> <설정 파일>`은 지정한 C++ 소스 파일을 덮어씁니다. 게임 프로젝트용 예제에서는 사용하지 않습니다.

[실행 예제](../Examples/build_font.txt)는 새 FirstUI 사본에 한글 메뉴용 글꼴을 만듭니다. 에디터를 닫고 SDK 루트에서 실행하세요. 글꼴 데이터는 한글을 포함하지만 출력 이름은 `harbor_ko`입니다.

```powershell
$sdk = $PWD.Path
$game = Join-Path $HOME 'FirstUI'
if (Test-Path -LiteralPath $game) { throw '새 프로젝트 경로를 선택하세요.' }
Copy-Item -LiteralPath .\Docs\Examples\FirstUI -Destination $game -Recurse
Copy-Item -LiteralPath .\D2Coding-Ver1.3.2.ttf -Destination "$game\fonts"
Push-Location -LiteralPath $game
try {
    & "$sdk\NeoEditor.exe" --project "$game" --script "$sdk\Docs\Examples\build_font.txt" | Out-Host
    if ($LASTEXITCODE) { throw "글꼴 생성 실패 ($LASTEXITCODE)" }
    Get-Content .\.build\editor\neoeditor.log -Encoding UTF8 | Select-String 'font-build ok'
} finally { Pop-Location }
```

## 시나리오 키 이름

Windows 에디터와 PC 플레이어는 같은 `key` 명령을 사용합니다. 예를 들어 시나리오에 `key left down`을 쓰면 게임에서는 `Services.Input.GetKey(KeyCode.Left)`로 읽습니다. [스크립트 열거형](../API/Symbols.md#keycode) 전체를 명령 파일에 쓸 수 있는 것은 아닙니다.

| 입력 | 시나리오에서 쓰는 이름 | 스크립트 예 |
|---|---|---|
| 영문·숫자 | `a`~`z`, `A`~`Z`, `0`~`9` | `KeyCode.W`, `KeyCode.Digit0` |
| 방향 | `left`, `right`, `up`, `down` | `KeyCode.Left` |
| 공백·실행·취소·탭 | `space`, `enter`, `esc`, `tab` | `KeyCode.Space`, `KeyCode.Escape` |
| 조합 | `shift`, `ctrl`, `alt` | `KeyCode.Shift`, `KeyCode.Ctrl` |
| 기능 | `f1`~`f12`, `F1`~`F12` | `KeyCode.F1` |

단어로 된 키 이름과 동작은 소문자로 씁니다. `key down down`은 아래 방향키를 누르고 `key down up`은 뗍니다. 동작을 생략한 `key space`는 `key space tap`과 같습니다.

`--fixed-fps 60`에서 아래 예제는 Shift와 왼쪽 방향키를 동시에 9틱 동안 누른 뒤 스페이스바를 한 번 누릅니다. 조합키는 같은 틱에 각각 `down`으로 넣고 함께 유지할 시간을 한 번만 진행한 뒤 모두 `up`으로 해제하세요.

```text
play
key shift down
key left down
step 9
key left up
key shift up
key space tap
step 2
quit
```

[First2D](../Examples/First2D/assets/scripts/start.nc)에서 `key left 0.5`로 나침반을 돌리거나 [FirstModels](../Examples/FirstModels/assets/scripts/start.nc)에서 `key space down` 다음 줄에 `step 30`을 넣어 색 트윈을 확인해 보세요. 확인 후 `key space up`으로 해제합니다.

## 계층 스냅샷과 화면 캡처

Windows NeoEditor의 시나리오에서 `history snapshot <경로>`는 명령을 실행한 시점의 오브젝트 계층을 UTF-8 JSON으로 기록합니다. `screenshot-game <경로>`는 Game 뷰를 PNG로 기록합니다. 두 명령 모두 PC 게임 실행 파일에서는 쓸 수 없습니다.

| 실행 시점 | JSON에서 확인할 내용 |
| --- | --- |
| 씬 편집 중 | `ObjType`이 `Scene`인 루트의 `Childs` 아래에 오브젝트가 있습니다. 각 항목의 `Name`, `ObjType`, 속성과 하위 `Childs`를 확인하세요. |
| Play 중 | 지정한 틱에 존재하는 오브젝트를 기록합니다. 스크립트가 생성한 오브젝트도 저장 가능한 항목이면 포함됩니다. |
| [프리팹 편집](Properties.md#프리팹-편집) 중 | `Type`이 `NeoPrefab`인 문서의 `Root` 안에 열린 프리팹만 기록합니다. |

- 비교용 스냅샷에는 실행 취소 목록이나 VM 상태가 들어가지 않습니다. 씬의 주 Canvas 크기는 창 크기에 따라 차이가 생기지 않도록 1600×900으로 기록합니다. 실제 픽셀 크기는 PNG로 확인하세요.
- 출력 파일 이름과 확장자를 지정하세요. 한글과 공백을 사용할 수 있고 경로 전체를 큰따옴표로 감싸도 됩니다. 상대 경로는 실행 시 작업 폴더 기준입니다. 없는 상위 폴더는 생성하고, 파일 쓰기를 완료하면 같은 경로의 기존 파일을 교체합니다. 결과는 `.build` 같은 출력 폴더에 저장하세요. 현재 프로젝트의 `assets` 아래에 비ASCII 폴더명이나 파일명을 지정하면 [에셋 이름 규칙](ProjectSettings.md#경로와-등록부)에 따라 저장에 실패합니다.
- JSON은 해당 명령에서 저장을 마칩니다. 경로 누락, 폴더 생성 실패, 쓰기·교체 실패 시 배치가 종료 코드 `2`로 끝납니다. [로그와 오류 처리](#시나리오-오류와-종료-코드)에서 파일명과 행 번호를 확인하세요. 큰 씬은 비교할 틱에만 기록하세요.
- `screenshot scene <경로>`는 마지막으로 그린 Scene 이미지를 저장합니다. [방향 기즈모](Properties.md#scene-방향-기즈모)는 편집기 위에 그려져 이 이미지에 포함되지 않습니다. 기즈모까지 확인하려면 Scene 탭을 주 창에 표시한 후 `screenshot <경로>`로 창 전체를 저장하세요.
- `screenshot-game`은 표시 중인 게임 커서를 포함합니다. 커서만 켜거나 꺼도 배경과 UI 색은 유지됩니다. `--alpha`를 경로 앞에 넣으면 알파 채널도 저장합니다. `game-size 1280 720`으로 캡처 해상도를 지정하거나 `game-size auto`로 복원합니다. 가로 320~4096, 세로 240~2160 범위이며 UI Design에서는 설계 해상도가 우선입니다.

[실행 예제](../Examples/capture.txt)는 편집 중과 재생 중의 계층을 저장하고 같은 장면을 가상 마우스 사용 전후에 캡처합니다. [FirstGame](GettingStarted.md) 사본을 준비한 뒤 SDK 루트에서 실행하세요. `$game`은 실제 사본 경로로 바꿀 수 있습니다.

```powershell
$sdk = (Get-Location).Path
$game = Join-Path $HOME 'FirstGame'
Push-Location -LiteralPath $game -ErrorAction Stop
try {
    & "$sdk\NeoEditor.exe" --project "$game" --fixed-fps 60 --script "$sdk\Docs\Examples\capture.txt" | Out-Host
    if ($LASTEXITCODE) { throw "실행 실패 ($LASTEXITCODE)" }
    $scene = Get-Content -LiteralPath '.build\검증 결과\재생.json' -Raw -Encoding UTF8 | ConvertFrom-Json
    $scene.Childs | Select-Object Name, ObjType
} finally { Pop-Location }
```

### 편집 이력 명령

`history snapshot` 외에 다음 명령은 에디터의 편집 이력을 사용합니다. 변경은 메모리에 반영됩니다. Play를 멈추고 실행하고, 필요한 변경만 별도로 저장하세요.

| 명령 | 동작 |
| --- | --- |
| `history select <이름> [이름 ...]` | 현재 계층에서 각 이름과 처음 일치하는 항목을 선택합니다. 이름은 공백으로 구분하며 기존 선택을 교체합니다. |
| `history duplicate` / `history delete` | 선택한 계층을 복제하거나 삭제합니다. 프리팹 루트는 유지되며 주 카메라나 하늘을 포함하는 계층은 복제하지 않습니다. |
| `history undo` / `history redo` | 선택 변경을 포함해 직전 작업을 취소하거나 다시 실행합니다. 대상이 없으면 로그에 `unavailable`이 남습니다. |
| `history show` | History 창을 표시합니다. |
| `history check` | 복제·삭제·복원 과정을 시험하고 로그에 `PASS` 또는 `FAIL`을 남깁니다. 기존 편집 이력을 초기화하므로 FirstUI 같은 시험용 씬 사본에서만 사용하세요. |

## UI Design 편집 확인

프리팹을 열어 둔 상태에서 `ui save`는 [해당 프리팹](Properties.md#프리팹-편집)만 저장합니다. [계층 스냅샷](#계층-스냅샷과-화면-캡처)에도 프리팹 계층만 기록됩니다. `play`는 거부되므로 **Back to Scene**으로 돌아온 뒤 실행하세요.

복사한 [FirstUI](UI.md#에디터로-화면-구성하기)를 열 때 아래 내용을 `--script`로 실행하세요. 이 예제는 **씬 파일을 변경하고 저장**합니다. `ui move`는 설계 좌표의 이동량, `ui resize`는 새 너비와 높이입니다. `ui inspect`는 설계값 `design`과 해상도에 맞게 배치한 값 `layout`을 출력합니다.

```text
wait-real 0.35
ui on
wait-real 0.3
ui select Play
ui inspect
ui move 16 0
ui resize 392 78
ui undo
ui inspect
ui redo
wait-real 0.18
ui inspect
ui save
ui off
wait-real 0.4
quit
```

첫 실행의 `design`은 `0 292 440 78`에서 폭 변경을 취소하면 `16 292 440 78`, 다시 실행하면 `16 292 392 78`입니다. 다음에 열 때는 `ui move`부터 `ui save`까지 생략하고 첫 `ui inspect` 결과가 저장한 값과 같은지 확인하세요.

## 로그와 출력

- [프레임 통계](Usage.md#hud)는 에디터에서 재생 전에 `ui stats on`(자세히), `ui stats simple`(간단히), `ui stats off`(숨김)로 설정합니다. `ui stats log`는 통계가 보일 때 재생 중에도 사용할 수 있습니다. 실제 시간으로 약 1초간 렌더링해야 `[HudStats]`가 기록됩니다. 고정 시간 모드에서는 `ui stats log` 다음에 `step 1`, `wait-real 1.2`, `step 1`을 각 줄에 넣어 측정 시작과 종료 프레임을 확보하세요.
- `--script`는 UTF-8 명령 파일을 받습니다. [편집기](../Examples/play.txt)와 [PC 게임](../Examples/steps.txt) 시나리오를 참고하세요. 에디터 인자 `--screenshot-game <경로>`(게임 화면)와 `--screenshot <경로>`(에디터 창)는 시나리오가 끝나고 `--seconds` 또는 `--frames` 종료 조건에 도달하면 캡처합니다. 시나리오가 먼저 `quit`으로 끝나면 이 단계가 생략됩니다.
- 시나리오에서 직접 종료하려면 아래처럼 `quit` 앞에 `screenshot-game`을 넣으세요. 일반 시간으로 실행하는 예입니다. 출력 경로는 쓰기 가능한 위치로 바꾸세요.

```text
play
wait 0.8
screenshot-game C:/Temp/game.png
quit
```

- 고정 시간 모드에서도 사운드 재생은 실제 시간 기준입니다. `wait-real` 중에는 게임 틱과 사운드 진행이 다를 수 있습니다. 난수, 외부 응답, 저장 상태를 고정한 다음 좌표를 비교하세요.
- `NeoEditor.exe --export-script-api <기존 폴더>`는 프로젝트 없이 `neo3d_host.json`, `members.tsv`, `builtins.tsv`를 기록하고 종료합니다. 비어 있는 별도 검증 폴더를 사용하세요. 게임의 배치 명령 `script-schema <경로>`는 호스트 JSON만 씁니다.
