# 개발 문서

[예제·셰이더 이용 조건](../README.md#예제로-게임을-만들-때) · [모델 색상](NeoEngine/Shaders.md#모델-색상) · [설치 버전](../VERSION.json) · [SDK 변경 기록](Changes.md) · [컴파일러 변경 기록](NeoCore/Changes.md)

| 작업 | 찾아볼 문서 |
|---|---|
| 상업용 게임 판매 및 배포 | [비용, 게임 소스 공개 여부, Windows·Android 출시 전 확인 사항](CommercialUse.md) |
| 프로젝트 만들기와 첫 실행 | [FirstGame 시작 안내](NeoEngine/GettingStarted.md) · [카메라 배경색](NeoEngine/Usage.md#카메라-배경색) · [Windows 실행과 로그](NeoEngine/Automation.md#windows에서-에디터-실행) |
| 스크립트 문법과 실행 | [NeoCore](NeoCore/README.md) · [언어](NeoCore/Language.md) · [콘솔과 JIT](NeoCore/Runtime.md) |
| 오브젝트 편집 | [Scene 방향 기즈모](NeoEngine/Properties.md#scene-방향-기즈모) · [타입별 속성, 카메라, 물리, UI와 리소스 연결](NeoEngine/Properties.md) · [프리팹 편집과 배치](NeoEngine/Properties.md#프리팹-편집) |
| 씬 로드와 오브젝트 | [종류 이름 목록](NeoEngine/Scripting.md#오브젝트-종류-이름) · [스크립트와 이벤트](NeoEngine/Scripting.md) · [프로젝트 설정](NeoEngine/ProjectSettings.md) |
| 셰이더와 재질 작성 | [First2D · First3D · FirstModels](NeoEngine/Shaders.md) · [기본 셰이더 9개](NeoEngine/Shaders.md#기본-셰이더-세트) · [스킨과 인스턴스](NeoEngine/Shaders.md#스킨-모델과-인스턴스) |
| 오브젝트와 입력 위젯 | [생성 메뉴](NeoEngine/Properties.md#오브젝트-만들기) · [체크박스와 콤보박스](NeoEngine/UI.md#체크박스와-콤보박스) |
| 게임 메뉴와 글꼴 | [FirstUI 실행과 편집](NeoEngine/UI.md) · [폰트 추가와 다국어 아틀라스](NeoEngine/Fonts.md) · [필수 문자 검사](NeoEngine/Fonts.md#4-누락-검사와-배포) |
| 화면과 게임 동작 | [렌더링](NeoEngine/Rendering.md) · [점광원 그림자](NeoEngine/Rendering.md#점광원-그림자) · [빌보드](NeoEngine/Rendering.md#빌보드-일괄-등록) · [물리](NeoEngine/Physics.md) · [애니메이션](NeoEngine/Animation.md) · [UI](NeoEngine/UI.md) · [오디오와 음성](NeoEngine/Audio.md) · [효과음 음높이와 페이드](NeoEngine/Audio.md#효과음-음높이와-페이드) |
| 성능 확인 | [프레임 통계와 진단 로그](NeoEngine/Usage.md#hud) · [JIT와 VSync](NeoEngine/Usage.md#vsync) |
| 빌드 및 시험 | [Windows·Android](NeoEngine/Build.md) · [자동화](NeoEngine/Automation.md) · [에셋 가져오기와 글꼴 생성](NeoEngine/Automation.md#에셋-가져오기와-글꼴-생성) · [계층 스냅샷과 화면 캡처](NeoEngine/Automation.md#계층-스냅샷과-화면-캡처) · [종료 코드](NeoEngine/Automation.md#시나리오-오류와-종료-코드) · [키 이름](NeoEngine/Automation.md#시나리오-키-이름) · [실행 예제](NeoEngine/Usage.md) |
| API와 인자 | [엔진](API/NeoEngine.md) · [언어 내장](API/NeoCore.md) · [구조체·열거형·상수](API/Symbols.md) · [컴파일용 JSON](API/neo3d_host.json) |

## 스크립트 검사

SDK 루트에서 PowerShell로 실행합니다.

```powershell
.\Tools\neocore.exe --file .\Docs\NeoCore\Examples\lookup.nc
.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check .\Docs\Examples\projection.nc
```

첫 명령은 42를 두 번 출력합니다. 두 번째 명령은 에디터 없이 게임 API의 타입과 호출을 검사합니다. 구현의 실제 결과와 그래픽은 씬에서 확인하세요.
