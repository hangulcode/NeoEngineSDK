# 오브젝트 속성 편집

Windows NeoEditor에서 **GameObjects**의 오브젝트를 선택하면 **Properties**에 현재 타입과 모드에 맞는 항목이 나타납니다. 씬을 저장하면 PC와 Android에서 같은 설정을 읽습니다. 에디터에서 보이는 항목을 바꿔도 스크립트의 상속 구조와 기존 씬 키는 유지됩니다.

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
