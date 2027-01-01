# NeoEngineSDK로 게임 개발하기

1. [개발 문서](Docs/README.md)와 [변경 기록](Docs/Changes.md)을 읽고 [설치 버전](VERSION.json)을 확인한다. 게임 규칙과 기획은 해당 게임의 문서를 따른다.
2. 엔진 API는 [서비스와 오브젝트](Docs/API/NeoEngine.md), 내장 함수는 [NeoCore](Docs/API/NeoCore.md)에서 찾는다. 소유 타입, 상속, 대소문자, 생략 인자, 반환값과 이벤트 형식을 확인한다. 이름과 인자를 추측하지 않는다.
3. SDK 바깥에 프로젝트를 만든다. 첫 프로젝트는 [시작 안내](Docs/NeoEngine/GettingStarted.md)를 따른다. 생성된 등록부와 원본을 함께 관리한다.
4. SDK 루트에서 `.\Tools\neocore.exe --host .\Docs\API\neo3d_host.json --check <스크립트.nc>`로 검사한다. 프로젝트 의존성이 있는 코드는 해당 프로젝트의 에디터에서도 확인한다. 화면·입력·콜백은 실제 플레이로 검증한다.
5. [자동화](Docs/NeoEngine/Automation.md)를 이용해 재현 절차와 오류 로그를 남긴다. SDK 실행 파일, 배포 문서와 스키마는 한 버전으로 유지한다. 새 멤버가 보이지 않으면 먼저 SDK 버전을 확인한다.
