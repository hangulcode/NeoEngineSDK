# 스크립트 수명과 이벤트

[언어 문법](../NeoCore/Language.md) · [전체 멤버](../API/NeoEngine.md) · [사용 예](Usage.md)

- 한 씬에 붙은 같은 스크립트의 프로그램은 공유합니다. 각 오브젝트의 각 부착 슬롯에 실행 인스턴스가 생깁니다. 파일 전역 변수와 일시 중단 상태는 인스턴스마다 다릅니다.
- 씬 트리에서 부모부터 자식으로, 한 객체에서는 부착 순서대로 초기화합니다. 파일 최상위 코드에서 이벤트를 등록합니다. 함수 이름만 선언하면 호출되지 않습니다.
- `this`는 스크립트의 게임 오브젝트입니다. `Services`에서 씬, 입력, 저장, 사운드, 렌더 등 공통 기능을 찾습니다. `GameModelInstance`는 `GameModel`, `GameModel`은 `GameObject`의 멤버를 물려받습니다. UI도 선언 타입을 확인하고 캐스팅 결과가 null인지 검사합니다.
- `assets/scripts` 아래에서 `import`할 모듈을 관리하세요. 내장 모듈은 `import math;`처럼 가져옵니다. 엔진이 제공하는 전역을 사용하는 코드는 같은 버전의 호스트 스키마로 검사합니다.
- NeoEditor에서 `import`한 파일을 저장하면 해당 파일을 직접 또는 다른 모듈을 거쳐 가져온 스크립트가 다음 Play부터 변경된 코드를 사용합니다. 예를 들어 `start.nc`가 `shop.nc`를, `shop.nc`가 `price.nc`를 가져올 때 `price.nc`만 저장해도 됩니다. 재생 중에 저장한 경우 실행 중인 인스턴스는 유지되며 Stop 후 다시 Play하면 적용됩니다. JIT 설정과 관계없이 동작합니다.
- [빌드 전 컴파일 검사](Build.md#빌드-전-컴파일-검사)는 씬에 연결하지 않은 스크립트도 검사합니다.
- 콜백에서 만든 프리팹의 스크립트는 콜백이 끝난 뒤 안전한 갱신 시점에 시작합니다. 그전에 삭제된 프리팹은 건너뜁니다. `Destroy()`로 제거를 요청한 뒤에는 해당 객체를 재사용하지 마세요.
- 일반 컴파일 오류는 로그의 파일과 행을 확인하세요. `[ScriptCompile]`의 횟수와 준비 시간은 [JIT 안내](Usage.md#jit)에 있습니다. [에디터에서 실행](GettingStarted.md)한 뒤에도 확인합니다.

## 오브젝트 종류 이름

`GameObject Services.Scene.Create(GameObject parent, string name, string type)`에서 `parent`가 `null`이면 씬 루트에 붙습니다. `name`은 새 오브젝트의 이름이고 `type`은 아래의 문자열입니다. 대소문자를 구별합니다. 모르는 이름이나 `Scene`을 넘기면 오류가 납니다.

```cpp
GameObject group = Services.Scene.Create(null, "Group", "GameObject");
GameLight lamp = Services.Scene.Create(group, "Lamp", "Light") as GameLight;
```

| `type` 문자열 | 스크립트에서 받는 타입 또는 용도 |
| --- | --- |
| `GameObject`, `Custom` | `GameObject` |
| `Model`, `ModelInstance` | `GameModel`, `GameModelInstance`. 자산과 함께 만들려면 [CreateModel과 CreateModelInstance](Shaders.md#스킨-모델과-인스턴스)를 사용합니다. |
| `MainCamera`, `Camera` | `GameCamera`, `GameRenderCamera`. 이미 주 카메라가 있으면 기존 것을 사용하세요. |
| `Sky`, `Light`, `PlanarReflection` | `GameSky`, `GameLight`, `GamePlanarReflection` |
| `Terrain`, `Particle`, `Portal` | `GameTerrain`, `GameParticle`, `GamePortal`. 입자 파일로 시작할 때는 `CreateEffect`를 사용합니다. |
| `Room`, `InteriorBox` | 실내 공간용 `GameObject` |
| `UI_Canvas`, `UI_Panel`, `UI_Image`, `UI_Picture` | `UICanvas`, `UIPanel`, `UIImage`, `UIPicture` |
| `UI_Button`, `UI_Text`, `UI_Input` | `UIButton`, `UIText`, `UIInput` |
| `UI_CheckBox`, `UI_ComboBox` | [체크박스와 콤보박스](UI.md#체크박스와-콤보박스)의 `UICheckBox`, `UIComboBox` |
| `UI_Keyboard`, `UI_ProgressCtrl`, `UI_SliderCtrl`, `UI_Video` | `UIKeyboard`, `UIProgress`, `UISlider`, `UIVideo` |
| `UI_ListCtrl`, `UI_ScrollView`, `UI_VerticalScroll`, `UI_PopupListCtrl`, `UI_FrameWnd`, `UI_TabCtrl` | 공통 `UIWidget` 인터페이스 |

스크립트에서 UI를 직접 만들 때는 생성 후 캔버스 연결과 크기 설정이 필요합니다. [FirstUI와 스크립트로 버튼 만들기](UI.md)을 참고하세요.

## Events

`this.AddEvent("OnUpdate", callback);`처럼 이벤트 이름을 문자열 리터럴로 지정합니다. [예제](../Examples/update.nc)와 [선언한 타입별 콜백](../API/NeoEngine.md#gameobject)을 함께 확인하세요.

| 이벤트 | 전달값 및 발생 조건 |
|---|---|
| `OnUpdate` | 매 프레임 경과 시간 `float dt`를 초 단위로 전달합니다. |
| `OnSceneExit` / `OnSceneLoaded` | 씬을 비우기 직전 유지 객체와 자식에 종료를 알립니다. 로드 후에는 첫 업데이트 전에 새 객체와 유지 객체에 알립니다. |
| `OnButtonClickStart` / `OnButtonClick` | 버튼의 정수 RID를 전달합니다. |
| `OnValueChanged` | 사용자가 바꾼 값을 float로 전달합니다. 슬라이더는 값, 체크박스는 0 또는 1, 콤보박스는 0부터 시작하는 항목 번호입니다. |
| `OnPointerEnter` / `OnPointerLeave` / `OnClick` | UI 포인터 진입, 이탈, 클릭입니다. |
| `OnLinkClick` / `OnLinkHover` | 링크 ID를 문자열로 전달합니다. 위젯이 클릭을 받아야 합니다. |
| `OnTriggerEnter` / `OnTriggerStay` / `OnTriggerExit` | 겹치는 상대 객체를 전달합니다. [겹침 이벤트](Physics.md)가 필요합니다. |
| `OnCollisionEnter` / `OnCollisionStay` / `OnCollisionExit` | 막힘 접촉의 상대 객체입니다. 받는 쪽에서 충돌 이벤트를 활성화합니다. |
| `OnCollisionHit` | 접촉 시작 시 상대, 지점, 법선, 충격 속도 순서입니다. |
| `OnEffectFinished` | 파티클 재생이 끝났습니다. |
| `OnVideoReady` / `OnVideoEnded` / `OnVideoError` | 동영상 준비와 종료는 인자가 없고 실패 시 오류 문자열을 받습니다. |

## 스크립트 이벤트 자동 완성

`UISlider slider = this as UISlider;`로 변환한 뒤 `slider.AddEvent("`까지 입력하면 `OnValueChanged`와 상속된 이벤트 이름을 추천합니다. 후보를 선택하면 콜백 타입을 확인할 수 있습니다. 작은따옴표도 지원합니다. 기존 이벤트 이름 안에서 **Ctrl+Space**를 누르고 다른 이름을 고르면 따옴표와 뒤의 콜백은 유지됩니다.

등록 메서드와 변수의 선언 타입에 맞는 이벤트만 표시합니다. 일반 문자열이나 두 번째 인자에는 이벤트 목록이 뜨지 않습니다. 쓰기 전용 속성은 멤버 목록과 마우스 설명에서 `(write-only)`로 표시합니다.

## 스크립트 정의로 이동

NeoEditor에서 `.nc` 파일을 열고 함수, 변수, 구조체 필드 또는 열거형 항목에 커서를 놓은 뒤 **F12**를 누르면 선언한 이름이 선택됩니다. 다른 모듈의 선언도 찾아가며, 이미 열린 탭에서는 저장 전 편집 내용까지 반영합니다. `import`한 모듈 이름이나 별칭에서는 해당 파일의 첫 줄로 이동합니다.

스크립트에 선언이 없는 엔진 내장 API에서는 현재 위치를 유지하고 도구 모음에 `No script definition found`를 표시합니다.
