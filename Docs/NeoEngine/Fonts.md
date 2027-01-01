# 폰트 추가와 다국어 아틀라스

글꼴 원본과 표시할 문자 목록을 에디터가 읽어 **아틀라스 PNG와 글자 위치 JSON**을 만듭니다. 게임은 이 결과를 사용합니다. 내장 `system`은 영문으로 바로 시작하기에 좋습니다. 한글이나 한자를 쓰려면 필요한 문자를 넣은 프로젝트 폰트를 준비하세요.

## 한글 버튼을 만드는 가장 짧은 실습

1. [FirstUI 실행 안내](UI.md#실행과-확인)대로 SDK 밖에 복사합니다. 기존 예제를 덮어쓰지 않도록 실습용 사본을 쓰세요. SDK 루트에서 다음 명령으로 글꼴 원본을 사본에 준비합니다.

```powershell
$game = Join-Path $HOME 'FirstUI'
Copy-Item -LiteralPath .\D2Coding-Ver1.3.2.ttf -Destination "$game\fonts"
```

2. 프로젝트를 열고 Stop 상태에서 **Tools → Font Atlas Builder...**를 선택합니다. **Project font**를 선택하세요. `Glyph set`을 **Font set file**로 바꾼 뒤 위쪽의 `Font set file`에서 사본의 [fonts/harbor_ko.fontset.json](../Examples/FirstUI/fonts/harbor_ko.fontset.json)을 엽니다. 같은 폴더의 [ko.txt](../Examples/FirstUI/fonts/ko.txt)에 공백·숫자·영문·한글이 들어 있습니다.
3. `Output name`은 `harbor_ko`, `Font ID`는 `1`, 방식은 **SDF**, `Reference pixel height`는 `32`, `SDF distance range`는 `6`으로 지정하고 **Build SDF Font**를 누릅니다. 로그의 생성 문자 수와 누락 경고를 확인합니다.
4. `assets/project.json`의 `DefaultFont`가 `harbor_ko`인지 확인하고 다시 열어 Play를 누릅니다. 제목은 내장 글꼴로 유지되고 설명과 단추가 **마지막 등대를 밝혀 주세요 / 항해 시작 / 설정 / 종료**로 바뀝니다. [시작 스크립트](../Examples/FirstUI/assets/scripts/start.nc)가 기본 글꼴 이름을 확인해 문구를 바꿉니다. 번역은 게임 코드나 언어 파일에서 제공합니다.

**다른 글꼴 하나를 추가할 때**는 `Font file`에서 사용할 TTF·OTF를 고르고 `Glyph set`에서 ASCII, Latin-1, Korean + basic Unicode(32~55203) 또는 Custom range를 선택할 수 있습니다. 한글 전체 범위는 비어 있는 글자도 많이 요청합니다. 게임에 필요한 문자만 추리려면 위 JSON의 파일명과 문자 목록을 바꾸세요. 본문은 SDF부터 시작하고, 큰 제목의 모서리를 선명하게 만들 때는 MTSDF를 시험하세요. MTSDF는 최대 512자입니다.

## 등록과 위젯별 선택

빌더가 프로젝트 설정에 추가하는 항목입니다. 기존 프로젝트의 다른 설정과 `Fonts` 항목은 유지하세요.

```json
{
  "Fonts": [
    { "Id": 1, "Name": "harbor_ko", "Json": "media/harbor_ko.json", "Png": "media/harbor_ko.png" }
  ],
  "DefaultFont": "harbor_ko"
}
```

- `Id` 0은 `system` 전용입니다. 새 폰트마다 비어 있는 양의 ID와 서로 다른 영문·숫자·밑줄·하이픈 이름을 사용합니다. 기존 이름을 다시 구울 때는 같은 ID를 넣습니다. 등록된 경로에 덮어쓰므로 백업하고, 이미 로드한 글꼴을 교체했다면 에디터와 플레이어를 재시작하세요.
- `Name`은 씬과 스크립트가 사용하는 키입니다. 파일 경로는 `assets` 기준입니다. 첫 폰트를 추가한 뒤와 기본 폰트를 전환할 때 `DefaultFont`를 확인하세요. 프로젝트를 닫은 상태에서 설정을 수정합니다.
- 텍스트 위젯의 Properties에서 Font를 지정하거나 아래처럼 [UITextWidget](../API/NeoEngine.md#uitextwidget)의 속성을 사용합니다. 속성 변경은 언어가 바뀔 때만 해도 됩니다. 대소문자를 맞추세요. 등록되지 않은 키를 대입하면 스크립트 오류가 납니다.

```cpp
// FirstUI의 MainCamera 스크립트에서 harbor_ko를 등록한 뒤 사용합니다.
UIText notice = (this as GameCamera).Canvas.FindChildByRID(13) as UIText;
notice.Font = "harbor_ko";
notice.FontSize = 28;
notice.SetTextAlignment(UIAlignment.Center, UIAlignment.Center);
notice.Text = "항해 시작";
```

`Font = ""`는 프로젝트 기본값을 다시 적용합니다. `Font = "system"`은 내장 폰트를 선택합니다. `FontSize`는 설계 단위이며 1~255로 제한됩니다. 아틀라스를 굽는 기준 픽셀 높이와 화면에 그릴 크기를 각각 조절할 수 있습니다.

## 다국어 게임용 폰트 만들기

### 1. 글꼴과 문자 형태 정하기

새 FirstUI 사본의 [harbor_world.fontset.json](../Examples/FirstUI/fonts/harbor_world.fontset.json)을 엽니다. **다국어용 OTF 원본은 포함하지 않습니다.** 사용 가능한 글꼴 파일을 `fonts`에 넣어 아래 이름과 맞추거나 JSON의 `file`과 첫 문자열을 실제 파일명으로 바꾸세요. 파일 경로는 설정 파일의 위치가 기준입니다.

| 역할 | 예제 파일 | 선택 기준 |
| --- | --- | --- |
| 기본 | `NotoSansCJKkr-Medium.otf` | 한글과 별도 지정이 없는 문자 |
| 간체 | `NotoSansCJKsc-Medium.otf` | [sc.txt](../Examples/FirstUI/fonts/sc.txt)의 `灯塔` 등 |
| 번체 | `NotoSansCJKtc-Medium.otf` | [tc.txt](../Examples/FirstUI/fonts/tc.txt)의 `燈` 등 |
| 일본어 | `NotoSansCJKjp-Medium.otf` | [jp.txt](../Examples/FirstUI/fonts/jp.txt)의 `台` 등 |
| 보충 | `SourceSans3-Medium.otf` | 앞 글꼴에서 찾지 못한 문자를 보충합니다. 이 예제는 크기 배율 `scale`을 1.11로 지정합니다. |

최상위 `glyphs`는 실제로 요청할 모든 문자를 담은 [world.txt](../Examples/FirstUI/fonts/world.txt)입니다. 글꼴별 `glyphs`는 그중 해당 글꼴을 우선 사용할 부분집합입니다. **같은 코드포인트는 한 아틀라스에 한 모양만** 들어갑니다. `灯台`와 `灯塔`의 `灯`은 이 예제에서 모두 간체 모양입니다. 겹치는 글자의 우선순위를 먼저 정하고 나머지 목록에서 빼세요. 언어별 자형이 꼭 달라야 한다면 키와 ID를 나눠 구운 뒤 언어 변경 시 `Font`와 `Text`를 함께 바꿉니다.

### 2. 번역에서 필요한 문자 추리기

메뉴, 대사, 오류 문구, 씬의 초기 글자, 스크립트가 조합하는 숫자·기호·단위, 입력 가능한 이름을 모읍니다. JSON의 `\uXXXX`는 파싱한 뒤 실제 문자로, CSV는 따옴표를 해석한 뒤 표시할 열만 뽑습니다. 번역 누락 시 대신 표시하는 언어도 포함합니다. 텍스트가 분해형이라면 게임과 수집기에서 같은 정규화 방식을 사용하세요.

예를 들어 한국어·영어·일본어·중국어 간체와 번체·러시아어·유럽 언어를 지원하는 게임이라면 **출시 문구 → 입력 허용 문자 → 빈도순 추가 문자** 순으로 넣습니다. 게임에서 실제로 쓰는 문자를 먼저 보장합니다. 한글 완성형 전부와 모든 한자를 무조건 넣으면 페이지를 가득 채울 수 있습니다. 첫 실습은 제공된 `world.txt`로 바로 진행할 수 있습니다.

다음 PowerShell 예제는 매번 같은 입력에서 같은 순서로 목록을 만듭니다. `fonts/required.txt`는 필수 문자 원본입니다. 첫 실행에만 예제 목록을 복사합니다. 이후 번역이 바뀌면 이 파일을 갱신하세요. `fonts/strings`에 표시용으로 추출한 언어별 UTF-8 텍스트를 두면 함께 읽습니다. `extra.txt`에는 여유가 있을 때 넣을 글자를 자주 쓰는 순으로 둡니다.

```powershell
$dir = Join-Path $game 'fonts'
$required = Join-Path $dir 'required.txt'
if (!(Test-Path $required)) { Copy-Item "$dir\world.txt" $required }
$seen = [Collections.Generic.HashSet[char]]::new()
$out = [Text.StringBuilder]::new()
function Add-AtlasText([string]$path) {
    foreach ($ch in [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8).ToCharArray()) {
        if ([char]::IsSurrogate($ch)) { throw "BMP 밖 문자 발견: $path" }
        if ([int]$ch -ge 32 -and $seen.Add($ch)) { [void]$out.Append($ch) }
    }
}
Add-AtlasText $required
if (Test-Path "$dir\strings") {
    Get-ChildItem "$dir\strings" -File -Filter '*.txt' | Sort-Object Name |
        ForEach-Object { Add-AtlasText $_.FullName }
}
$utf8 = [Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText("$dir\must.txt", $out.ToString(), $utf8)
if (Test-Path "$dir\extra.txt") { Add-AtlasText "$dir\extra.txt" }
[IO.File]::WriteAllText("$dir\world.txt", $out.ToString(), $utf8)
```

문자 목록은 UTF-8 일반 텍스트입니다. 공백도 글자이므로 앞뒤 공백을 제거하지 마세요. 탭·줄바꿈은 글자로 넣지 않습니다. 현재 아틀라스에서는 BMP 범위에 맞추고 보조 평면 이모지 등은 이미지로 처리하세요. 필수 목록에 실제 이름 입력 범위를 포함하지 않으면 입력한 글자가 네모로 보일 수 있습니다.

### 3. 크기와 페이지를 정해 굽기

[예제 설정](../Examples/FirstUI/fonts/harbor_world.fontset.json)의 `pages`는 `{"count":2,"size":4096}`입니다. 앞쪽 글자부터 채우며 최대 두 장입니다. 실제로 한 장에 다 들어가면 한 장만 생성됩니다. `count`는 1~4, `size`는 256~8192 사이의 2의 거듭제곱입니다. 적은 문자로 시작할 때는 `pages`를 생략해 자동 크기를 사용할 수 있습니다. `lineMetrics`의 `ascent` 0.925, `descent` -0.22는 em 기준입니다. 위아래 간격과 악센트가 잘리는지 여러 줄로 확인하세요.

Font Atlas Builder에서 **Font set file**로 위 설정 파일을 선택하고 SDF 32, 거리 6, 이름 `harbor_world`로 굽습니다. 새 사본은 ID 1, 이미 `harbor_ko`를 등록한 사본은 빈 ID(예를 들어 2)를 사용하세요. 아래는 같은 작업을 자동화하는 방법입니다. **실습 중인 에디터를 먼저 닫고 SDK 루트에서 실행**합니다.

```powershell
$key = 'harbor_world'  # 한글 실습만 한다면 harbor_ko
$id = 1                # 이 사본에서 사용할 ID
$steps = Join-Path $game 'bake.txt'
[IO.File]::WriteAllLines($steps, [string[]]@(
    "font-build sdf $id $key 32 6 set `"$game\fonts\$key.fontset.json`"",
    "quit"
), [Text.UTF8Encoding]::new($false))
$editor = Start-Process .\NeoEditor.exe -ArgumentList "--project `"$game`" --script `"$steps`"" -PassThru -Wait
$log = Get-Content "$game\.build\editor\neoeditor.log" -Encoding UTF8
$log | Select-String 'font-build|did not fit|in no font'
if ($editor.ExitCode -ne 0 -or !($log -match 'font-build ok')) { throw '글꼴 생성 로그를 확인하세요.' }
```

[`font-build`](Automation.md#프로젝트-글꼴-생성)는 생성이 끝날 때까지 기다립니다. 실패하면 `--script`는 종료 코드 `2`로 끝납니다. 누락된 글자는 생성 결과와 로그에서 별도로 확인하세요. [한글 실습 시나리오](../Examples/build_font.txt)처럼 출력 이름은 ASCII로 지정하고 다국어 문자 목록은 설정 파일에서 참조합니다. 프로젝트의 `DefaultFont`를 `harbor_world`로 설정하면 Play 때 `등대　灯台　灯塔　燈塔　Beacon`이 보입니다. 예제는 짧은 문구로 혼합 표시를 확인합니다. 본문에 필요한 글자를 늘린 뒤에는 실제 번역과 줄바꿈도 확인하세요. `Services.Text.SetLineBreak("cjk")`로 한중일 줄바꿈을 선택할 수 있으며 기본 정책으로 돌아갈 때는 `"default"`를 사용합니다.

### 4. 누락 검사와 배포

**빌드가 성공해도** 글자가 빠질 수 있습니다. 위 2단계로 만든 `must.txt`와 결과 JSON을 비교해 필수 문자가 하나라도 빠지면 게임 빌드 전에 중단하세요.

```powershell
$atlas = Get-Content "$game\assets\media\$key.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$atlas.sources | Format-Table file, glyphs
$present = [Collections.Generic.HashSet[int]]::new()
foreach ($glyph in $atlas.glyphs) { [void]$present.Add([int]$glyph.c) }
$missing = @(foreach ($ch in [IO.File]::ReadAllText("$dir\must.txt").ToCharArray()) {
    if (!$present.Contains([int]$ch)) { 'U+{0:X4} {1}' -f [int]$ch,$ch }
})
if ($missing.Count) {
    $missing | Select-Object -First 30
    throw "필수 문자 $($missing.Count)개 누락"
}
"총 $($present.Count)자, 필수 문자 누락 없음"
```

| 증상 | 조치 |
| --- | --- |
| `characters did not fit` | 글자가 페이지를 넘었습니다. 필수 문자 우선순위, 선택 문자 수, 기준 픽셀 높이, 페이지 크기와 장수를 조절하세요. 대상 기기의 메모리와 최대 텍스처 크기를 확인하세요. |
| `characters are in no font` | 해당 코드포인트를 지원하는 글꼴을 추가하고 다시 굽습니다. `sources`의 글꼴별 채택 수와 `glyphs[].c`를 확인합니다. |
| 교체해도 예전 모양 | 같은 이름과 ID로 다시 굽고 에디터를 재시작합니다. 위젯에 고정한 `Font`가 기본값을 덮는지 확인합니다. |
| 일부 글자만 플레이어에서 사라짐 | 추가 페이지와 글꼴 셰이더가 번들에 들어갔는지 확인합니다. `glyphs[].p`는 페이지 번호이며 생략된 경우 첫 장입니다. |

프로젝트의 `assets/project.json`, `assets/media/<이름>.json`, `<이름>.png`와 추가 페이지 `<이름>_1.png` 등, 자동으로 생성된 `assets/media/shader/UI_SDF.shader`(또는 `UI_MTSDF.shader`), 갱신된 등록부를 함께 관리하세요. 다시 만들 때 필요한 원본과 목록은 `assets` 밖 `fonts`에 보관합니다. 글꼴별 사용 조건과 고지도 확인하세요. 번역이 바뀔 때마다 **문자 수집 → 생성 → 누락 검사 → PC·모바일 번들 확인**을 반복하세요.
