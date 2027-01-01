# 프로젝트 설정과 자산

게임 루트 아래 `assets/project.json`이 설정 파일입니다. [최소 설정 예제](../Examples/FirstGame/assets/project.json)와 [시작 씬](../Examples/FirstGame/assets/main.nscene)을 함께 확인하세요.

| 항목 | 의미와 적용 |
|---|---|
| `ProjectId` | Windows 사용자 저장 폴더를 식별합니다. 바꾸면 기존 저장 위치도 달라집니다. |
| `DisplayName` | 사용자에게 보이는 이름입니다. 프로젝트 폴더명과 다를 수 있습니다. |
| `StartupScene` / `EditorStartupScene` | 플레이어와 편집기에서 처음 여는 씬의 자산 상대 경로입니다. |
| `DisableScriptJit` | 생략 또는 false면 호스트 기본값과 인자를 따릅니다. true면 강제로 끕니다. [적용 순서](Usage.md#jit) |
| `AnimationThreading` | `Auto`가 기본입니다. `Off`는 [본 계산을 순차 처리](Animation.md)합니다. |
| `SpeechPath` | 프로젝트 바로 아래의 [모델 폴더](Audio.md)입니다. 미지정 시 PC 게임에 음성 런타임을 넣지 않습니다. |
| `PCIcon` | 프로젝트 내부의 상대 경로입니다. **PC Icon** 설정에서 지정하고 다시 PC 빌드하세요. 외부 경로는 사용할 수 없습니다. |
| `Rendering.LocalShadow` | [점광원 그림자](Rendering.md#점광원-그림자)는 기본 OFF입니다. 프로젝트에서 허용하고 광원별 `CastShadow`를 지정합니다. 추적할 오브젝트는 장면에서 `Services.Render.SetPointShadowTarget(target)`으로 등록합니다. |
| `Rendering` / `RenderLayers` | 조명, 그림자, 후처리와 레이어별 표시를 설정합니다. 씬에 저장된 레이어 번호를 유지하세요. |
| `DefaultFont` / `Fonts` | 기본 키와 글꼴별 ID·JSON·PNG 경로입니다. [폰트 등록과 다국어 아틀라스](Fonts.md)에서 문자 목록 생성과 누락 검사까지 확인하세요. |

## 경로와 등록부

프로젝트 이름과 상위 폴더에 한글을 쓸 수 있습니다. **`assets` 아래의 모든 폴더명과 파일명에는 한글을 사용할 수 없습니다.** 영문 소문자·숫자·밑줄로 이름을 지으면 안전합니다. 에셋 내용의 한글 대사와 UI 문구는 사용할 수 있습니다.

- `작은 게임/assets/media/coin.png`는 올바른 경로입니다. `assets/그림/coin.png`와 `assets/media/동전.png`는 하위 폴더명 또는 파일명 때문에 실패합니다.
- **Content Browser**에서 한글 이름으로 변경하거나 한글 폴더로 이동할 수 없습니다. **Import Asset**으로 가져올 때는 원본 파일 이름을 먼저 확인하세요. 탐색기에서 복사한 에셋도 빌드 입력을 검사할 때 확인합니다. 오류에 표시된 경로를 수정한 뒤 다시 빌드하세요.

게임 루트가 `--project`의 인자입니다. 자산을 참조할 때는 `assets` 접두어 없이 `scripts/start.nc`처럼 소문자와 슬래시를 사용합니다. `.nscene` 안의 `Scripts`는 [등록부](../Examples/FirstGame/assets/_n3d.info)에 있는 고유 ID 목록입니다. 파일을 추가한 뒤 에디터로 열어 등록하고 오브젝트에 붙이세요. 파일을 이동하거나 이름을 바꿀 때도 에디터를 사용해 ID를 보존하세요. 등록부와 설정, 원본 자산을 버전 관리합니다. `.build`는 프로젝트별 결과와 캐시입니다.

### 파일 이름과 스크립트 연결

**Content Browser**의 아이콘과 목록, 선택 표시와 **Rename** 입력란에는 마지막 확장자를 숨깁니다. `menu.dark.nc`는 `menu.dark`로 표시됩니다. `menu.light`로 바꾸면 원래 확장자를 유지한 `menu.light.nc`로 저장됩니다. **Properties**에서 전체 파일 이름을 확인할 수 있습니다. 확장자로 검색하거나 **Copy Path**로 실제 경로를 복사할 수 있습니다.

1. 편집 모드에서 **Content Browser → + → New Script**로 파일을 만듭니다. 오브젝트를 선택하고 **Properties → Create Script**를 눌러 추가한 빈 칸에 파일을 끌어 놓습니다.
2. 코드를 **Save & Compile**로 저장하고 **Play**로 확인합니다. **Stop**으로 돌아와 씬을 저장합니다. 파일 이름을 바꾸면 열린 탭의 저장 경로도 바뀝니다.
3. 연결 하나만 해제하려면 해당 스크립트 칸의 **X**를 누릅니다. 원본 파일은 남습니다. **Play** 중에는 일시정지해도 스크립트 연결을 추가·교체·해제하거나 파일을 삭제할 수 없습니다.
4. 파일을 지우려면 편집 모드에서 **Delete Resource**를 선택합니다. 저장하지 않은 탭은 먼저 저장하세요. 현재 씬에 연결돼 있으면 연결 개수를 확인하고 **Cancel** 또는 **Detach and delete**를 선택합니다. 삭제하면 해당 탭이 닫히고 현재 씬의 해당 파일 연결이 모두 해제됩니다. 변경된 씬을 저장하세요.

**주의** 파일 삭제는 씬의 실행 취소로 복구할 수 없습니다. 다른 씬, 프리팹, `import` 참조는 자동으로 수정되지 않으므로 삭제 전에 확인하세요. 에디터 밖에서 파일을 지우면 이 확인 절차가 실행되지 않습니다.

편집 중인 설정을 먼저 저장하세요. 실행 중인 PC 게임에는 최신 설정이 포함된 번들을 다시 빌드해야 합니다.
