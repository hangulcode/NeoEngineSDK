# 오디오

[Sound](../API/NeoEngine.md#sound)에서 효과음 재생과 정지, 볼륨, 거리 감쇠를, [BGM](../API/NeoEngine.md#bgm)에서 음악 목록과 전환을 관리합니다. 경로는 `assets` 기준입니다. 음성 재생 시간은 고정 틱 모드에서도 실제 시간을 따릅니다. 포커스 이탈 및 일시 정지 정책은 별도입니다.

## 효과음 음높이와 페이드

Windows와 Android에서 `Services.Sound`의 기존 인자 뒤에 선택 인자를 붙입니다. 인자를 생략하면 원래 높이로 즉시 재생·조절·정지합니다. 기존 호출의 인자 순서는 그대로입니다.

| 함수 | 동작 |
|---|---|
| `int Play(path, volume = 1, loop = false, pitch = 1, fadeIn = 0)` | 게임 효과음을 재생합니다. `fadeIn`(0~5초) 동안 무음에서 `volume`까지 올립니다. |
| `int PlayUI(path, volume = 1, loop = false, pitch = 1, fadeIn = 0)` | `fadeIn`(0~5초)을 적용해 UI 효과음을 재생합니다. 기본 정책에서는 게임을 일시정지해도 계속 재생합니다. |
| `int Play3D(path, position, volume = 1, loop = false, minDistance = 1, maxDistance = 50, pitch = 1, fadeIn = 0)` | 모노 음원을 월드 좌표 `position`에 놓습니다. 거리 인자 두 개 뒤에 배율과 `fadeIn`(0~5초)을 지정합니다. |
| `bool SetPitch(id, pitch)` | 원본 대비 재생 배율을 바꿉니다. 범위를 벗어나거나 유효한 효과음 ID가 아니면 `false`입니다. |
| `void SetVolume(id, volume, fadeTime = 0)` | 예약된 정지를 취소하고 `fadeTime`(0~5초) 동안 현재 음량에서 목표까지 선형으로 바꿉니다. 음량 0으로 바꿔도 ID는 유지됩니다. |
| `void Stop(id, fadeOut = 0)` | `fadeOut`(0~5초) 동안 현재 음량에서 무음까지 내린 뒤 재생을 종료합니다. 끝나기 전에는 `IsActive(id)`가 참입니다. |

**`fadeIn`, `fadeTime`, `fadeOut`은 모두 실제 시간 기준 0~5초입니다.** 음수는 0초로 즉시 적용하고 5초를 넘으면 5초로 제한합니다. 고정 시간 모드와 게임 배속은 영향을 주지 않습니다. 음원이 준비되기 전이나 수동 일시정지·게임 일시정지·포커스 정책에 따라 재생이 일시정지된 동안은 시간이 흐르지 않습니다. 포커스를 잃을 때 기존 정책으로 종료되는 단발음은 재개되지 않습니다.

- `volume`은 0~1입니다. 마스터 음량, 효과음 음량과 거리 감쇠는 개별 음량과 별도로 적용합니다.
- `pitch`는 0.25~4.0입니다. 1은 원본, 2는 한 옥타브 높고 두 배 빠른 재생입니다. `GetCurrentTime`과 `GetDuration`은 원본 초 단위입니다. Android에서 재생 중 바꾼 배율은 이미 준비된 소리 버퍼가 소진된 뒤 들립니다. 짧은 소리는 재생할 때 배율을 지정하세요.
- 재생 세 함수는 요청을 수락하면 ID, 배율 오류 등으로 거절하면 -1을 반환합니다. `GetLastError()`로 거절 원인을 확인하세요. 디코딩은 비동기입니다. 유효하지 않은 ID로 음량이나 정지를 요청하면 무시합니다.
- 같은 목표와 시간으로 같은 페이드를 반복 요청해도 처음부터 다시 시작하지 않습니다. `Stop(id)`는 진행 중인 페이드를 즉시 끝내고 정지합니다. 페이드 도중 원본이 먼저 끝나면 일반 재생처럼 종료됩니다.
- 같은 파일의 배율을 바꿔도 재생 제한은 경로별로 공유합니다. 일반 단발음은 기본 간격 0.2초이므로 연속으로 울릴 때는 `SetPolicy`의 최소 간격과 동시 재생 수를 확인하세요.
- 배경 음악은 기존 [BGM](../API/NeoEngine.md#bgm) 전환 기능을 사용하세요. `PlayBGM`에는 새 선택 인자가 없고 해당 ID에 대한 음량 변경과 정지는 즉시 적용됩니다. 합성 음성의 속도는 `Speak`의 `speed`를 사용합니다.

[반복음 예제](../Examples/effect_audio.nc)에서는 실내로 들어가면 바람 소리를 줄여 끄고, 종료 전에 다시 나가면 같은 ID로 음량을 복구합니다. 프로젝트에 `assets/media/wind.wav`를 준비하세요.

```cpp
// 한 번 시작한 반복음을 재사용한다. 매 프레임 같은 파일을 다시 열지 않는다.
int wind = -1;

void EnterField()
{
    if (Services.Sound.IsActive(wind))
        Services.Sound.SetVolume(wind, 0.8, 0.4);
    else
        wind = Services.Sound.Play("media/wind.wav", 0.8, true, 1.0, 0.4);
}

void EnterHouse()
{
    Services.Sound.Stop(wind, 1.5);
}

bool ChangeWind(float ratio)
{
    return Services.Sound.SetPitch(wind, ratio);
}
```

## 선택형 음성 합성

Windows x64에서 프로젝트의 Supertonic 3 모델을 C++ 작업 스레드로 실행합니다. 합성에는 Python, 외부 프로세스, 네트워크가 필요 없습니다. 모델이 없는 게임은 기존처럼 자막으로 진행합니다.

1. SDK 루트의 `SpeechRuntime/onnxruntime.dll`과 `VERSION.json`의 `speechRuntime` 값을 확인합니다. 모델과 화자 자산은 프로젝트에서 준비하세요.
2. 프로젝트에서 `assets/`와 같은 층에 `speech/` 같은 폴더를 만듭니다. 이 안에 원본 `LICENSE`와 `model/`을 둡니다. `model/`에는 원본 `onnx/`의 `tts.json`, `unicode_indexer.json`, `duration_predictor.onnx`, `text_encoder.onnx`, `vector_estimator.onnx`, `vocoder.onnx`를 둡니다. 화자 JSON은 `assets/` 아래 원하는 폴더에 둡니다. 원본 녹음은 별도 폴더에서 관리합니다. 모델은 신뢰하는 출처에서 받아 무결성을 확인합니다.
3. `Project > Speech...`에서 해당 폴더를 선택하고 `Apply`를 누릅니다. `assets/project.json`에 프로젝트 기준으로 `"SpeechPath": "speech"`가 저장됩니다. 모델 경로는 스크립트에 넘기지 않습니다. 폴더 이름은 영문 리소스 이름을 쓰고, 프로젝트 바로 아래의 실제 폴더만 선택할 수 있습니다. `assets/speech/`가 같이 있으면 비어 있어도 빌드 오류가 납니다.
   - PC 빌드는 `Bundles/speech.asb`와 `SpeechRuntime/`을 만듭니다. `Speech2`를 선택하면 번들 이름은 `speech2.asb`입니다. ONNX 데이터는 압축하지 않고 세션 생성 시에만 매핑합니다. 모바일 빌드에는 모델이 들어가지 않습니다.
   - PC와 모바일 모두 일반 자산에 넣은 `.onnx` 파일은 `ResourceExt`에 포함하고 `NoCompressExt`로 압축을 건너뜁니다. `[Bundle]`의 이 규칙은 파일 저장 방식만 정합니다. 모바일에서는 `SpeechPath`로 지정한 Windows용 합성 모델을 자동으로 복사하지 않습니다.
   - 음성을 빼려면 `Disabled`를 선택하고 다시 빌드합니다. 설정한 경로에 모델이나 필수 파일이 없으면 PC 빌드가 중단됩니다.
4. `Services.Sound.HasSpeech`는 모델과 언어 지원 여부를 확인합니다. `PrepareSpeech`와 `Speak`의 세 번째 인자는 `assets/` 기준의 화자 JSON 경로입니다. 예를 들어 `assets/npc/merchant/voice.json`을 쓰려면 `"npc/merchant/voice.json"`을 넘깁니다. 파일명만 쓰는 ID와 번호 형식은 지원하지 않습니다. 이전 프로젝트는 모델 폴더의 `voices/`를 `assets/` 아래로 옮기고 경로에 확장자까지 적어 다시 빌드하세요.
5. 화자 경로에 영문자, 숫자, 밑줄, 하이픈, 공백, 마침표를 쓸 수 있습니다. 절대 경로, 상위 경로, 빈 구간, 장치 이름과 링크는 피하세요. 번들처럼 대소문자와 슬래시 방향을 통일해 전체 경로를 캐시 키로 사용합니다. 최근 화자 16명과 최근 합성 결과 12개를 보관하며 `StopSpeech(true)`로 세션과 캐시를 해제합니다. 교체한 JSON도 캐시 해제 후 다시 읽습니다.
6. 화자 JSON의 `style_dp.data`는 1×8×16, `style_ttl.data`는 1×50×256입니다. 선택 항목 `trimEdges: true`는 문장 양끝의 짧은 잡음을 줄입니다. 파일이 없거나 데이터 형식이 맞지 않으면 작업 스레드가 경고를 남기고 해당 문장을 건너뜁니다. 자막과 게임 진행은 유지하세요.

### 프로젝트와 PC 빌드의 파일 배치

예시 게임은 `assets/project.json`에 `"SpeechPath": "speech"`를 저장합니다. 폴더 이름은 설정에서 유지하고 번들 이름은 소문자로 만듭니다.

```text
MyGame/
├─ assets/
│  ├─ project.json
│  ├─ scripts/
│  └─ voices/merchant.json
├─ speech/
│  ├─ LICENSE
│  └─ model/       (ONNX 4개, 설정과 문자 인덱스 JSON 2개)
└─ .build/pc/
   ├─ MyGame.exe
   ├─ Bundles/speech.asb
   ├─ Bundles/voices.asb
   └─ SpeechRuntime/   (CPU 추론 DLL과 고지, 모델의 LICENSE 사본 Supertonic3.txt)
```

화자 JSON은 일반 에셋입니다. 화자만 수정하면 PC 빌드에서 변경되지 않은 모델 번들을 재사용합니다. 모바일이나 음성을 끈 PC 빌드에도 일반 에셋은 들어갑니다. 자막 전용 배포에서 화자 데이터도 빼려면 빌드 사본에 해당 JSON을 넣지 마세요.

`SpeechPath`가 없거나 빈 문자열이면 음성을 사용하지 않습니다. 폴더가 여러 개 있어도 설정에서 고른 하나만 사용합니다. 폴더를 변경하거나 음성을 해제한 뒤 다시 빌드하면 기존 번들 목록을 교체하고 필요 없어진 엔진 관리 파일을 제거합니다. 원본 모델은 유지됩니다. 이전에 `assets/speech`에 설치했다면 폴더 자체를 프로젝트 루트로 옮기세요. 기존 `pack.json`은 읽거나 번들에 넣지 않습니다.

### 구현과 비용

- 에디터 설정은 게임이 정지된 동안 프로젝트 바로 아래의 폴더를 표시합니다. 공통 경로 규칙이 절대 경로, `..`, `assets`, 예약 이름, 중첩 경로, 정션과 링크를 차단합니다. 원본 폴더 이름에는 영문자, 숫자, 하이픈, 밑줄, 공백, 마침표를 사용할 수 있습니다. 마침표로 시작하거나 마침표와 공백으로 끝날 수 없습니다.
- PC 빌드는 같은 이름의 자산 폴더를 임포트 전에 확인합니다. 번들메이커는 `PC.inputs`의 `S` 항목에서 폴더 이름을 받고 충돌과 파일 목록을 다시 확인합니다. 예를 들어 `assets/speech`가 비어 있어도 `Speech`와 충돌합니다. 이때 두 경로를 출력하고 이전 성공본을 보존합니다.
- 모델을 일반 임포트 캐시에 복제하지 않습니다. 번들메이커가 모델 필수 파일 6개의 내용 지문을 계산하고 기존 번들을 재사용할 수 있는지 확인합니다. 원본 폴더의 다른 파일은 넣지 않습니다. 모델 가중치를 언어나 화자마다 반복해서 넣지 않습니다.
- 음성 로더는 에디터에서 원본을, 플레이어에서 번들을 읽습니다. 합성 세션은 경로를 첫 요청 때 확인합니다. `HasSpeech`는 사용 가능 여부를 조회하며, 실제 모델 로딩과 추론은 첫 `PrepareSpeech` 또는 `Speak`에서 작업 스레드로 시작합니다. 문장·언어·화자·속도가 같으면 메모리 캐시를 재사용합니다. 재생 음량은 캐시 키에 포함하지 않습니다.

### 대사 요청 예시

```cpp
bool ReadLine(string line, string language) {
    if (!Services.Sound.HasSpeech(language)) return false;
    return Services.Sound.Speak(line, language, "voices/merchant.json", 1.0, 0.82, false);
}
```

- 게임에서 자막을 먼저 표시하세요. `ReadLine`이 거짓이면 자막으로 진행합니다. 참은 요청 접수를 뜻합니다. 첫 문장을 예상할 수 있으면 접근 시 `Services.Sound.PrepareSpeech(line, language, "voices/merchant.json", 1.0)`을 한 번 호출하고 실제 대화 시 같은 인자로 재생합니다.
- `Speak`의 마지막 인자가 `false`면 이전 대사를 교체하고 `true`면 이어 읽습니다. 속도는 0.7–1.3, 음량은 0–1입니다. `GetSpeechProgress(0, 0.0)`은 첫 대사의 대기 중에는 -1, 재생 중에는 0–1, 완료되거나 건너뛰면 1입니다. 대화 종료 시 `StopSpeech()`, 음성 설정 해제 시 `StopSpeech(true)`를 사용합니다.
- 현재 지원 언어는 `ko`, `en`, `ja`, `fr`, `de`, `pl`, `es`, `pt-BR`, `ru`입니다. `HasSpeech`가 거짓이면 언어 태그, 프로젝트 설정과 `SpeechRuntime/onnxruntime.dll`을 확인하세요. 플레이어는 `/log`로 실행하고 `log.txt`의 `[Speech]`에서 `prepare`, `play`, `cache`, `elapsed_ms`를 확인합니다. 이 시간은 요청에서 준비 또는 재생까지의 대기 시간을 포함합니다.


[공통 고지 부록 A](../../Player/licenses/ThirdParty.txt)에서 런타임과 모델의 이용 조건을 구분해 확인하세요. Supertonic 3로 만든 음성을 사용할 때는 AI 합성 음성임을 이용자에게 명확히 알리세요. 모델을 함께 제공하려면 [모델 라이선스](https://huggingface.co/Supertone/supertonic-3/blob/3cadd1ee6394adea1bd021217a0e650ede09a323/LICENSE)의 사용 제한과 재배포 조건을 따르고 각 의존성의 라이선스와 고지를 동봉하세요.
