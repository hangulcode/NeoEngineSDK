# NeoEngine SDK

**NeoEngine은 설계, 코드 작성, 문서화와 테스트에 AI를 적극 활용해 개발한 게임 엔진입니다.** 게임 로직에는 정적 타입 스크립트 언어 [NeoCore](https://github.com/hangulcode/NeoCore)와 그 가상 머신(VM)을 사용합니다.

**개인과 기업 모두 NeoEngine으로 상업용 게임을 개발하고 판매할 수 있습니다.** 엔진 사용료·구독료·로열티가 없으며 매출, 개발 인원, 프로젝트 수에 제한이 없습니다. 자체 게임 소스를 공개할 의무가 없고 JRoot는 게임의 권리나 수익 지분을 요구하지 않습니다. 출시할 때는 [상업적 이용 및 배포 안내](Docs/CommercialUse.md)에 따라 고지 파일을 함께 제공하세요.

현재 이 저장소에서 바이너리 SDK를 공개하고 있으며, **NeoEngine도 향후 오픈소스로 공개할 예정입니다.** JRoot가 권리를 보유한 엔진 코드에는 [MIT 라이선스](LICENSE)가 적용됩니다. 지금 배포된 SDK로도 상업용 게임을 출시할 수 있습니다.

Windows x64에서 **NeoEditor**로 씬과 UI를 편집하고, 게임 오브젝트에 스크립트를 붙여 동작을 확인한 뒤 Windows 게임이나 Android ARM64용 테스트 APK를 만들 수 있습니다. 이 저장소에는 에디터, 플레이어, 번들 제작 도구, NeoCore 콘솔과 해당 버전의 API 문서 및 예제가 들어 있습니다.

[첫 프로젝트 실행](Docs/NeoEngine/GettingStarted.md) · [개발 안내](Docs/README.md) · [오브젝트 생성과 속성](Docs/NeoEngine/Properties.md) · [프리팹 편집](Docs/NeoEngine/Properties.md#프리팹-편집) · [입력 위젯](Docs/NeoEngine/UI.md#체크박스와-콤보박스) · [엔진 API](Docs/API/NeoEngine.md) · [NeoCore 내장 함수](Docs/API/NeoCore.md) · [AI 작업 안내](AGENTS.md) · [변경 기록](Docs/Changes.md)

## 씬과 스크립트는 어떻게 동작하나요?

[프로젝트 설정](Docs/NeoEngine/ProjectSettings.md)에서 시작 씬을 지정합니다. 씬은 카메라, 모델, 조명, UI 등의 오브젝트를 부모와 자식 관계로 구성합니다. 오브젝트에 붙인 `.nc` 스크립트는 `this`로 자신을 가리키고, `Services`를 통해 씬, 입력, 물리, 사운드 등 엔진 기능에 접근합니다.

예를 들어 [FirstGame의 시작 스크립트](Docs/Examples/FirstGame/assets/scripts/start.nc)는 아래와 같습니다.

```cpp
Services.Log("FirstGame ready");
int ticks = 0;
this.AddEvent("OnUpdate", fn(float dt)->void {
    ticks += 1;
    if (ticks == 3) Services.Log("FirstGame tick 3");
});
```

씬이 시작되면 첫 로그를 남기고 매 업데이트마다 호출할 함수를 등록합니다. 세 번째 업데이트에 두 번째 로그가 나옵니다. 같은 스크립트를 여러 오브젝트에 붙이면 컴파일된 프로그램은 공유하고, `ticks` 같은 변수는 각각 따로 유지합니다. [스크립트 실행 순서와 이벤트](Docs/NeoEngine/Scripting.md)에서 초기화 시점과 콜백 인자를 확인할 수 있습니다.

NeoCore는 컴파일할 때 타입과 함수 인자를 검사합니다. 에디터는 디버깅을 위해 기본적으로 JIT를 끄고, Windows 플레이어는 기본적으로 켭니다. 프로젝트에서 `DisableScriptJit`을 켜면 실행 인자보다 우선합니다. [JIT와 디버깅 설정](Docs/NeoEngine/Usage.md#jit)

## 주요 기능

| 분야 | 게임에서 할 수 있는 일 |
| --- | --- |
| [셰이더와 재질 실습](Docs/NeoEngine/Shaders.md) | `StarterShaders`의 기본 셰이더 9개로 그림과 모델을 표시합니다. [FirstModels](Docs/NeoEngine/Shaders.md#스킨-모델과-인스턴스)에서 본 애니메이션과 GPU 인스턴싱을 확인하세요. |
| [렌더링과 재질](Docs/NeoEngine/Rendering.md) | 부품별 셰이더와 투명 재질의 그리기 순서를 설정하고, 카메라로 여러 물체의 위치를 화면 좌표로 한 번에 변환합니다. |
| [물리와 충돌](Docs/NeoEngine/Physics.md) | Jolt 기반 물리에서 상자나 캡슐로 충돌 영역을 지정하고, 충돌과 겹침 이벤트를 받거나 주변 물체를 검색합니다. |
| [캐릭터 애니메이션](Docs/NeoEngine/Animation.md) | 이동 거리에 보행 주기를 맞추고 발 IK로 지면 높이를 반영합니다. 여러 캐릭터의 본 계산을 병렬로 처리할 수 있습니다. |
| [FirstUI로 메뉴와 HUD 만들기](Docs/NeoEngine/UI.md) | 입력창·이미지 선택·음량 조절·확인 창·체력 표시·탭과 페이지를 실습합니다. |
| [폰트 추가와 다국어 표시](Docs/NeoEngine/Fonts.md) | 한글 버튼부터 한중일 혼합 자막까지, 글꼴 선택·문자 수집·아틀라스 생성·누락 검사를 따라 합니다. |
| [오디오와 음성](Docs/NeoEngine/Audio.md) | 효과음과 배경 음악을 제어합니다. Windows에서는 프로젝트에 모델과 화자 파일을 추가해 오프라인으로 대사를 합성할 수 있습니다. |
| [플레이 자동화](Docs/NeoEngine/Automation.md) | 고정 시간 간격으로 게임을 진행하면서 [키 이름과 조합](Docs/NeoEngine/Automation.md#시나리오-키-이름)을 확인하고 키보드와 마우스 입력을 재생합니다. 에디터에서는 [계층 스냅샷과 화면 캡처](Docs/NeoEngine/Automation.md#계층-스냅샷과-화면-캡처)로 결과를 확인하고 [시나리오 오류와 종료 코드](Docs/NeoEngine/Automation.md#시나리오-오류와-종료-코드)로 실행 실패를 구분합니다. [에셋 가져오기](Docs/NeoEngine/Automation.md#모델과-파일-가져오기)와 [글꼴 생성](Docs/NeoEngine/Automation.md#프로젝트-글꼴-생성) 예제에서 공백 경로를 지정하는 방법과 오류 메시지를 확인하세요. |

## 시작하기

**[에셋 이름 규칙](Docs/NeoEngine/ProjectSettings.md#경로와-등록부)**　프로젝트 경로에는 한글과 공백을 쓸 수 있습니다. `assets` 아래 모든 폴더명과 파일명은 영문·숫자와 허용된 ASCII 기호만 지원합니다. `작은 게임/assets/media/coin_01.png`는 사용 가능하며 `assets/media/동전.png`, `assets/画像/coin.png`는 사용할 수 없습니다. 대사와 UI 문구 등 파일 내용은 다국어로 작성할 수 있습니다.

1. Git LFS를 설치하고 SDK 루트에서 `git lfs pull`을 실행하세요. 서브모듈로 받았다면 상위 저장소가 지정한 커밋을 사용하세요.
2. [첫 프로젝트 안내](Docs/NeoEngine/GettingStarted.md)에 따라 `Docs/Examples/FirstGame`을 SDK 밖에 복사하세요. `NeoEditor.exe`는 별도 콘솔 창 없이 실행됩니다. 복사한 프로젝트를 열고 재생하면 **Log** 패널에 `FirstGame ready`와 `FirstGame tick 3`가 표시됩니다. 카메라만 있는 예제이므로 남색 배경만 보입니다. [카메라 배경색](Docs/NeoEngine/Usage.md#카메라-배경색)을 바꿔 보세요. 그림과 모델을 보려면 [First2D, First3D 또는 FirstModels](Docs/NeoEngine/Shaders.md)를 복사하세요. 메뉴와 버튼을 눌러 보려면 [FirstUI](Docs/NeoEngine/UI.md)를 선택하세요.
3. [빌드 안내](Docs/NeoEngine/Build.md)에 따라 게임을 패키징하세요. 에디터가 자산을 임포트하고 `Tools/NeoBundleMaker.exe`로 플랫폼에 맞는 번들을 만듭니다.

| 빌드 대상 | 결과물과 준비 사항 |
| --- | --- |
| Windows x64 | `.build/pc/`에 프로젝트 폴더 이름의 실행 파일을 만듭니다. 배포할 때는 번들, DLL, 고지 파일을 포함해 결과 폴더를 함께 전달하세요. |
| Android ARM64 | Android SDK, JDK, Gradle 환경을 설정하면 `.build/android/`에 디버그 서명된 테스트 APK를 만듭니다. [설치 버전](VERSION.json)의 `androidArm64`가 `true`여야 합니다. |

## 에디터를 열지 않고 스크립트 검사하기

SDK 루트에서 PowerShell로 실행하세요. 첫 명령은 NeoCore 예제를 실행해 `42`를 두 번 출력합니다. 두 번째 명령은 에디터에서 추출한 API 정보를 불러와 게임 스크립트의 타입과 호출을 검사합니다.

```powershell
.\Tools\neocore.exe --file .\Docs\NeoCore\Examples\lookup.nc
.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check .\Docs\Examples\projection.nc
```

개발자와 AI 도구가 같은 버전을 참조할 수 있도록 SDK 배포 시 에디터의 등록 정보에서 [엔진 API](Docs/API/NeoEngine.md), [내장 함수](Docs/API/NeoCore.md), [구조체·열거형·상수](Docs/API/Symbols.md)와 [검사용 스키마](Docs/API/neo3d_host.json)를 생성합니다. 함수의 소속 타입, 인자, 기본값과 반환값을 확인한 뒤 [실행 예제](Docs/NeoEngine/Usage.md)로 동작을 확인하세요.

## 예제로 게임을 만들 때

- JRoot가 작성한 엔진 코드, 예제 스크립트와 `StarterShaders`를 포함한 예제 셰이더에는 [MIT 라이선스](LICENSE)가 적용됩니다. 재배포할 때 저작권 표시와 허가문을 유지하세요.
- 항구·나침반 그림, 보석·나비 모델, 애니메이션, 입자 효과와 예제 프로젝트 데이터는 [예제 자산 이용 허가문](licenses/Examples.txt)을 함께 제공하면 상업용·비상업용 게임에 복사하고 수정해 배포할 수 있습니다. 별도 화면 크레딧은 필요 없습니다. 자산 팩으로 따로 배포하는 권한은 포함되지 않습니다.
- PC와 Android 빌드에 고지가 포함됩니다. 직접 패키징할 때도 코드와 예제 자산의 허가문을 함께 넣으세요. [아이콘·스플래시](licenses/Assets.txt)와 [외부 라이브러리·글꼴](licenses/ThirdParty.txt)에는 각각의 이용 조건이 적용됩니다. 직접 추가한 글꼴의 허가문은 프로젝트에서 관리하세요.

## 버전과 배포 파일

[VERSION.json](VERSION.json)에 빌드에 사용한 NeoEngine·NeoCore 리비전, 선택 구성 요소와 파일별 해시가 기록됩니다. 실행 파일과 [라이선스 안내](LICENSES.txt), `licenses` 및 각 구성 요소의 고지와 대응 소스를 함께 유지하세요. 게임 데이터, 음성 모델과 외부 Android 개발 도구는 별도로 준비합니다.
