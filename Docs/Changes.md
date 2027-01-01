# SDK 변경 기록

## 다음 배포

- Windows 에디터에 ufbx 기반 [FBX 가져오기](NeoEngine/Animation.md)를 기본 포함합니다. `NeoFBXImporter.dll`은 에디터와 함께 갱신하세요. 기존 변환 에셋은 그대로 사용할 수 있습니다. 다각형을 다시 가져오면 분할선이나 재계산한 법선이 달라질 수 있습니다.

- [상세 통계](NeoEngine/Usage.md#hud)는 14줄입니다. 작업·대기 시간의 평균과 최대, 렌더 전송량, 파일 입출력률, 에셋 누적 통계, VM 버퍼와 컨테이너 수, 소리 호출 횟수를 표시합니다. 간단히 보기는 기존 3줄입니다. 화면이 켜진 동안 세부 통계를 `Ctrl+Shift+F1` 또는 [에디터 명령](NeoEngine/Automation.md) `ui stats log`로 기록합니다.
- Windows `Shift+F1`의 두 통계 화면에서 [JIT와 VSync 상태](NeoEngine/Usage.md#vsync)를 확인할 수 있습니다. 에디터는 게임의 요청값과 별개로 편집기 창의 동기화 상태를 표시합니다.
- 별도 UI 셰이더가 없는 프로젝트에서도 내장 셰이더로 프레임 통계를 표시합니다.

## 독립 SDK 첫 배포

- 에디터, PC 플레이어, Android ARM64 런타임, 번들 도구, NeoCore 콘솔과 해당 버전의 [스크립트 API](API/NeoEngine.md)를 한 세트로 배포합니다. 기존 설치는 게임에서 지정한 SDK 커밋으로 전환하고 번들을 다시 빌드하세요.
- [프로젝트 JIT 강제 해제](NeoEngine/Usage.md#jit)가 실행 인자보다 우선합니다. 에디터에서 프로젝트를 바꿀 때도 다시 계산합니다. [최초 JIT 준비 시간](NeoCore/Runtime.md)을 별도 표시합니다.
- [본 애니메이션](NeoEngine/Animation.md)은 독립적인 캐릭터가 충분한 경우 기본으로 병렬 처리합니다. 프로젝트에서 해제할 수 있습니다.
- [고정 시간 시험](NeoEngine/Automation.md) 중 사운드는 실제 시간을 사용합니다. 테스트에서 오디오 위치를 게임 틱으로 가정하지 마세요.
