# 셰이더와 재질

[첫 프로젝트](GettingStarted.md)의 카메라에 실제로 보이는 물체를 추가해 봅니다. 세 예제에는 필요한 씬, 스크립트, 재질과 셰이더가 모두 들어 있습니다. 엔진 소스나 다른 게임의 자산이 필요하지 않습니다.

## 예제 실행

SDK 루트에서 Windows PowerShell을 열고 아래 명령을 실행하세요. 첫 줄의 `First2D`를 `First3D` 또는 `FirstModels`로 바꾸면 다른 예제도 실행할 수 있습니다.

```powershell
$name = 'First2D'
$game = Join-Path $HOME $name
if (Test-Path -LiteralPath $game) { throw '새 프로젝트 경로를 지정하세요.' }
Copy-Item -LiteralPath ".\Docs\Examples\$name" -Destination $game -Recurse
.\NeoEditor.exe
```

복사한 프로젝트 폴더(`assets`의 상위 폴더)를 열고 **Play**를 누릅니다. 게임 화면에 키보드 포커스를 둡니다.

| 예제 | 화면과 조작 | 먼저 읽을 파일 |
| --- | --- | --- |
| First2D | 나침반이 위아래로 움직입니다. ←, →로 돌려 보세요. 투명한 모서리에는 배경이 보입니다. | [사각형 그리기](../Examples/First2D/assets/scripts/start.nc) · [나침반 재질](../Examples/First2D/assets/materials/compass.nmt) · [PNG](../Examples/First2D/assets/textures/compass.png) |
| First3D | 방향광을 받는 보석이 회전합니다. 스페이스 또는 보석 위에서 마우스 왼쪽 버튼을 누르면 주황색, 놓으면 파란색으로 돌아옵니다. | [빛과 모델 만들기](../Examples/First3D/assets/scripts/start.nc) · [모델](../Examples/First3D/assets/models/crystal.mdl) · [재질](../Examples/First3D/assets/materials/crystal.nmt) |
| FirstModels | 중앙의 황금 나비와 양쪽 사본이 서로 다른 속도로 날갯짓합니다. 스페이스바를 누르면 [색이 바뀝니다](#모델-색상). | [스크립트](../Examples/FirstModels/assets/scripts/start.nc) · [스킨 모델과 인스턴스](#스킨-모델과-인스턴스) |

게임으로 발전시킬 때는 [프로젝트 설정](ProjectSettings.md)에서 `ProjectId`를 바꾸세요. 단색 배경은 [카메라 배경색](Usage.md#카메라-배경색)만 지정하면 됩니다. First2D와 First3D의 `backdrop.shader`와 `backdrop.nmt`는 동일한 배경입니다. 한 프로젝트에 합칠 때는 한 벌만 사용하세요.

## 기본 셰이더 세트

SDK의 `StarterShaders`에는 바로 사용할 수 있는 셰이더 9개가 있습니다. 예제 프로젝트에는 각자 필요한 파일이 이미 들어 있습니다. **처음 만든 프로젝트**라면 에디터를 닫고 SDK 루트에서 아래 명령을 실행하세요. 게임 폴더는 앞에서 만든 `$game` 또는 별도의 새 프로젝트를 지정합니다.

```powershell
$assets = Join-Path $game 'assets'
if (!(Test-Path -LiteralPath "$assets\project.json")) { throw '게임 폴더를 확인하세요.' }
$dest = Join-Path $assets 'shaders\starter'
if ((Test-Path -LiteralPath $dest) -or (Get-ChildItem -LiteralPath $assets -File -Recurse -Filter *.shader)) {
    throw '기존 프로젝트는 아래 표에서 필요한 파일과 @name을 확인하세요.'
}
New-Item -ItemType Directory -Path $dest -ErrorAction Stop | Out-Null
Copy-Item -Path .\StarterShaders\*.shader -Destination $dest -ErrorAction Stop
```

기존 프로젝트는 **필요한 파일만** `assets/shaders` 아래로 복사하세요. 기존 셰이더의 `@name`이 같으면 파일 이름이 달라도 중복됩니다. 편집기에서 다시 열어 등록한 뒤 [자산 등록부](ProjectSettings.md)도 함께 보관합니다. 번들에 들어갈 셰이더는 게임 자산에서 읽으므로 SDK의 원본을 바꿔도 이전에 복사한 프로젝트는 그대로 유지됩니다.

| SDK 파일 | `@name` | 사용처 |
| --- | --- | --- |
| [solid.shader](../Examples/First2D/assets/shaders/solid.shader) | `Standard_Unlit_Color` | 정점 색 사각형 |
| [sprite.shader](../Examples/First2D/assets/shaders/sprite.shader) | `Standard_Unlit_Texture` | 텍스처와 정점 색 |
| [ui.shader](../Examples/First2D/assets/shaders/ui.shader) | `Unlit_Color_Texture_Gray` | UI 이미지와 회색조 표시 |
| [static.shader](../Examples/FirstModels/assets/shaders/static.shader) | `Standard_Static_Scene` | 일반 정적 모델 |
| [static_instanced.shader](../Examples/FirstModels/assets/shaders/static_instanced.shader) | `Standard_Static_Instanced` | 정적 모델 인스턴스 |
| [skin.shader](../Examples/FirstModels/assets/shaders/skin.shader) | `Standard_Skinned_Shadow` | 본 애니메이션이 있는 모델 |
| [skin_instanced.shader](../Examples/FirstModels/assets/shaders/skin_instanced.shader) | `Standard_Skinned_Instanced` | 각각 다른 시각과 속도로 재생하는 스킨 인스턴스 |
| [particle.shader](../Examples/FirstModels/assets/shaders/particle.shader) | `FX_Particle_V2` | 버전 2 입자 효과 |
| [skybox.shader](../Examples/First3D/assets/shaders/skybox.shader) | `Standard_Skybox` | 여섯 면의 큐브맵과 전환 |

기본 세트는 자산의 종류에 맞게 선택하는 출발점입니다. `Example_Backdrop`, `Example_Studio`, `Example_Crystal`은 해당 예제에서만 쓰는 셰이더입니다. 예제 자체의 화면을 재현하려면 그 프로젝트를 통째로 복사하세요.

## 파일을 연결하는 법

1. `assets/shaders/sprite.shader`의 `@name: Standard_Unlit_Texture`가 프로젝트에서 사용할 **셰이더 이름**입니다. 이름은 프로젝트 안에서 고유하게 정하고 대소문자를 맞춥니다.
2. `assets/materials/compass.nmt`의 `"shader": "Standard_Unlit_Texture"`가 이 이름을 찾습니다. `textures`에는 사용할 그림의 **경로**를 넣습니다.
3. 스크립트에서 `dial.SetMaterial("materials/compass.nmt")`로 재질을 지정합니다. 모델은 [crystal.mdl](../Examples/First3D/assets/models/crystal.mdl)처럼 `mesh`에 [메시](../Examples/First3D/assets/models/crystal.nms) 경로를 넣고 `materials`에 부품 순서대로 재질 경로를 넣습니다.

경로는 `assets` 기준이며 소문자와 `/`를 사용합니다. 다른 프로젝트로 옮길 때는 필요한 파일을 폴더 구조에 맞춰 복사한 뒤 에디터에서 열어 자산을 등록하세요. 기존 프로젝트의 `_n3d.info`를 예제 것으로 덮어쓰면 원래 씬의 연결이 끊길 수 있습니다.

| 용도 | 셰이더 이름과 전체 소스 | 입력 |
| --- | --- | --- |
| 단색 사각형 | [Standard_Unlit_Color](../Examples/First2D/assets/shaders/solid.shader) | 위치, 정점 색 |
| 투명 PNG 사각형 | [Standard_Unlit_Texture](../Examples/First2D/assets/shaders/sprite.shader) | 위치, 정점 색, UV, 텍스처 한 장 |
| 화면 배경 | [Example_Backdrop](../Examples/First2D/assets/shaders/backdrop.shader) | 클립 공간의 좌표와 UV |
| 보석 | [Example_Crystal](../Examples/First3D/assets/shaders/crystal.shader) | 위치, 법선, 방향광, `Tint`와 `Rim` |

## 2D 사각형 그리기

[First2D 시작 스크립트](../Examples/First2D/assets/scripts/start.nc)는 주 카메라에 연결돼 있습니다. 직교 투영을 켜고 `OrthoHeight`를 6으로 정합니다. 카메라는 (0, 0, 5)에서 원점을 바라봅니다. 회전이 0이면 시선은 −Z입니다. [카메라 좌표](Rendering.md#좌표와-카메라)도 참고하세요.

### 빨간 사각형

First2D의 `scripts/start.nc`에서 `materials/compass.nmt`를 [materials/solid.nmt](../Examples/First2D/assets/materials/solid.nmt)로 바꾸고 `math.ColorARGB(1,1,1,1)`을 `math.ColorARGB(1,1,0,0)`으로 바꾸세요. 인자 순서는 알파, 빨강, 초록, 파랑입니다. 저장하고 다시 재생하면 같은 자리에 빨간 사각형이 나타납니다.

```cpp
GameObject dial = root.CreateGameObject("Compass");
dial.EnsureDynamicQuadBatch();
dial.SetMaterial("materials/solid.nmt");
dial.AddQuadColor(
    Vector3(-1.6,-1.6,0), Vector3(1.6,-1.6,0), Vector3(1.6,1.6,0), Vector3(-1.6,1.6,0),
    Vector2(0,1), Vector2(1,1), Vector2(1,0), Vector2(0,0),
    math.ColorARGB(1,1,0,0));
```

`AddQuadColor`는 꼭짓점 4개, 각 꼭짓점에 대응하는 UV 4개, 정수 색을 받고 추가 후의 사각형 수를 반환합니다. 이 예제는 처음에 한 번만 추가하고 매 프레임 위치와 회전만 갱신합니다. 매번 다시 추가하면 사각형이 누적됩니다.

### PNG와 투명도

원래의 나침반 재질과 흰색 정점 색을 복원하세요. 다음은 [compass.nmt](../Examples/First2D/assets/materials/compass.nmt)입니다.

```json
{
  "shader": "Standard_Unlit_Texture",
  "textures": ["textures/compass.png"],
  "blend": "alpha",
  "cull": "none",
  "depthTest": true,
  "depthWrite": false,
  "renderQueue": 200
}
```

[스프라이트 셰이더](../Examples/First2D/assets/shaders/sprite.shader)는 `@textures`에 `u_texture0: { type: "2d", usage: "albedo" }`를 선언합니다. 픽셀 단계에서 `uniform sampler2D u_texture0;`로 첫 번째 그림을 받아 `texture(u_texture0, uv) * tint`를 출력합니다. 흰색을 곱하면 그림의 색과 알파가 유지됩니다. 이 예제의 UV는 왼쪽 위 (0, 0), 오른쪽 아래 (1, 1)입니다.

## 셰이더 작성 순서

`.shader`는 UTF-8 텍스트입니다. 아래는 [단색 셰이더](../Examples/First2D/assets/shaders/solid.shader)의 전체 구성입니다. 새 셰이더로 복사할 때는 `@name`과 재질의 `shader` 값을 함께 바꾸세요.

```glsl
@name: Standard_Unlit_Color
@vertex_layout:
    Position
    Color
@textures:
@vertex
    IO(vec4 a_position);
    IO(vec4 a_color);
@pass main
    @@interface
        IO(vec4 tint);
    @@vertex_shader
        void main() {
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * M_Matrix * a_position;
            tint = a_color;
        }
    @@pixel_shader
        out vec4 outColor;
        void main() {
            outColor = tint;
        }
```

- `@vertex_layout`에 메시가 제공하는 정점 요소를 쓰고 `@vertex`에서 읽을 입력을 선언합니다. 위치는 `Position`과 `a_position`, 색은 `Color`와 `a_color`, UV는 `TexCoord`와 `a_texCoord`, 법선은 `Normal`과 `a_normal`입니다.
- `@textures`에는 텍스처 슬롯을 적습니다. 그림을 사용하지 않으면 예제처럼 비워 둡니다.
- `@pass main`은 본 화면을 그리는 패스입니다. `@@interface`의 `IO` 변수는 정점에서 픽셀로 보간됩니다.
- `@@vertex_shader`에서 `M_Matrix`로 로컬 좌표를 월드로 옮기고 `V_Matrix[VIEW_ID]`와 `P_Matrix[VIEW_ID]`로 카메라와 투영 변환을 적용합니다. `@@pixel_shader`가 최종 색을 씁니다. 엔진이 제공하는 행렬과 `VIEW_ID`를 중복 선언하지 마세요.

## 3D 조명과 재질 값

[First3D](../Examples/First3D/assets/scripts/start.nc)는 `Services.Scene.CreateLight(LightType.Directional)`로 방향광을 만들고 `LightFollowSky = false`로 설정한 뒤 방향, 색, 세기를 정합니다. [보석 셰이더](../Examples/First3D/assets/shaders/crystal.shader)는 `N_Matrix * a_normal`로 월드 법선을 구합니다. 픽셀에서 법선을 정규화한 후 `uInvLightNormal`과 내적하고 음수는 0으로 제한합니다. 여기에 `uLightColor`와 `uLightIntensity`를 곱하면 빛을 향할수록 밝아집니다. `uViewPos`는 월드 공간의 카메라 위치입니다.

[crystal.nmt](../Examples/First3D/assets/materials/crystal.nmt)의 `params`로 기본색과 가장자리 밝기를 정합니다.

```json
{
  "shader": "Example_Crystal",
  "cull": "back",
  "params": { "Tint": [0.025, 0.58, 0.95, 1.0], "Rim": 0.85 }
}
```

셰이더의 `@params: { Tint: 0, Rim: 4 }`에서 숫자의 단위는 **float 한 칸**입니다. 최대 16개의 `vec4`, 즉 0~63번 칸을 쓸 수 있습니다. 이 예제에서는 픽셀 단계에 `uniform vec4 u_materialParams[2];`를 선언합니다.

| 이름 | 사용하는 칸 | 셰이더에서 읽는 위치 |
| --- | --- | --- |
| `Tint` | 0~3 | `u_materialParams[0]`의 RGBA |
| `Rim` | 4 | `u_materialParams[1].x` |

`Rim`을 0으로 바꿔 재생하면 보석 테두리의 밝은 부분이 사라집니다. 실행 중에는 다음처럼 색을 바꿀 수 있습니다.

```cpp
bool changed = crystal.SetMaterialParamVector4("Tint", Vector4(1.0, 0.24, 0.045, 1.0));
```

이름이 일치하는 재질이 하나라도 값을 받으면 `true`입니다. 일치하지 않는 부품은 건너뜁니다. [시작 스크립트](../Examples/First3D/assets/scripts/start.nc)는 입력 상태가 바뀔 때만 값을 바꿉니다. 마우스를 누른 순간 `RaycastScreen`으로 카메라에서 광선을 쏘고 `Hit`와 `Object`를 확인합니다. [구형 충돌체](Physics.md)는 보석 중심에 둔 반지름 1.08의 근사 영역입니다. [GameObject API](../API/NeoEngine.md#gameobject)에서 인자와 반환값을 확인하세요.

### 재질 필드

| `.nmt`의 키 | 의미 |
| --- | --- |
| `shader`, `instancedShader` | 일반 그리기와 인스턴스 그리기의 `@name`입니다. 인스턴스 그리기에는 해당 정점 입력을 지원하는 셰이더가 필요합니다. |
| `textures` | 최대 4개의 텍스처 경로입니다. 배열 순서가 재질 슬롯 0~3에 대응합니다. |
| `params` | 셰이더에서 `@params`로 지정한 이름과 초기값입니다. |
| `cull` | `back`은 뒷면을, `front`는 앞면을 걸러냅니다. `none`은 양면을 그립니다. |
| `blend` | `opaque`, `alpha`, `premultiplied`, `additive`, `multiply` 중 하나입니다. 일반 투명 PNG에는 `alpha`를 사용합니다. |
| `depthTest`, `depthWrite` | 앞쪽 물체에 가려지는지 검사할지, 그린 깊이를 기록할지를 각각 지정합니다. |
| `renderQueue` | 0~255의 정수입니다. [부품별 그리기 순서](Rendering.md)와 깊이 설정을 함께 확인하세요. |

## 스킨 모델과 인스턴스

[FirstModels의 시작 스크립트](../Examples/FirstModels/assets/scripts/start.nc)를 실행합니다. 중앙의 황금 나비와 받침대는 `CreateModel`로 그립니다. 양쪽의 청록색·분홍색 나비와 받침대는 `CreateModelInstance`로 그립니다. 날갯짓의 시각과 속도가 달라야 합니다. 정상일 때 로그에 `FirstModels animation=true static=2 skin=2`가 나옵니다.

- [받침대](../Examples/FirstModels/assets/models/plinth.mdl)는 [정적 메시](../Examples/FirstModels/assets/models/plinth.nms)와 [정적 재질](../Examples/FirstModels/assets/materials/stone.nmt)을 사용합니다.
- [나비](../Examples/FirstModels/assets/models/wings.mdl)는 [스킨 메시](../Examples/FirstModels/assets/models/wings.nms), [본 계층](../Examples/FirstModels/assets/models/wings.nsk), [애니메이션](../Examples/FirstModels/assets/models/flutter.nan)과 [스킨 재질](../Examples/FirstModels/assets/materials/glass.nmt)을 연결합니다. `materials`가 객체이면 부품 이름으로 매핑하며 `"*"`가 기본 재질입니다.

같은 모델을 단독으로도, 여러 사본으로도 그리려면 한 `.nmt`에 두 이름을 모두 넣습니다. 다음은 양면 날개용 재질입니다.

```json
{
  "shader": "Standard_Skinned_Shadow",
  "instancedShader": "Standard_Skinned_Instanced",
  "cull": "none"
}
```

### 사본별 위치와 애니메이션

`GameModel.SetAnimation("Flutter", true)`는 단일 모델에서 클립을 반복 재생합니다. 인스턴스는 아래 두 API 중 하나에 **사본 전체**를 전달합니다. 두 함수 모두 `buffer`는 `array<float>`, `count`는 사본 수, `stride`는 사본당 숫자 개수, 마지막 `clip`은 생략 가능한 클립 이름입니다.

| [GameModelInstance](../API/NeoEngine.md#gamemodelinstance) 메서드 | 필수 값 순서 | 선택 값 순서 |
| --- | --- | --- |
| `UpdateModelInstances(buffer, count, stride, clip)` | `x, y, z, yaw, scale, color` | 7번째 시작 시각, 8번째 속도 |
| `UpdateModelInstancesQuat(buffer, count, stride, clip)` | `x, y, z, qx, qy, qz, qw, scale, color` | 10번째 시작 시각, 11번째 속도 |

위치는 월드 좌표, `yaw`는 라디안, 시작 시각은 초입니다. 배율은 양수, 색은 `math.ColorARGB`의 반환값, 쿼터니언은 단위 회전(기본값 `0,0,0,1`), 속도는 0 이상이며 1이 원속도입니다. 갱신된 수를 반환하므로 요청한 수와 비교하세요. 유효한 `stride`로 `count = 0`을 보내면 사본을 모두 제거합니다.

```cpp
GameModelInstance batch = root.CreateModelInstance("Pair", "models/wings.mdl");
array<float> poses = array<float>(16, 0.0);
for (int i in 0,2) {
    int k = 8 * i;
    poses[k] = -1.5 + 3.0 * i;
    poses[k + 4] = 0.8;
    poses[k + 5] = math.ColorARGB(1,1,1,1);
    poses[k + 6] = 0.4 * i;
    poses[k + 7] = 1.0;
}
int updated = batch.UpdateModelInstances(poses, 2, 8, "Flutter");
```

클립을 시작하거나 교체할 때 시작 시각을 적용합니다. 엔진이 본을 갱신하므로 사본의 배치나 재생 설정이 그대로라면 매 프레임 배열을 다시 보낼 필요가 없습니다. 바뀔 때도 기존 배열을 재사용하세요.

### 모델 색상

[FirstModels](../Examples/FirstModels/assets/scripts/start.nc)를 재생하고 게임 화면에서 스페이스바를 누르세요. 받침대는 즉시, 나비는 0.3초 동안 색이 바뀝니다. 놓으면 원래 색으로 돌아옵니다.

```cpp
// 앞에서 만든 모델에 한 번만 지정합니다.
stand.Color = Vector4(0.12, 1, 0.7, 1);
moth.TweenColorRGB(Vector3(0.12, 1, 0.7), 0.3);
```

- `GameModel.Color`는 0~1 RGBA 배율입니다. `Vector4(1,1,1,1)`이면 원래 색입니다. 텍스처가 있으면 텍스처 색에, 없으면 부품의 기본색에 곱합니다. 주황색 모델에 파란색을 곱하면 어두워질 수 있습니다. 원하는 색을 그대로 쓰려면 흰색 원본을 준비하세요. 조명도 최종 밝기에 영향을 줍니다.
- `GameModelInstance.Color`는 묶음 전체에 적용되며 사본별로 지정한 색도 함께 곱합니다. 일부 사본만 바꾸려면 위의 배열에 해당 사본의 색을 변경하고 다시 등록하세요.
- `TweenColorRGB`는 알파를 유지합니다. `TweenColor`는 알파까지 바꿉니다. 불투명 재질은 알파만 낮춰도 반투명으로 바뀌지 않습니다. 부드러운 투명도에는 블렌딩이 필요하며 컷아웃은 기준보다 낮은 알파의 픽셀을 버립니다.
- 색을 한 번 지정하면 유지됩니다. 이전 버전에서 텍스처 없는 부품에 무시되던 색도 적용됩니다. 재질이나 사본을 다시 등록할 필요가 없습니다.

### 모델 셰이더를 수정할 때

- 기본 모델 셰이더는 `u_texture0`의 색과 `u_meshColor`를 곱합니다. 엔진이 `u_meshColor`에 모델 색을 전달합니다. 텍스처가 없으면 흰색 텍스처를 연결하고 부품 색도 `u_meshColor`에 곱해 보냅니다. RGB는 선형 공간에서 곱합니다. 인스턴스 색은 셰이더에서 한 번 더 곱합니다. 직접 만든 셰이더에서도 `u_meshColor`를 사용해야 `Color`와 색 트윈이 보입니다. `Engine_Lighting`으로 방향광과 지역광을 계산합니다. 기본 세트에는 노멀 맵이나 금속성 재질 계산이 없습니다.
- `@pass main`과 `@pass shadow`에서 같은 정점 변환을 사용합니다. 컷아웃은 같은 UV와 불투명도로 검사합니다. 방향광 그림자를 쓸 때는 `Rendering.Shadow.DepthTexture`를 `true`로 설정하세요. 깊이 비교용 `u_texture3`은 엔진이 연결합니다. `@textures`에 재질 슬롯으로 등록하지 마세요.
- 스킨 입력은 `BlendWeight`와 `BlendIndex`입니다. 위치와 법선 모두 최대 네 본의 가중합을 사용하고, 이동은 위치에만 적용합니다. 일반 스킨의 `u_bonePalette`는 본당 `vec4` 세 개입니다. 한 드로우에 쓸 수 있는 본 수는 셰이더의 `jointLimit`과 기기 정점 유니폼 한도에 따라 달라집니다.
- 인스턴스의 `gl_InstanceID`는 현재 그리는 순서입니다. 바인딩 2의 `u_visibleSlots`에서 실제 슬롯을 찾은 다음 바인딩 1의 팔레트를 읽습니다. 정적 사본은 `vec4` 9개를 사용합니다. 0~2는 위치 변환 행, 3~5는 법선 행렬 열, 6은 색, 7~8은 추가 값입니다.
- 스킨 사본의 `u_boneCount`는 **앞의 세 블록을 이미 포함한 행렬 개수**입니다. 사본 간격은 `3 * u_boneCount`, 첫 본의 시작은 `slot * 3 * u_boneCount + 9`입니다. 간격에 9를 다시 더하면 두 번째 사본부터 깨집니다.

### 입자와 하늘

[반짝이는 먼지](../Examples/FirstModels/assets/effects/dust.sfx)는 `Version`이 2인 `.sfx` 파일입니다. `root.CreateEffect("effects/dust.sfx")`로 만들고 `PlayEffect()`로 시작합니다. 기본 셰이더는 빌보드, 늘임, 수평·수직 사각형과 리본의 위치를 계산합니다. 텍스처·색·강도·혼합을 지원하며 깊이 기반 소프트 입자, 왜곡, 침식은 별도 구현이 필요합니다.

`Sky`를 큐브맵 모드로 설정하고 크기가 같은 정사각형 그림 여섯 장을 지정하세요. [GameSky](../API/NeoEngine.md#gamesky)의 `SetSkyboxTextures` 인자 순서는 +X, −X, +Y, −Y, +Z, −Z입니다. `true`는 요청이 등록됐다는 뜻입니다. 에디터 로그에서 여섯 경로의 로드 결과도 확인하세요. 그라데이션 하늘의 돔·별 셰이더는 이 세트의 범위 밖입니다.

## 가져온 FBX가 안 보일 때

[FBX 가져오기](Animation.md#fbx-가져오기)가 생성한 `.nmt`에서 다음 이름을 확인하세요. 셰이더 이름이 기록돼 있어도 해당 `.shader` 파일은 프로젝트에 따로 있어야 합니다.

| 대상 | 일반 모델 | 인스턴스 |
| --- | --- | --- |
| 정적 | `Standard_Static_Scene` | `Standard_Static_Instanced` |
| 스킨 | `Standard_Skinned_Shadow` | `Standard_Skinned_Instanced` |

[기본 셰이더 세트](#기본-셰이더-세트)에서 해당 행에 있는 파일을 복사하세요. [FirstModels](../Examples/FirstModels/assets/scripts/start.nc)에서 가져온 모델을 시험하려면 `CreateModel`의 경로를 생성된 `.mdl`로 바꾸고 카메라 거리와 크기를 맞춥니다. 스킨 모델은 가져온 클립 이름으로 `SetAnimation`도 변경하세요. 애니메이션이 없는 모델에는 이 호출이 필요하지 않습니다.

## 확인 순서

1. **빈 화면**이라면 `.build/editor/neoeditor.log`에서 `shader '…' not found`와 셰이더 컴파일 오류를 찾으세요. `.nmt`의 `shader`와 `.shader`의 `@name`을 비교하세요. `SetMaterial`은 적용에 실패하면 `false`를 반환합니다.
2. **배경만 보이면** 카메라 앞에 물체가 있는지, 크기와 클리핑 범위가 맞는지 확인하세요. 진단할 때 `cull`을 `none`으로 바꿔 뒷면만 보이는 경우를 구분할 수 있습니다.
3. **그림의 색이 이상하면** PNG 경로, UV, 정점 색과 알파를 확인하세요. 단색 예제를 먼저 적용해 사각형의 위치를 확인한 뒤 텍스처를 연결하세요.
4. **빌드 결과**는 [PC 빌드](Build.md#windows) 후 직접 실행해 확인하세요. 스크립트 컴파일이 성공해도 실행 시점에 재질이나 셰이더가 누락될 수 있습니다. [캡처 명령](Automation.md#로그와-출력)으로 같은 장면을 비교할 수 있습니다.
