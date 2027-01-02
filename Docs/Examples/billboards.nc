import math;
array<Vector4> spots = array<Vector4>(64, Vector4(0,0,0,0));
array<int> tints = array<int>(64, math.ColorARGB(1.0,1.0,0.75,0.3));

// 전용 오브젝트에 재질을 지정하고, 카메라를 갱신한 뒤 이 함수를 호출한다.
int DrawLights(GameObject layer, Vector3 center, float radius)
{
    // 위치 배열의 네 번째 성분은 빌보드의 반경이다.
    spots[0] = Vector4(center.x, center.y, center.z, radius);
    layer.ClearQuads();
    return layer.AddBillboards(spots, tints, 1);
}
