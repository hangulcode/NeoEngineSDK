# 게임 빌드 및 실행

게임을 판매하거나 무료로 배포하기 전에는 [상업적 이용 및 배포 안내](../CommercialUse.md)에서 플랫폼별 고지 파일과 추가 자산의 이용 조건을 확인하세요.

## 빌드 전 컴파일 검사

NeoEditor의 PC, 모바일 번들, Android APK 빌드와 빌드 후 실행은 번들을 만들기 전에 저장된 `assets`의 스크립트(`.nc`와 이전 형식 `.ns`)를 컴파일합니다. 명령줄 `--build`에도 같은 검사를 적용합니다. 현재 씬 밖의 파일과 `import`한 모듈도 검사합니다. 빌드용 VM은 게임 스크립트를 실행하지 않으며 에디터의 Play 캐시를 사용하지 않습니다.

컴파일에 실패하면 `Compile scripts` 단계에 표시된 파일과 행을 확인하고 수정한 뒤 다시 빌드하세요. 기존 번들과 실행 파일은 유지되고 패키징, 설치, 실행은 시작되지 않습니다. 명령줄에서는 빌드 실패 코드 `4`를 반환합니다. 자산만 가져오는 `--import-only`는 이 검사를 실행하지 않습니다.

[예제 이용 조건](../../README.md#예제로-게임을-만들-때)은 PC의 `licenses/Examples.txt`와 Android APK의 `assets/licenses/neoengine-examples.txt`에 포함됩니다. 모바일 번들만 생성해 직접 패키징할 때는 SDK의 `Android/Release/packaging/licenses`도 앱에 포함하세요.

## Windows

PowerShell에서 [에디터 종료를 기다리는 방법](Automation.md#windows에서-에디터-실행)은 PC와 Android 빌드에 공통으로 적용됩니다.

SDK 루트에서 `.\NeoEditor.exe --project "<게임 폴더>" --build pc | Out-Host`를 실행합니다. 자산을 임포트하고 PC 번들을 만든 다음 플레이어와 필요한 파일을 복사합니다. `--run`을 추가하면 빌드 후 실행합니다. 실패할 때는 종료 코드와 `.build`의 임포트·빌드 로그를 확인합니다.

결과는 게임 폴더의 `.build/pc/<게임 폴더명>.exe`입니다. 배포할 때 `Bundles`와 DLL, 고지 폴더를 포함한 PC 결과를 함께 사용합니다. `Player/NeoPlayer.exe`는 빌드 원본입니다. 실행 파일 옆에서 `/log`로 게임을 실행하면 `log.txt`로 초기화·스크립트 오류를 확인할 수 있습니다. [시작 예제](GettingStarted.md)를 참고하세요.

### 플레이어 시작 화면

Windows 게임을 일반 실행하면 첫 씬을 준비하는 동안 `NEO` 글자가 순서대로 조립됩니다. 기본 재생 시간은 1.65초입니다. 초기화 중 화면 갱신이 오래 멈추면 중간 동작을 보여 주기 위해 재생이 조금 길어질 수 있습니다. 애니메이션이 먼저 끝나면 첫 씬이 준비될 때까지 검은 화면을 유지합니다. 프로젝트에 별도 이미지나 셰이더를 넣을 필요가 없습니다.

SDK 루트에서 `.\Player\NeoPlayer.exe /splashpreview`를 실행하면 게임을 열지 않고 애니메이션을 반복합니다. `/splashstill`은 완성된 로고를 보여 줍니다. 창을 닫으면 미리보기가 끝납니다. `--script`로 실행할 때는 시작 화면을 건너뛰며 두 미리보기 옵션과 함께 쓰면 종료 코드 `2`를 반환합니다.

## Android ARM64

`VERSION.json`의 `androidArm64`가 true여야 합니다. `--build mobile`은 모바일 번들을 생성하고 `--build apk`는 번들부터 APK까지 만듭니다. `--build apk --run`은 설치 및 실행을 포함합니다. API 24 이상과 OpenGL ES 3.1을 사용합니다.

### 외부 도구

**Tools → Android External Tools** 또는 **Build → Build Settings → Android External Tools**에서 경로를 확인한다. **Browse**로 특정 폴더를 고르고 **Validate**로 검사한다. **Auto Detect**는 수동 경로를 비운다. **Save**를 눌러야 변경 사항이 사용자별 `%LOCALAPPDATA%\NeoEditor\AndroidTools.json`에 저장된다. 빈 항목은 빌드할 때 다시 감지한다.

| 도구 | 필요한 구성 |
| --- | --- |
| SDK | Android 플랫폼 36 또는 36.1, Build Tools 36.0.0. `ANDROID_HOME`, `ANDROID_SDK_ROOT`, `%LOCALAPPDATA%\Android\Sdk` 순으로 확인한다. 설치와 실행에는 Platform Tools의 ADB가 추가로 필요하다. |
| JDK | 17~25. `JAVA_HOME`, `JDK_HOME`, Android Studio의 jbr, 일반 설치 폴더를 확인한다. |
| Gradle | 기본 Wrapper가 9.2.1을 받는다. 직접 지정할 때는 설치된 Gradle 9.2.1의 루트 폴더를 고른다. Android Gradle Plugin 9.0.1 등 의존성은 첫 실행에 네트워크 연결이 필요하다. |
| NDK | 에디터가 준비된 플레이어로 APK를 만들 때는 생략한다. 엔진 네이티브 빌드에서만 사용한다. |

### 빌드와 기기 실행

1. 플레이를 정지하고 **Build → Build Android APK**를 선택한다. Mobile 프로필의 임포트와 번들 생성을 거쳐 Gradle로 패키징한다. 프로젝트마다 배치 파일을 둘 필요가 없다.
2. **Build Android APK and Run**은 빌드 후 ADB 설치와 실행까지 한다. USB 디버깅을 허용한 기기 또는 ARM64 실행이 가능한 에뮬레이터 한 대를 연결한다. 여러 대라면 에디터를 시작하기 전에 환경 변수 `ANDROID_SERIAL`로 대상을 정한다.
3. 결과는 프로젝트의 `.build/android/<프로젝트 폴더 이름>.apk`다. 네이티브 Release 라이브러리와 Android 디버그 서명을 사용하는 테스트용 APK다. 스토어용 키로 서명하지 않는다. NDK 25.1에서 제공하는 `libc++_shared.so`는 4 KB 정렬이므로 16 KB 페이지 기기 배포 전에 호환되는 NDK로 런타임 전체를 다시 빌드하고 검증한다.
4. 실패한 단계는 에디터에 표시된다. 패키징 로그는 `.build/Android.log`, 설치와 실행 로그는 `.build/android/install.log`와 `launch.log`에 있다. 설치에 실패해도 완성된 APK는 유지한다. 런타임 로그는 `adb logcat -s NeoPlayer AndroidRuntime`으로 본다.
