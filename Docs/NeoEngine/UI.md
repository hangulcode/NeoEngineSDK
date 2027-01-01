# UI와 입력

[FirstUI](../Examples/FirstUI/assets/main.nscene)는 항구 메뉴에서 출항해 배의 상태와 항해일지를 확인하는 예제입니다. **기본 실행에는 별도 폰트나 그림이 필요 없습니다.** 한글 버튼과 여러 언어가 섞인 자막을 만들려면 [폰트 추가와 다국어 아틀라스](Fonts.md)를 이어서 따라 하세요.

## 실행과 확인

SDK 루트에서 Windows PowerShell을 열어 쓰기 가능한 새 폴더에 예제 전체를 복사합니다. `fonts` 폴더와 `assets/_n3d.info`도 유지하세요.

```powershell
$game = Join-Path $HOME 'FirstUI'
if (Test-Path -LiteralPath $game) { throw '실습할 새 폴더를 선택하세요.' }
Copy-Item -LiteralPath .\Docs\Examples\FirstUI -Destination $game -Recurse
.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check "$game\assets\scripts\start.nc"
.\NeoEditor.exe --project "$game"
```

Play를 누르면 `FirstUI ready font=system`이 기록됩니다. [시작 스크립트](../Examples/FirstUI/assets/scripts/start.nc)는 `MainCamera`에 연결되어 있습니다.

| 해 볼 일 | 화면에서 확인할 것 | 구현 |
| --- | --- | --- |
| Settings에서 슬라이더를 끌고 Hull numbers를 누르기 | 음량 백분율과 ON/OFF가 바뀝니다. Cancel은 음량을 되돌리고 Apply는 두 값을 이번 실행에 적용합니다. | `UISlider.Value`, `ThumbColor`, `OnValueChanged(float)`, 버튼과 불리언 상태. 예제에는 음악과 저장 파일이 없습니다. |
| New voyage에서 이름을 입력하고 화살표 누르기 | 문양 세 가지가 순환합니다. Set sail을 누르면 이름과 문양이 왼쪽 위에 나타납니다. 빈 이름은 Marin으로 처리합니다. | `UIInput.Text`, `UIPicture.Picture`, `OnClick` |
| Take damage와 Repair 누르기 | 내구도가 25씩 변하고 0~100에 머뭅니다. 숫자를 꺼도 막대는 바뀝니다. | `UIProgress.Value`에 0~1을 대입합니다. |
| Ship log를 열어 Cargo와 Routes 탭 전환 후 Next 누르기 | 분류마다 2쪽입니다. 탭을 바꾸면 첫 쪽으로 돌아갑니다. | `list<string>`의 시작 인덱스만 바꾸고 기존 글자 3행을 재사용합니다. |
| Main menu → Quit game → Cancel | 확인 창 뒤의 메뉴는 클릭되지 않습니다. Quit을 선택하면 플레이를 종료합니다. | 전체 화면 패널, `Active`, `PassClick`, `Services.Exit()` |

탭, 페이지 이동, ON/OFF는 기본 버튼과 글자를 조합한 예입니다. 독립 위젯은 [체크박스와 콤보박스](#체크박스와-콤보박스)를 사용하세요. 지원 범위는 [종류 이름 표](Scripting.md#오브젝트-종류-이름)에서 확인하세요.

저장하고 에디터를 닫은 뒤 `.\NeoEditor.exe --project "$game" --build pc | Out-Host`로 빌드합니다. 위 폴더를 그대로 사용했다면 `$game\.build\pc\FirstUI.exe`를 실행합니다. 다른 이름으로 복사했다면 해당 프로젝트 이름의 실행 파일을 사용합니다.

## 에디터로 화면 구성하기

[예제 자산 이용 조건](../../README.md#예제로-게임을-만들-때)을 확인하고 복사한 FirstUI 프로젝트에서 연습하세요. 재생을 멈추고 툴바의 **UI Design**을 켜면 화면에서 **New voyage** 버튼을 직접 움직일 수 있습니다. 가운데를 드래그해 이동하고 오른쪽 가운데 손잡이를 당겨 폭을 바꿉니다. **Snap**이 켜져 있으면 설정한 간격에 맞춰 움직입니다. 가운데 피벗에서는 한쪽 끝만 당기면 중심 좌표도 움직입니다.

실행 취소와 다시 실행으로 폭이 돌아오는지 확인한 다음 씬을 저장하세요. 다시 열어 **Rect Transform**의 위치와 크기를 확인합니다. UI Design을 끄고 재생한 뒤 옮긴 버튼을 눌러 프로필 화면이 열리면 입력도 정상입니다. [시나리오로 저장값을 확인하는 방법](Automation.md#ui-design-편집-확인)도 있습니다.

1. Stop 상태에서 **Tools → UI Design**을 켭니다. `Canvas → MainMenu → Play`를 선택해 Properties에서 문구와 크기를 바꾸고 씬을 저장합니다. UI Design을 끄고 재생하세요. 설정 창과 항해일지는 재생할 때 스크립트가 만듭니다.
2. [씬 파일](../Examples/FirstUI/assets/main.nscene)의 `MainCamera.Canvas`는 `UI_Canvas.SerializeID`와 같은 10입니다. `Overlay`를 켠 캔버스의 설계 크기는 1600×900입니다. 자식 위젯의 `ScaleType` 2는 가로와 세로 중 작은 배율을 씁니다.
3. 버튼을 복제하면 새 `RID`를 부여하고 스크립트에 연결합니다. `FindChildByRID`가 찾는 값은 위젯의 리소스 ID입니다. 예제에서 Play, Audio, Exit는 101, 102, 103입니다. `SerializeID`는 오브젝트 연결에 쓰입니다.
4. 배경과 문양에는 [UI 재질](../Examples/FirstUI/assets/materials/harbor.nmt)과 [이미지 셰이더](../Examples/FirstUI/assets/shaders/ui.shader)를 씁니다. `domain`은 `ui`, 블렌드는 `alpha`, 깊이 검사와 쓰기는 꺼 둡니다. 프로젝트에 `Unlit_Color_Texture_Gray`가 있으면 그 셰이더를 우선하고, 없으면 내장 UI 셰이더를 사용합니다. 셰이더를 수정하려면 `StarterShaders/ui.shader`를 `assets/shaders`로 복사하세요. 그림을 바꿀 때는 `textures/sail.png`처럼 `assets` 기준 경로를 씁니다.

## 스크립트만으로 버튼 만들기

빈 [FirstGame](../Examples/FirstGame/assets/project.json) 사본에서 주 카메라의 스크립트를 [버튼 예제](../Examples/first_button.nc)로 교체하고 Play를 누르세요. 화면 가운데에 버튼이 나타납니다. 이미 캔버스가 있는 씬에서는 기존 `(this as GameCamera).Canvas`를 재사용하세요.

```cpp
UICanvas ui = Services.Scene.Create(null,"Canvas","UI_Canvas") as UICanvas;
(this as GameCamera).Canvas = ui;
UIButton go = Services.Scene.Create(ui,"Start","UI_Button") as UIButton;
Vector2 center = Vector2(0.5,0.5);
go.SetUILayout(Vector4(0,0,380,80), center, center, center);
go.FontSize = 35;
go.SetTextAlignment(UIAlignment.Center, UIAlignment.Center);
go.Text = "Start";
go.FillColor = Vector4(0.1,0.7,0.7,1);
go.AddEvent("OnClick", fn()->void { Services.Log("Start clicked"); });
```

`SetUILayout(rect, anchorMin, anchorMax, pivot)`의 `rect`는 설계 단위의 x, y, 폭, 높이입니다. 앵커와 피벗은 좌상단 (0,0)에서 우하단 (1,1)까지입니다. 두 앵커가 같으면 고정 크기이고 다르면 부모에서 두 앵커가 차지하는 크기에 폭과 높이를 더합니다. 전체 화면 가림막은 `Vector4(0,0,0,0)`, `Vector2(0,0)`, `Vector2(1,1)`, `Vector2(0,0)`을 차례로 넘깁니다. 비정상 수치, 역전된 앵커, 범위를 벗어난 피벗은 스크립트 오류입니다. 레이아웃 적용 뒤의 실제 크기는 `UIScreenRect`로 확인합니다.

## 입력과 이벤트

장식에 `PassClick = true`를 주면 그 위젯과 자식 전체가 포인터 검사에서 빠집니다. 버튼의 부모에는 주지 마세요. 모달 창은 맨 뒤에 추가한 가림막 안에 두고 `PassClick = false`로 유지합니다. 게임에서 키나 마우스를 별도로 폴링한다면 창을 연 동안 월드 조작을 중단하세요. 포인터 위치에서의 UI 여부는 `Services.Input.GetPointerUI()`가 null인지 확인합니다.

화면에 붙이는 컨트롤은 [UIElement](../API/NeoEngine.md#uielement) 아래에서 찾습니다. [UICanvas](../API/NeoEngine.md#uicanvas)와 [UIWidget](../API/NeoEngine.md#uiwidget)은 서로 다른 자식 타입입니다. 글자 기반 위젯은 [UITextWidget](../API/NeoEngine.md#uitextwidget)의 멤버를 상속합니다. [폰트 설정](Fonts.md)에 표시할 글자를 포함하세요.

- `FindChildByRID`는 UI 리소스 ID로 자식을 찾습니다. 결과가 null일 수 있습니다. [클릭 예제](../Examples/click.nc)처럼 위젯이 있을 때 초기화 코드에서 콜백을 한 번 등록하세요.
- `OnClick`의 콜백은 인자가 없습니다. `OnButtonClick`은 정수 RID를 전달합니다. [이벤트별 표](Scripting.md#events)를 참고하세요.
- `[link=id]`가 들어간 리치 텍스트의 링크 클릭은 `OnLinkClick`에서 문자열 ID로 받습니다. 위젯의 `PassClick` 설정을 확인하세요. 링크 클릭은 일반 클릭보다 먼저 전달됩니다.
- [입력](../API/NeoEngine.md#input)은 [키 열거형](../API/Symbols.md#keycode)에서 키 이름과 대소문자를 확인하세요. 화면에 표시할 월드 위치는 [카메라 좌표 변환](Usage.md#projection)을 사용합니다.

단순한 화면 안내 글자만 필요하면 [First2D 씬](../Examples/First2D/assets/main.nscene)의 캔버스와 `UI_Text`를 참고하세요.

## 체크박스와 콤보박스

1. 빈 FirstGame 사본에서 [오브젝트 만들기](Properties.md#오브젝트-만들기)의 **+ Create → UI → Check Box**를 선택합니다. 새 Canvas와 주 카메라 연결이 자동으로 생깁니다.
2. Properties에서 Text에 `Music`을 쓰고 **Checked**로 시작 상태를 설정합니다. 같은 계층에 콤보박스를 두려면 **Canvas**를 다시 선택한 뒤 **+ Create → UI → Combo Box**를 누르세요.
3. **Options**에 한 줄에 하나씩 Low, Medium, High를 입력합니다. **SelectedIndex**를 1로 설정하면 Medium이 보입니다. UI Design에서 배치를 조정하고 씬을 저장한 뒤 Play에서 직접 눌러 확인합니다. 목록은 화면 여유에 따라 위나 아래에 열립니다. 항목이 많으면 화살표 행으로 페이지를 이동합니다. 바깥을 누르면 선택을 유지하고 닫습니다.

| 스크립트 속성 | 동작 |
| --- | --- |
| `UICheckBox.Checked` | bool. 표시 문구는 상속한 `Text`를 사용합니다. |
| `UIComboBox.Options` | string. 줄바꿈으로 구분하며 빈 줄은 건너뜁니다. 처음 값을 넣으면 첫 항목을 고릅니다. 비우면 선택이 해제됩니다. |
| `SelectedIndex` | int. 첫 항목은 0, 선택 해제는 -1입니다. Options를 먼저 설정하세요. |
| `OptionCount`, `SelectedText` | 읽기 전용 항목 수와 선택 문구입니다. 선택하지 않으면 빈 문자열입니다. |

사용자 조작으로 값이 달라졌을 때 `OnValueChanged`가 한 번 호출됩니다. 인자는 float이며 체크박스는 꺼짐 0과 켜짐 1, 콤보박스는 선택한 항목 번호입니다. 스크립트에서 직접 값을 지정할 때는 호출되지 않습니다.

**스크립트로 처음부터 만드는 경우**에는 UI가 없는 별도 FirstGame 사본의 `assets/scripts/start.nc`를 [choices.nc](../Examples/choices.nc)로 교체합니다. Play에서 Music을 켜고 High를 선택하면 로그에 `Check changed`와 `High`가 나옵니다.

```cpp
UICanvas ui = Services.Scene.Create(null,"Canvas","UI_Canvas") as UICanvas;
(this as GameCamera).Canvas = ui;
Vector2 center = Vector2(0.5,0.5);
UICheckBox check = Services.Scene.Create(ui,"Toggle","UI_CheckBox") as UICheckBox;
check.SetUILayout(Vector4(0,-140,380,80), center, center, center);
check.FontSize = 32;
check.Text = "Music";
check.FillColor = Vector4(0.08,0.2,0.36,1);
check.Checked = false;
check.AddEvent("OnValueChanged", fn(float v)->void { if (check.Checked && v == 1) Services.Log("Check changed"); });
UIComboBox choice = Services.Scene.Create(ui,"Choice","UI_ComboBox") as UIComboBox;
choice.SetUILayout(Vector4(0,-20,380,80), center, center, center);
choice.FillColor = Vector4(0.1,0.3,0.45,1);
choice.Options = "Low\nMedium\nHigh";
choice.SelectedIndex = 1;
choice.AddEvent("OnValueChanged", fn(float v)->void { Services.Log(choice.SelectedText); });
if (choice.SelectedIndex == 1 && choice.OptionCount == 3) Services.Log("Choice ready");
```
