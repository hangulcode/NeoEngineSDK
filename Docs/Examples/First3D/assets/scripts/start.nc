GameObject root = Services.Scene.GetRoot();
GameObject backdrop = root.CreateGameObject("Backdrop");
backdrop.EnsureDynamicQuadBatch();
backdrop.SetMaterial("materials/backdrop.nmt");
backdrop.AddQuad(
    Vector3(-1,-1,0), Vector3(1,-1,0), Vector3(1,1,0), Vector3(-1,1,0),
    Vector2(0,1), Vector2(1,1), Vector2(1,0), Vector2(0,0));

GameLight sun = Services.Scene.CreateLight(LightType.Directional);
sun.LightFollowSky = false;
sun.LightColor = Vector3(1.0, 0.95, 0.9);
sun.LightIntensity = 1.2;
sun.LightDirection = Vector3(0.65, -1.0, -0.5);

GameModel crystal = root.CreateModel("Crystal", "models/crystal.mdl");
// 점을 찍어 보석을 선택할 수 있도록 중심에 구형 충돌체를 둔다.
crystal.SetPhysicsSphere(1.08, 0.0, PhysicsMotionType.Kinematic);
bool pressed = false;
bool picked = false;
float angle = 0.0;
bool warm = false;
this.AddEvent("OnUpdate", fn(float dt)->void {
    angle += dt * 0.72;
    crystal.Rotation = Vector3(0.35, angle, 0.12);

    // 누른 순간에만 광선을 쏜다. 선택이 달라질 때만 재질 값을 쓴다.
    bool down = Services.Input.GetKey(KeyCode.MouseLeft);
    if (down && !pressed) {
        Vector2 pixel = Vector2(Services.Input.GetMouseX(), Services.Input.GetMouseY());
        RaycastHit hit = Services.Physics.RaycastScreen(pixel, PhysicsChannel.Projectile);
        picked = hit.Hit && hit.Object == crystal;
    }
    pressed = down;
    bool held = Services.Input.GetKey(KeyCode.Space) || (down && picked);
    if (held != warm) {
        warm = held;
        if (warm) crystal.SetMaterialParamVector4("Tint", Vector4(1.0,0.24,0.045,1.0));
        else crystal.SetMaterialParamVector4("Tint", Vector4(0.025,0.58,0.95,1.0));
    }
});
Services.Log("First3D ready");
