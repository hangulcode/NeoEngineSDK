# 충돌과 물리

[오브젝트 물리 설정](../API/NeoEngine.md#gameobject) · [공간 질의](../API/NeoEngine.md#physics) · [채널과 열거형](../API/Symbols.md#physicschannel)

1. 물체에 맞는 모양과 운동 방식을 선택합니다. `SetPhysicsBox`의 `halfExtents`는 각 변의 절반입니다. 캡슐의 `halfHeight`는 양 끝의 반구를 제외한 직선 구간의 절반입니다. 질량과 `PhysicsMotionType`을 함께 전달합니다.
2. 양쪽 물체의 채널과 응답을 확인합니다. 겹침을 보고받으려면 `SetGenerateOverlapEvents(true)`를 호출하세요. 물체끼리 막히는 접촉은 받는 쪽의 `GenerateHitEvents`를 활성화합니다.
3. [이벤트](Scripting.md#events)에 진입과 이탈 콜백을 등록합니다. `OnCollisionHit`은 충돌이 시작될 때만 발생합니다. 계속 접촉하는 동안은 `OnCollisionStay`를 사용합니다.
4. 특정 위치를 즉시 검사할 때는 `Services.Physics.OverlapSphere` 등에 월드 위치, 반지름과 질의 채널을 전달합니다. `ignore`로 자신을 제외할 수 있고, 기본값에서 트리거는 결과에서 빠집니다. [호출 예제](../Examples/overlap.nc)를 참고하세요.
