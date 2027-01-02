# SDK 변경 기록

## 다음 배포

- [상업적 이용 및 배포 안내](CommercialUse.md)에 엔진 사용료와 로열티, 자체 게임의 권리, 플랫폼별 고지 파일과 예제 자산의 이용 범위를 정리했습니다.
- Windows NeoEditor에서 Shift+휠을 써도 Scene과 Game 화면이 옆으로 밀리지 않습니다. [Scene 방향 기즈모](NeoEngine/Properties.md#scene-방향-기즈모)는 선택한 오브젝트에 관계없이 축 색을 유지하며, 축 정렬·회전·투영 전환·시점 복원을 지원합니다. 기즈모를 왼쪽 버튼으로 끌거나 3D 씬을 오른쪽 버튼으로 끌면 화면 앞쪽의 축이 마우스 이동 방향을 따라갑니다. 기즈모를 포함하려면 [편집기 창 전체를 캡처](NeoEngine/Automation.md#계층-스냅샷과-화면-캡처)하세요.
- Windows [플레이어 시작 화면](NeoEngine/Build.md#플레이어-시작-화면)에서 `NEO`가 조립되고 주황색 링이 점등됩니다. 로딩 중 화면 갱신이 늦어져도 조립 단계를 한꺼번에 건너뛰지 않도록 했습니다.
- C++ 호스트에서 [빌보드 위치·반경](NeoEngine/Rendering.md#빌보드-일괄-등록)에 쓰는 `Vector4ArrayElement` 버퍼로 쿼터니언 배열에 접근하면 복사 전에 오류를 알립니다. 기존 `AddBillboards` 스크립트의 소스는 그대로 사용할 수 있습니다.
- NeoCore가 `Vector4`와 `Quaternion`에 서로 다른 생성 명령과 배열 명령을 사용합니다. 이전 버전의 스크립트 이미지는 원본 `.nc` 파일에서 바이트코드 `0189`로 다시 컴파일하세요.
- [`import-asset`](NeoEngine/Automation.md#모델과-파일-가져오기) 오류에 배율로 읽은 값을 표시합니다. 공백이 포함된 경로가 나뉜 것으로 보이면 큰따옴표 사용법도 안내합니다. `--script`의 실패 종료 코드 `2`는 유지됩니다.
- [`assets` 아래 폴더명과 파일명](NeoEngine/ProjectSettings.md#경로와-등록부)을 검사할 때 한글을 포함한 모든 비ASCII 문자를 거부합니다. 기존 프로젝트는 다국어 에셋 이름을 영문·숫자와 허용된 ASCII 기호로 바꾼 뒤 빌드하세요. 프로젝트 경로와 파일 안의 다국어 문구는 유지할 수 있습니다.
- [`import-asset`·`font-build`](NeoEngine/Automation.md#에셋-가져오기와-글꼴-생성)는 공백이 있는 경로를 큰따옴표로 받으며 숫자와 옵션을 검사합니다. 에디터 `--script`에서 실패하면 이후 명령을 중단하고 종료 코드 `2`와 오류 원인을 남깁니다. `neoeditor.cmd`는 같은 오류를 기록하고 다음 요청을 받습니다.

- 가상 마우스를 사용할 때 게임 캡처가 어둡게 저장되던 문제를 수정했습니다. 같은 해상도에서는 커서 합성 버퍼를 재사용합니다.
- [계층 스냅샷과 화면 캡처](NeoEngine/Automation.md#계층-스냅샷과-화면-캡처)는 한글·공백 경로와 상위 폴더 생성을 지원합니다. 에디터의 `--script` 실행 중 `history snapshot` 저장에 실패하면 종료 코드 `2`를 반환합니다.

- [프리팹 편집](NeoEngine/Properties.md#프리팹-편집) 중 저장할 때 임시 계층이 씬에 기록되던 문제를 수정했습니다. 프리팹 안에서 자식 생성·복제·삭제, 실행 취소와 다시 실행을 지원합니다. 저장하지 않은 변경이 있으면 복귀 전에 확인합니다. 주 카메라를 다른 오브젝트와 함께 복제한 뒤 삭제할 때 원본 캔버스의 연결이 깨지던 문제도 수정했습니다.

- GameObjects의 **+ Create**와 우클릭에서 타입별 오브젝트를 만들고, 등록된 모델을 골라 모델 또는 인스턴스로 배치할 수 있습니다. [생성 메뉴와 초기 인스턴스](NeoEngine/Properties.md#오브젝트-만들기)
- [체크박스와 콤보박스](NeoEngine/UI.md#체크박스와-콤보박스), 값 변경 이벤트, 내장 UI 셰이더와 [입력 예제](Examples/choices.nc)를 추가했습니다.

- [Properties](NeoEngine/Properties.md)가 선택한 타입과 사용 중인 기능에 맞춰 표시됩니다. 빈 항목은 **+ Add Component**, 계층 변환과 세부 설정은 **Advanced**에서 찾으세요. UI 텍스트·크기, 정수 입력, 에셋 연결과 Canvas 선택을 개선했습니다.
- 물리 재질의 프리셋과 원통 치수가 저장 후 유지됩니다. 카메라의 잘못된 투영값을 거부합니다. 스크립트에서 Near와 Far를 큰 폭으로 변경할 때는 두 값의 대소 관계를 유지하는 순서로 지정하세요.
- [시나리오](NeoEngine/Automation.md)는 `#`로 시작하는 주석 줄을 지원합니다. PC 게임은 오류가 난 명령과 원인, 경로와 행 번호를 로그에 표시합니다.

- [PowerShell 시작 예제](NeoEngine/GettingStarted.md)는 PC 게임의 종료를 기다리고 실행 결과를 확인한 뒤 로그를 읽습니다.
- [에디터 자동화](NeoEngine/Automation.md#시나리오-오류와-종료-코드)에서 시나리오 파일 읽기, 명령 해석 또는 캡처 저장에 실패하면 종료 코드 `2`를 반환합니다. 기존에 무시하던 명령 오타가 있으면 로그에 표시된 행을 수정하세요. 실행 중 보내는 `neoeditor.cmd`는 계속 사용할 수 있습니다.

- [카메라 배경색](NeoEngine/Usage.md#카메라-배경색)을 속성 창과 스크립트에서 설정할 수 있습니다. `BackgroundColor` 지정 시 자동으로 켜지고 `UseBackgroundColor`로 끌 수 있습니다. 기존 씬은 원래 배경을 유지합니다. [FirstGame](Examples/FirstGame/assets/main.nscene)에는 예시로 남색을 지정했습니다.
- 에디터와 PC 플레이어의 자동화 문서에 [모든 키 이름과 조합 예제](NeoEngine/Automation.md#시나리오-키-이름)를 추가했습니다.

- Windows에서 NeoEditor가 별도 콘솔 창 없이 시작합니다. 기존 자동화에서 로그나 빌드 결과를 바로 읽는다면 [종료 대기와 출력 처리](NeoEngine/Automation.md#windows에서-에디터-실행)를 확인하세요.

- [모델 색상](NeoEngine/Shaders.md#모델-색상)을 텍스처가 없는 부품에도 적용합니다. 기존에 색을 지정했지만 보이지 않던 모델은 외관이 바뀔 수 있습니다. 원색을 유지하려면 `Color`에 흰색을 지정하세요. 같은 값을 다시 쓰면 전송을 생략하고, 색만 바뀌면 부품과 본, 사본 목록을 다시 만들지 않습니다.
- [FirstModels](Examples/FirstModels/assets/scripts/start.nc)에서 스페이스바를 눌러 직접 지정한 색과 트윈을 비교할 수 있습니다. [예제 이용 조건](../README.md#예제로-게임을-만들-때)을 명시하고 PC·Android 빌드에 예제 허가문을 추가했습니다.

- [FirstUI](NeoEngine/UI.md)에 항구 메뉴, 이름 입력, 문양 선택, 설정과 확인 창, 내구도, 탭·페이지 예제를 넣었습니다. [프로젝트 폰트와 다국어 아틀라스](NeoEngine/Fonts.md)는 한글·다국어 설정 예제, 번역 수집, 생성과 누락 검사를 포함합니다.
- `UIWidget.SetUILayout`과 `PassClick`, `UITextWidget.Font`·`FontSize`·`SetTextAlignment`, `UIAlignment`, `UISlider.ThumbColor`를 추가했습니다. 스크립트로 만든 위젯도 초기화합니다. Windows에서 업데이트 스레드가 만든 입력창의 문자를 처리하고, 슬라이더의 손잡이와 트랙을 배치와 드래그에 맞춰 갱신합니다. 지원하지 않는 오브젝트 종류를 생성하면 스크립트 오류를 냅니다.
- NeoEditor의 GameObjects 우클릭 메뉴에서 `Create - Cube`와 `Create - Sphere`를 제거했습니다. 상자와 구 충돌체를 만드는 [물리 API](NeoEngine/Physics.md)인 `SetPhysicsBox`와 `SetPhysicsSphere`는 그대로 사용할 수 있습니다.
- [기본 셰이더 9개](NeoEngine/Shaders.md#기본-셰이더-세트)를 `StarterShaders`에 제공합니다. [실행 예제](NeoEngine/Shaders.md)는 2D 나침반과 UI, 광선으로 선택하는 3D 보석, 개별·인스턴스 나비의 본 애니메이션과 입자를 다룹니다.
- 스카이박스가 첫 렌더링 전에 씬에서 지정한 그림을 사용하면 초기 기본 그림을 중복 요청하지 않습니다.
- [씬 오브젝트 종류 이름](NeoEngine/Scripting.md#오브젝트-종류-이름)과 [배치 실행의 화면 캡처 시점](NeoEngine/Automation.md#로그와-출력)을 문서화했습니다.
- NeoEditor에서 [가져온 모듈](NeoEngine/Scripting.md)을 저장하면 직접 또는 간접 참조한 스크립트가 다음 첫 Play부터 변경된 코드를 사용합니다.
- [빌드 전 컴파일 검사](NeoEngine/Build.md#빌드-전-컴파일-검사)에서 오류가 발생하면 PC 빌드, 모바일 번들 제작, Android APK 빌드와 실행이 중단됩니다.

- [콘텐츠 브라우저](NeoEngine/ProjectSettings.md)에서 파일 이름을 바꿀 때 원래 확장자를 유지합니다. 아이콘, 목록과 이름 변경 입력란은 확장자를 숨기고 Properties는 전체 이름을 표시합니다.

- [스크립트 삭제](NeoEngine/ProjectSettings.md#파일-이름과-스크립트-연결) 전에 현재 씬의 연결 수를 확인합니다. 삭제한 파일의 편집 탭과 연결이 남지 않으며 같은 이름의 새 파일은 별개로 처리합니다.

- [점광원 그림자](NeoEngine/Rendering.md#점광원-그림자)를 추가했습니다. `Rendering.LocalShadow.Enabled`와 개별 광원의 `CastShadow`를 켜면 가까운 등불에 그림자가 생깁니다. `Services.Render.SetPointShadowTarget(hero)`로 선택 기준을 주인공으로 지정할 수 있습니다. `GameLight.PointShadowNear`로 등기구가 광원 자체를 가리는 현상을 줄입니다. 기본은 OFF입니다. [설정 예제](Examples/point_shadow.nc)

- [효과음 음높이와 페이드](NeoEngine/Audio.md#효과음-음높이와-페이드)를 추가했습니다. `Play`, `PlayUI`, `Play3D`에 `pitch`와 `fadeIn`을 지정하거나 재생 중 `SetPitch`를 호출할 수 있습니다. `SetVolume`의 `fadeTime`과 `Stop`의 `fadeOut`을 포함한 모든 페이드 시간은 0~5초로 제한됩니다. [반복음 예제](Examples/effect_audio.nc)

- [GameObject.AddBillboards](NeoEngine/Rendering.md#빌보드-일괄-등록)로 주 카메라를 향하는 여러 쿼드를 한 번에 추가할 수 있습니다. [예제](Examples/billboards.nc)는 위치·반경과 색 배열을 재사용합니다.

- Windows 에디터에 ufbx 기반 [FBX 가져오기](NeoEngine/Animation.md)를 기본 포함합니다. `NeoFBXImporter.dll`은 에디터와 함께 갱신하세요. 기존 변환 에셋은 그대로 사용할 수 있습니다. 다각형을 다시 가져오면 분할선이나 재계산한 법선이 달라질 수 있습니다.

- [상세 통계](NeoEngine/Usage.md#hud)는 14줄입니다. 작업·대기 시간의 평균과 최대, 렌더 전송량, 파일 입출력률, 에셋 누적 통계, VM 버퍼와 컨테이너 수, 소리 호출 횟수를 표시합니다. 간단히 보기는 기존 3줄입니다. 화면이 켜진 동안 세부 통계를 `Ctrl+Shift+F1` 또는 [에디터 명령](NeoEngine/Automation.md) `ui stats log`로 기록합니다.
- Windows `Shift+F1`의 두 통계 화면에서 [JIT와 VSync 상태](NeoEngine/Usage.md#vsync)를 확인할 수 있습니다. 에디터는 게임의 요청값과 별개로 편집기 창의 동기화 상태를 표시합니다.
- 별도 UI 셰이더가 없는 프로젝트에서도 내장 셰이더로 프레임 통계를 표시합니다.

## 독립 SDK 첫 배포

- 에디터, PC 플레이어, Android ARM64 런타임, 번들 도구, NeoCore 콘솔과 해당 버전의 [스크립트 API](API/NeoEngine.md)를 한 세트로 배포합니다. 기존 설치는 게임에서 지정한 SDK 커밋으로 전환하고 번들을 다시 빌드하세요.
- [프로젝트 JIT 강제 해제](NeoEngine/Usage.md#jit)가 실행 인자보다 우선합니다. 에디터에서 프로젝트를 바꿀 때도 다시 계산합니다. [최초 JIT 준비 시간](NeoCore/Runtime.md)을 별도 표시합니다.
- [본 애니메이션](NeoEngine/Animation.md)은 독립적인 캐릭터가 충분한 경우 기본으로 병렬 처리합니다. 프로젝트에서 해제할 수 있습니다.
- [고정 시간 시험](NeoEngine/Automation.md) 중 사운드는 실제 시간을 사용합니다. 테스트에서 오디오 위치를 게임 틱으로 가정하지 마세요.
