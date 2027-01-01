# UI와 입력

화면에 붙이는 컨트롤은 [UIElement](../API/NeoEngine.md#uielement) 아래에서 찾습니다. [UICanvas](../API/NeoEngine.md#uicanvas)와 [UIWidget](../API/NeoEngine.md#uiwidget)은 서로 다른 자식 타입입니다. 글자 기반 위젯은 [UITextWidget](../API/NeoEngine.md#uitextwidget)의 멤버를 상속합니다. [폰트 설정](ProjectSettings.md)에 표시할 글자를 포함하세요.

- `FindChildByRID`는 UI 리소스 ID로 자식을 찾습니다. 결과가 null일 수 있습니다. [클릭 예제](../Examples/click.nc)처럼 위젯이 있을 때 초기화 코드에서 콜백을 한 번 등록하세요.
- `OnClick`의 콜백은 인자가 없습니다. `OnButtonClick`은 정수 RID를 전달합니다. [이벤트별 표](Scripting.md#events)를 참고하세요.
- `[link=id]`가 들어간 리치 텍스트의 링크 클릭은 `OnLinkClick`에서 문자열 ID로 받습니다. 위젯의 `PassClick` 설정을 확인하세요. 링크 클릭은 일반 클릭보다 먼저 전달됩니다.
- [입력](../API/NeoEngine.md#input)은 [키 열거형](../API/Symbols.md#keycode)에서 키 이름과 대소문자를 확인하세요. 화면에 표시할 월드 위치는 [카메라 좌표 변환](Usage.md#projection)을 사용합니다.
