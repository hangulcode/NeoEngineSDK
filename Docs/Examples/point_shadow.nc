// 프로젝트에서 점광원 그림자를 켜고 초기화할 때 한 번 호출한다.
GameLight CreateLantern(Vector3 position)
{
    GameLight lamp = Services.Scene.CreateLight(LightType.Point);
    lamp.Position = position;
    lamp.LightRange = 5.0;
    lamp.LightColor = Vector3(1.0, 0.55, 0.21);
    lamp.LightIntensity = 1.5;
    lamp.LightPriority = 10;
    lamp.CastShadow = true;
    // 중심에서 받침 끝까지 0.37인 등기구의 예다. 덮개가 없는 광원은 기본값 0을 유지한다.
    lamp.PointShadowNear = 0.38;
    return lamp;
}

// 장면 시작 때 주인공을 넘기고 추적을 해제할 때 null을 넘긴다.
void TrackLanternShadows(GameObject hero)
{
    Services.Render.SetPointShadowTarget(hero);
}
