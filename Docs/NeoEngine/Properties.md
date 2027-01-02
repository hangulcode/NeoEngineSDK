# 오브젝트 속성 편집

Windows NeoEditor에서 **GameObjects**의 오브젝트를 선택하면 **Properties**에 현재 타입과 모드에 맞는 항목이 나타납니다. 씬을 저장하면 PC와 Android에서 같은 설정을 읽습니다. 에디터에서 보이는 항목을 바꿔도 스크립트의 상속 구조와 기존 씬 키는 유지됩니다.

## Scene 방향 기즈모

Windows NeoEditor의 **Scene** 탭 오른쪽 위에 편집용 카메라의 방향이 표시됩니다. 편집 중과 Play 중에 같은 방식으로 조작합니다. 게임 오브젝트의 위치·회전과 **Game** 탭의 카메라는 그대로 유지됩니다.

| 조작 | 동작 |
| --- | --- |
| 축 끝 클릭 | 빨강 X, 초록 Y, 파랑 Z 축에서 원점을 바라보는 방향으로 정렬합니다. X는 오른쪽, Y는 위쪽, Z는 정면입니다. 음의 축은 반대편입니다. |
| 중앙에 겹친 축 클릭 | 같은 축의 반대편으로 전환합니다. |
| 원 안에서 왼쪽 버튼으로 드래그 | 주시점을 중심으로 회전합니다. 정면에서 오른쪽이나 아래로 끌면 앞쪽 Z축도 오른쪽이나 아래로 움직입니다. 2D 정면 고정이 풀리며 직교 투영은 유지됩니다. |
| Scene 화면에서 오른쪽 버튼으로 드래그 | 3D에서는 기즈모와 같은 방향으로 더 천천히 회전합니다. 2D 정면 고정 중에는 화면을 평행 이동합니다. |
| 아래쪽 **Persp** / **Ortho** / **2D** 클릭 | 원근과 직교 투영을 전환합니다. 2D에서 누르면 원근으로 전환됩니다. |
| 옆의 되돌리기 화살표 클릭 | 첫 기즈모 조작 직전의 편집 시점과 투영 방식으로 돌아갑니다. 여러 축을 눌러도 처음 시점을 복원하며 한 번 쓰면 비활성화됩니다. |

예를 들어 **First3D**를 재생한 뒤 **Scene**에서 보석을 선택하고 Y를 눌러 위에서 살펴보세요. 중앙의 Y를 다시 누르면 아래에서 볼 수 있습니다. 되돌리기 화살표로 처음 보던 시점에 돌아갑니다.

기즈모에서 축을 선택하면 2D 정면 고정이 풀립니다. 다시 고정하려면 Scene 제목줄의 **2D Front view**를 누르세요. 창이 너무 작아 기즈모가 숨겨지면 Scene 패널을 넓히세요. 휠과 Shift+휠은 Scene의 확대·축소에 쓰이며, Scene과 Game의 화면이 옆으로 밀리지 않습니다.

## 오브젝트 만들기

씬 편집 중 **GameObjects → + Create**를 누르거나 계층에서 부모를 우클릭하세요. 선택한 오브젝트 아래에 추가됩니다. 최상위에 만들려면 씬 이름을 선택하세요. 생성 후 새 항목이 선택됩니다. Ctrl+Z와 Ctrl+Y로 생성 작업을 한 번에 취소하거나 다시 적용할 수 있습니다. Play와 파티클 편집 중에는 생성 메뉴가 잠깁니다. [프리팹 편집](#프리팹-편집)에서는 선택한 프리팹 내부에만 자식을 추가합니다.

| 메뉴 | 선택과 결과 |
| --- | --- |
| Empty Object | 자식이나 스크립트를 담는 빈 오브젝트입니다. |
| 3D → Model / Model Instance | 등록된 `.mdl` 경로를 고릅니다. 목록이 비어 있으면 모델을 먼저 가져오세요. 인스턴스는 아래 설명을 참고하세요. |
| 3D → Terrain / Particle | 오브젝트를 만든 뒤 Properties에서 지형이나 효과를 지정합니다. |
| 3D → Mesh Collider | 정적 모델을 선택하고 충돌용 메시를 별도 오브젝트로 만듭니다. |
| Camera / Light | Camera는 렌더 카메라입니다. 주 카메라가 없을 때는 Main Camera도 선택할 수 있습니다. |
| Environment / Interior | Sky, Planar Reflection 또는 Room, Portal, Interior Box를 추가합니다. 이미 Sky가 있으면 새 Sky 항목은 숨깁니다. 기본 하늘 텍스처 세트가 없는 씬에서는 스크립트로 여섯 면을 지정해야 합니다. |
| UI | Canvas, Panel, Image, Picture, Button, Text, Input, Check Box, Combo Box, Slider, Progress, Keyboard, Video를 지원합니다. |

메뉴로 만든 **Model Instance**에는 선택한 모델의 사본 하나가 로컬 원점에 있습니다. **InitialInstance**를 끄면 이 초기 묶음을 비웁니다. 스크립트로 대량 배치할 때는 이 옵션을 끄고 인스턴스 배열을 설정하세요. 기존 씬에 이 키가 없거나 `CreateModelInstance`로 직접 만들면 빈 묶음으로 시작합니다. 인스턴싱을 지원하는 [모델 셰이더](Shaders.md#스킨-모델과-인스턴스)가 필요합니다.

UI 오브젝트를 선택하면 UI 하위 메뉴만 표시됩니다. 첫 위젯을 만들 때 연결된 주 캔버스가 없으면 주 카메라와 캔버스 중 없는 것만 만들고 연결합니다. 기존 캔버스를 쓰려면 먼저 MainCamera의 Canvas에 연결하세요. 부모로 UI를 선택하면 그 아래에, 월드 오브젝트를 선택하면 주 캔버스에 추가합니다. [화면 배치와 입력 확인](UI.md#체크박스와-콤보박스)을 참고하세요.

## 프리팹 편집

프리팹(`.nprefab`)은 오브젝트 하나와 그 자식들을 저장한 에셋입니다. **Edit Prefab**은 원본 파일을 편집하고 **Instantiate Prefab**은 씬에 독립된 복사본을 놓습니다. 이미 배치한 복사본에는 이후 원본 변경이 자동으로 반영되지 않습니다.

1. 씬에서 저장할 부모를 우클릭하고 **Create Prefab...**을 선택합니다. 프로젝트의 `assets` 안에 `.nprefab`으로 저장합니다.
2. 재생을 멈추고 **Content Browser**에서 파일을 더블클릭하거나 우클릭한 뒤 **Edit Prefab**을 선택합니다. 왼쪽 계층 상단의 파일 경로로 편집 대상을 확인하세요.
3. **Properties**에서 값을 바꾸고 **+ Create**로 자식을 만듭니다. 자식은 Ctrl+D로 복제하거나 Delete로 지울 수 있습니다. 루트는 유지됩니다. UI 프리팹은 **UI Design**으로 배치할 수 있습니다. Ctrl+Z와 Ctrl+Y는 열린 프리팹 안에서만 동작합니다.
4. **Save**, 툴바의 저장 버튼, **File → Save Prefab** 또는 계층·속성 창에서 Ctrl+S를 쓰면 해당 프리팹만 저장합니다. 원래 씬에서 저장하지 않은 변경은 그대로 남습니다. 저장에 실패하면 파일의 쓰기 권한을 확인하고 다시 저장하세요.
5. **Back to Scene**을 누릅니다. 파일명 옆에 `*`가 있으면 **Save**로 저장하고 돌아가거나 **Discard**로 마지막 저장 이후 변경을 버릴 수 있습니다. **Cancel**은 편집을 계속합니다. Play, 씬·프로젝트 변경, 빌드, 다른 프리팹 배치는 씬으로 돌아온 뒤에 하세요.

주 카메라와 하늘은 씬에서 각각 하나만 유지합니다. Ctrl+D로 여러 항목을 함께 복제하면 주 카메라나 하늘이 포함된 계층은 건너뜁니다. 이미 같은 타입이 있는 씬에 해당 프리팹을 배치할 수도 없습니다.

**실습** — [FirstGame](GettingStarted.md) 사본에서 **+ Create → UI → Panel**을 만들고 패널을 `assets/menu.nprefab`으로 저장하세요. 파일을 더블클릭하고 패널 아래 **+ Create → UI → Button**을 추가해 저장한 뒤 씬으로 돌아갑니다. 기존 패널은 그대로입니다. 씬의 Canvas를 선택하고 `menu.nprefab`을 우클릭해 **Instantiate Prefab**을 선택하세요. 새 패널에만 버튼이 있습니다. 두 패널이 겹치면 새 패널의 위치를 옮기세요. 주 캔버스가 없는 씬에 UI 프리팹을 배치하면 캔버스도 함께 만들어집니다. 배치 결과를 유지하려면 씬을 따로 저장하세요.

## 기본 조작

- **+ Add Component**에서 필요한 재질, Physics, Trigger, Fixed Joint 등을 선택합니다. 메뉴는 입력란을 열고, 실제 대상이나 콜라이더를 선택할 때 설정이 적용됩니다. 빈 입력란은 다른 오브젝트를 선택하면 다시 숨겨집니다.
- **Advanced**에서 평소 감춰진 레이어, 계층 변환, UI 세부 효과와 지형 예산 등을 확인합니다. 모드에 따라 쓰지 않는 값은 모드를 되돌리면 다시 나타납니다.
- **Create Script**로 스크립트 슬롯을 추가합니다. 연결된 파일을 더블클릭하면 열립니다. 리소스 오른쪽에 **X**가 있는 경우 연결만 해제합니다. 파일은 유지됩니다.
- 오브젝트의 **Active**는 계층 전체에 영향을 줍니다. Light Enabled와 같은 전용 설정은 해당 기능만 바꿉니다. 부모의 위치·회전·크기가 자식에 영향을 줄 수 있어 자식이 있으면 변환을 표시합니다.

## 타입별 표시

| 선택 대상 | 편집할 내용 |
|---|---|
| GameObject, Custom | 변환, 스크립트. 스크립트 그리기용 재질과 충돌체는 필요할 때 추가합니다. |
| Model, ModelInstance | 모델, Color, 재질 교체. 재질을 비우면 모델 원래 재질로 돌아갑니다. 뼈대가 있거나 이미 켠 경우 EvaluateAllBones를 표시합니다. |
| MainCamera, Camera | 위치·회전, Projection, Near/Far, CullingMask, 배경, 연결된 Canvas. 렌더 카메라는 출력 크기도 표시합니다. |
| 방향광 | Follow Sky를 끄면 회전으로 방향을 정합니다. 켜면 하늘의 방향을 따릅니다. |
| 점광원 | 위치, 범위, 그림자. CastShadow를 켜면 PointShadowNear를 편집합니다. 프로젝트의 [그림자 설정](ProjectSettings.md)도 확인하세요. |
| 스포트라이트 | 위치·회전과 범위, 안쪽·바깥쪽 각도를 씁니다. 각도는 0 이상, 안쪽 ≤ 바깥쪽 < 90도입니다. |
| Sky, PlanarReflection | 하늘 모드에 해당하는 환경값을 표시합니다. 평면 반사는 WorldPlane과 마스크, 해상도(각 축 64~2048)를 사용합니다. |
| Terrain | 전용 Collision, Reflection, Detail을 켜면 각각 물리 관찰자·충돌 거리, 반사 폭, 밀도·거리가 나타납니다. 구역별 로딩 예산은 Advanced에 있습니다. |
| Particle | 변환, Effect와 Loop를 사용합니다. |
| Room, Portal, InteriorBox | Room은 상세 콘텐츠를 지정하면 로딩 옵션이 나옵니다. Portal은 방·문 연결과 시야·통과 여부, InteriorBox는 크기·색과 충돌체를 편집합니다. |

## 카메라와 캔버스

1. [FirstGame](../Examples/FirstGame/assets/main.nscene) 사본에서 MainCamera를 선택합니다. **Projection**을 Perspective에서 Orthographic으로 바꾸면 FOV 대신 Ortho Height가 나타납니다. 두 모드의 값을 별도로 기억합니다.
2. **UseBackgroundColor**를 켠 후 **BackgroundColor**를 편집합니다. 끄면 해당 뷰의 기본 배경으로 돌아갑니다. 스크립트에서 색을 대입하면 자동으로 켜집니다.
3. [FirstUI](../Examples/FirstUI/assets/main.nscene) 사본에서 MainCamera의 Canvas 목록을 열어 계층 경로로 대상을 확인합니다. None으로 해제할 수 있고 미연결 상태에서는 **+ Add Component → Canvas**로 다시 연결합니다. 저장되는 참조는 씬 내부의 ID입니다. 다른 타입을 가리키는 잘못된 참조는 경고를 남기고 해제합니다.

카메라 거리는 월드 단위이며 `0 < Near < Far`, `OrthoHeight > 0.001`, 각도는 `0 < FOV < 180`도입니다. 유한한 값만 사용하세요. 잘못된 편집값은 이전 값을 유지하고, 씬을 읽을 때는 잘못된 거리 쌍을 함께 되돌립니다. 스크립트가 범위를 벗어난 값을 대입하면 실행 오류가 납니다. Near를 현재 Far보다 멀리 옮길 때는 먼저 Far를 늘리세요.

## 물리

- Physics에서 콜라이더를 고르면 모양별 치수가 나타납니다. Cylinder는 반지름과 **Half Height**(전체 높이의 절반)를 월드 단위로 저장합니다. 최솟값은 각각 0.001입니다.
- Physics의 Material은 마찰·반발 프리셋입니다. 같은 계수로 다시 열면 프리셋을 유지합니다. 다른 계수를 직접 지정하면 Custom으로 바뀝니다. 이미 Custom으로 저장된 파일의 옛 이름은 추정하지 않습니다.
- Trigger는 물리 본체 없이도 추가할 수 있습니다. Fixed Joint는 양쪽에 콜라이더를 지정한 후 **+ Add Component → Fixed Joint**에서 대상을 선택합니다. 자기 자신은 선택할 수 없습니다. None으로 연결을 해제합니다.

## UI와 리소스

[FirstUI](UI.md) 사본에서 Title을 선택해 Text의 여러 줄 문구와 FontSize(1~255)를 편집합니다. Rect Transform을 접으면 아래 항목을 보기 쉽습니다. 여러 UI를 선택할 때만 Align / Grid가 나타납니다. 글자가 없는 버튼·패널에는 **+ Add Component → Text**, 글자 위젯에는 **Background**로 입력란을 열 수 있습니다. 상태색은 UseStateColors를 켜면 나타납니다. 글꼴 목록은 [프로젝트에 등록한 폰트](Fonts.md)에서 가져옵니다.

| 드롭할 속성 | 대상 |
|---|---|
| Model | `.mdl` |
| Material, TextMaterial | 해당 용도의 `.nmt` |
| Terrain의 Asset | `.nter` |
| Particle의 Effect | `.sfx` |
| Room의 DetailContent | `.nprefab` 또는 방 콘텐츠 형식의 `.json` |
| Video | `.mp4` |
| BoardTexture, BarTexture | 먼저 UI 재질을 지정한 후 해당 아틀라스의 항목을 목록에서 선택합니다. |

파일 형식이 맞지 않으면 기존 연결을 유지하고 로그에 경고합니다. 형식이 맞아도 재질 도메인과 실제 파일 내용이 대상에 맞아야 합니다.
