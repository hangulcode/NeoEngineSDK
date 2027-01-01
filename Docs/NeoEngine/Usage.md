# 스크립트 사용 예제와 실행 설정

[처음 읽기](../README.md) · [엔진 API](../API/NeoEngine.md) · [내장 API](../API/NeoCore.md)

아래 예제 파일은 각각 독립된 `.nc` 스크립트입니다. 화면 좌표와 프레임 제한은 실제 씬에서 확인하세요. `--check`는 코드를 실행하지 않습니다.

## 카메라 배경색

[FirstGame](../Examples/FirstGame/assets/main.nscene)을 열고 **MainCamera → Properties → Camera**에서 `UseBackgroundColor`를 켜고 `BackgroundColor` 옆 색상 칸을 클릭하세요. 자세한 표시 조건은 [오브젝트 속성 편집](Properties.md)을 확인하세요. 색을 바꾸면 `UseBackgroundColor`가 자동으로 켜집니다. Game 뷰에서 확인하고 씬을 저장하세요. 체크를 해제하면 마지막 색을 기억한 채 해당 뷰의 기본 배경으로 돌아갑니다. 기존 씬과 새 카메라는 기본적으로 체크가 꺼져 있습니다.

[스크립트 예제](../Examples/camera_background.nc)처럼 카메라에 한 번 지정하면 유지됩니다. 재생 중 스크립트가 지정한 값은 해당 실행에만 적용됩니다.

```cpp
GameCamera camera = Services.Scene.MainCamera;
if (camera != null) {
    camera.BackgroundColor = Vector4(0.2, 0.6, 0.8, 1);
    Services.Log("Background enabled=" .. camera.UseBackgroundColor);
}
```

- `GameCamera.BackgroundColor`는 읽고 쓸 수 있는 `Vector4`입니다. 순서는 sRGB의 빨강, 초록, 파랑과 알파이며 각 값은 0~1로 제한합니다. 속성 창의 0~255 값은 255로 나누면 됩니다. 저장된 색이 없으면 속성의 초기값은 `Vector4(0,0,0,1)`입니다.
- `camera.UseBackgroundColor = false;`로 끄고 `true`로 다시 켭니다. 지정할 때 자동으로 켜지므로 시작할 때 비활성 상태로 두려면 색을 먼저 지정하세요.
- 에디터 Game 뷰, Windows와 Android 플레이어에서 카메라가 화면을 지울 때 적용합니다. `GameRenderCamera`도 자체 렌더 타깃에 설정할 수 있습니다. 알파로 운영체제 창이 투명해지지는 않습니다. HDR의 노출과 톤 매핑에 따라 최종 색이 달라질 수 있습니다.
- 배경색은 그리기 전의 바탕색입니다. 하늘, 전체 화면 이미지나 [First2D의 배경 사각형](../Examples/First2D/assets/scripts/start.nc)이 그 위를 덮으면 보이지 않습니다. 단색은 카메라 설정만으로 충분합니다. 그라데이션이나 무늬가 필요할 때만 [배경 셰이더](../Examples/First2D/assets/shaders/backdrop.shader)를 사용하세요.

## Projection

### 월드 좌표 일괄 변환

주 카메라를 기준으로 여러 점을 한 번에 게임 화면 좌표로 변환합니다. [메서드 목록](../API/NeoEngine.md#scene)에서 `WorldToScreenBatch`를 찾으세요.

```cpp
int Services.Scene.WorldToScreenBatch(array<Vector3> worldPositions, array<Vector3> screenPositions, int count)
```

| 인자 | 방향 | 값과 조건 |
|---|---|---|
| `worldPositions` | 입력 | 월드 위치가 담긴 배열. 인덱스 0부터 읽습니다. |
| `screenPositions` | 출력 버퍼 | 미리 할당한 배열. `count`개를 덮어쓰며 나머지는 그대로 둡니다. 입력과 같은 배열을 써도 됩니다. 호출 시 `out`을 붙이지 않습니다. |
| `count` | 입력 | 변환할 점의 개수. 0 이상이며 두 배열의 길이 이하여야 합니다. |

반환값은 변환한 점의 개수입니다. 화면 밖의 점도 포함합니다. X와 Y는 게임 화면 왼쪽 위에서 오른쪽과 아래로 증가하는 픽셀 좌표입니다. Z는 카메라 앞쪽이 양수인 깊이입니다. 카메라 뒤의 점도 변환되므로 표시할 대상을 고를 때 깊이와 화면 범위를 함께 확인하세요.

배열이 `null`이거나 개수가 잘못되면 쓰기 전에 오류가 발생합니다. 두 배열이 유효하고 `count`가 0이면 카메라를 조회하지 않고 0을 반환합니다. 개수가 양수이면 주 카메라와 유효한 게임 화면 크기가 필요합니다.

[projection.nc](../Examples/projection.nc)는 점 두 개를 변환합니다. 매 프레임 호출할 때는 배열을 미리 만들어 재사용하세요.

```cpp
array<Vector3> world = array<Vector3>(2, Vector3(0.0, 0.0, 0.0));
array<Vector3> screen = array<Vector3>(2, Vector3(0.0, 0.0, 0.0));
world[1] = Vector3(1.0, 0.0, 0.0);
int written = Services.Scene.WorldToScreenBatch(world, screen, 2);
```

## FPS

### PC 게임의 최대 프레임 설정

[Render](../API/NeoEngine.md#render)의 `void Services.Render.SetFrameLimit(int fps)`는 PC 플레이어와 에디터 재생 중에 적용됩니다. 양수는 10~1000 FPS 범위로 제한하며 0 이하는 제한을 해제합니다. 에디터는 정지 시 설정을 해제합니다. 편집 화면의 갱신 주기는 바뀌지 않습니다.

`int Services.Render.GetFrameLimit()`은 설정한 제한값을 반환합니다. 실제로 측정한 FPS는 별도로 확인하세요. 수직 동기화는 독립 설정이며, 고정 시간 재생은 프레임 제한에 맞춰 기다리지 않습니다.

[fps.nc](../Examples/fps.nc)는 제한을 걸고 값을 읽은 다음 해제합니다. 60 FPS 제한을 유지하려면 마지막 호출을 생략하세요.

```cpp
Services.Render.SetFrameLimit(60);
int fps = Services.Render.GetFrameLimit();
Services.Render.SetFrameLimit(0);
```

## HUD

Windows에서 게임 화면을 선택하고 `Shift+F1`을 누르면 자세히 보기(14줄), 간단히 보기(3줄), 숨김 순으로 전환합니다. 에디터의 게임 뷰 통계 버튼도 같은 순서입니다. PC 게임을 `/debughud`로 실행하면 자세히 보기로 시작합니다. 두 모드 모두 [JIT와 VSync](#vsync)를 표시하며 약 1초마다 갱신합니다. 글자 크기는 게임 UI 배율과 무관하게 렌더 타깃 기준 18px입니다. 작은 화면에서는 자세히 보기가 화면을 많이 가리므로 간단히 보기나 로그를 활용하세요.

| 항목 | 읽는 법 |
|---|---|
| `Draw` · `Batch` · `Tris` | 표본 프레임의 그리기 호출, 배치, 삼각형 수입니다. `M`은 메인, `S`는 그림자, `R`은 반사입니다. 전체 호출 수에는 UI와 다른 뷰도 들어갑니다. |
| `Objects` · `Tex` | 오브젝트와 텍스처의 개수입니다. |
| `Update` · `Render` | 직전 1초 구간의 스레드별 시간(ms)입니다. `Work`는 평균 작업, `Peak`는 최대 작업, `Wait`와 `W.Peak`는 상대 스레드를 기다린 평균·최대 시간입니다. 간단히 보기는 평균 / 최대와 괄호 안의 대기를 같은 기준으로 표시합니다. |
| `VM` · `Str` · `Buf` | 프로세스의 VM 메모리 풀 크기, 문자열 수, 버퍼 사용량입니다. 다음 줄은 Set·List·Map·Array의 개수입니다. |
| `In Obj` · `In Data` | 렌더 스레드로 전달한 프레임당 오브젝트 갱신 수와 데이터 크기입니다. 두 줄 모두 직전 1초의 최소 / 평균 / 최대 순서입니다. |
| `I/O/s` | 초당 파일 읽기(`R`)와 쓰기(`W`)의 용량이며 괄호는 초당 작업 횟수입니다. |
| `Open` · `Entry` · `Unzip` | 프로세스 시작 이후 누적한 파일 열기 횟수, 번들 항목 읽기 횟수, 압축 해제 용량과 소요 시간입니다. |
| `Buffer` · `View` | 에셋을 열 때 할당한 임시 버퍼와 복사 없이 매핑한 영역의 누적 용량입니다. 괄호는 누적 횟수입니다. 메모리가 해제되어도 이 두 누적 값은 줄어들지 않습니다. |
| `Sound` · `Play` · `Stop` | 현재 재생 수와 초당 재생·정지 호출 횟수입니다. |

이전 상세 화면의 직전 프레임 작업 시간은 평균으로 바뀌었습니다. 작업 시간에는 스레드 간 대기가 빠지고, 렌더 작업 시간에는 화면 교체와 프레임 제한 대기도 빠집니다. GPU 실행 시간은 이 표에서 측정하지 않습니다.

**추가 진단**이 필요하면 통계가 보일 때 `Ctrl+Shift+F1`을 누르고 약 1초 동안 화면을 유지하세요. `[HudStats]` 로그에 파일 입출력률, 누적 에셋 로딩, 렌더 스레드로 넘긴 프레임당 오브젝트 수와 바이트(최소/평균/최대), VM 컨테이너와 버퍼, 소리 재생·정지 횟수가 한 번 기록됩니다. 측정 중 요청은 하나로 묶고 화면을 숨기면 취소합니다. 그래픽 장치와 드라이버 정보는 시작 로그에서 확인합니다. PC 게임에서 로그 파일이 필요하면 실행할 때 `/log`를 함께 지정하세요.

## VSync

- `JIT ON`은 생성된 VM에서 JIT가 활성화된 상태입니다. VM이 없거나 프로젝트 설정 또는 초기화 실패로 JIT가 꺼져 있으면 `OFF`입니다. 실행 중 JIT 실패를 감지하면 `FAILED` 상태가 되며 재생을 중단합니다. [JIT 선택과 확인](#jit)을 참고하세요.
- `VSync ON`과 `OFF`는 현재 창에서 드라이버가 보고한 스왑 간격이 각각 양수와 0이라는 뜻입니다. 조회할 수 없으면 `N/A`입니다. 이 값만으로 모니터의 실제 표시 주기나 지연을 판단할 수는 없습니다.
- `void Services.Render.SetVSync(bool enabled)`는 PC 플레이어에서 다음 화면 교체 직전에 적용할 수직 동기화를 요청합니다. 기본값은 `false`입니다. `bool Services.Render.GetVSync()`는 마지막 요청값을 반환합니다.
- 에디터에서 `(Editor)`는 편집기 창의 상태를 뜻합니다. 게임이 재생 중이어도 요청값은 편집기 창의 동기화를 바꾸지 않습니다. 게임의 동기화 동작은 PC 빌드로 확인하세요. Android와 VR은 이 Windows 설정으로 제어하지 않습니다.

[요청값 확인 예제](../Examples/vsync.nc)를 실행한 뒤 HUD와 비교해 보세요.

```cpp
Services.Render.SetVSync(true);
Services.Log("VSync request " .. Services.Render.GetVSync());
```

## Update

### 매 프레임 호출할 함수 등록

현재 스크립트를 붙인 객체에 [GameObject.AddEvent](../API/NeoEngine.md#gameobject)로 콜백을 등록합니다. `"OnUpdate"`는 `fn(float)->void`를 요구하고 `dt`의 단위는 초입니다. `OnUpdate`라는 이름의 함수를 선언한 뒤에도 등록 호출이 필요합니다. [update.nc](../Examples/update.nc)는 콜백마다 게임 경과 시간을 누적합니다.

```cpp
float elapsed = 0.0;
this.AddEvent("OnUpdate", fn(float dt)->void {
    elapsed += dt;
});
```

## JIT

### 실행 모드 선택과 확인

| 대상 | 기본값 | 선택 방법 |
|---|---|---|
| NeoCore 콘솔 | OFF | `Tools\neocore.exe --jit on --stats --file Docs\NeoCore\Examples\lookup.nc` |
| Windows NeoEditor | OFF | `NeoEditor.exe --jit on`. 디버깅하려면 `--jit off`로 실행합니다. |
| Windows NeoPlayer | ON | 게임 실행 파일에 `--jit off /log`를 붙여 인터프리터로 실행하고 로그를 남깁니다. |
| Android 플레이어 | OFF | 현재 인터프리터로 실행합니다. |

에디터에서 재생을 중지한 뒤 **Project > Disable Script JIT**를 선택하면 `assets/project.json` 최상위의 `DisableScriptJit` 값이 `true`가 됩니다. 해당 프로젝트에서는 시작 인자 `--jit on`도 무시합니다. 에디터는 프로젝트를 다시 열고, PC 게임은 번들을 다시 빌드해야 반영됩니다. 프로젝트를 전환하면 원래 실행 인자와 새 프로젝트의 설정으로 다시 결정합니다.

에디터에서 실제로 JIT가 동작하면 스크립트 디버거가 비활성화됩니다. 실행 전 JIT 초기화에 실패해 인터프리터로 전환한 경우에는 디버깅할 수 있습니다. 실행 중 JIT 실패로 재생이 중지되면 `--jit off`로 에디터를 다시 시작하세요.

엔진 로그에서 `[Script] JIT on` 또는 `[Script] JIT off`를 확인합니다. `[ScriptCompile]`의 `totalMs`는 전체 준비 시간이고 `jitMs`는 최초 JIT 준비 시간입니다. `compileMs`는 그 외의 준비 시간입니다. 이미 준비한 코드를 재사용할 때도 `jitMs`가 0일 수 있습니다. 콘솔 `--stats`에서는 `prepare_ms`를 확인하세요.
