# 렌더링과 재질

## 좌표와 카메라

`Services.Scene.WorldToScreen`은 주 카메라를 사용해 게임 화면 왼쪽 위 기준의 픽셀 X, Y와 뷰 깊이 Z를 돌려줍니다. 창 크기와 게임 화면 크기가 다를 수 있습니다. 여러 좌표는 [일괄 변환](Usage.md#projection)으로 처리하세요. [GameCamera](../API/NeoEngine.md#gamecamera)와 [GameRenderCamera](../API/NeoEngine.md#gamerendercamera)는 상속 관계입니다.

## 모델의 표시 순서

모델 `.mdl`의 각 부품에 재질 `.nmt`를 지정하고 재질에서 셰이더와 텍스처를 선택합니다. 불투명 부품과 반투명 부품이 섞인 경우 반투명 부품의 `renderQueue`에 맞춰 그립니다. 서로 다른 큐의 반투명 재질은 별도로 정렬됩니다. 가려지는 문제를 조사할 때는 큐 번호와 함께 깊이 검사, 깊이 쓰기 및 블렌딩을 확인하세요.

`SetMaterialParamVector4`는 지정한 이름에 맞는 재질을 갱신합니다. 이름이 없는 부품은 건너뛰며 하나라도 반영하면 true입니다. [재질 호출 예](../Examples/material.nc)에서 첫 인자로 실제 모델을 전달하세요. 실패하면 셰이더의 변수명과 타입부터 확인하세요.

## 품질과 성능

`Rendering.AmbientOcclusion`의 `CreaseStrength`는 오목한 모서리의 강조 강도입니다. 재질별 `CreaseScale`이 0이면 해당 재질의 모서리 강조를 끕니다. 기본 AO와 모서리 강조를 구분해 같은 카메라에서 비교하세요. [프레임 제한](Usage.md#fps)과 수직 동기화는 따로 설정합니다. 화면을 갱신할 때 이미 만든 모델과 배열을 재사용하고 필요할 때만 재질을 변경하세요.
