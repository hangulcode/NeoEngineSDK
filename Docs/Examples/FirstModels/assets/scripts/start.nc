import math;

GameObject root = Services.Scene.GetRoot();
GameLight sun = Services.Scene.CreateLight(LightType.Directional);
sun.LightFollowSky = false;
sun.LightDirection = Vector3(-0.32,-0.64,-1);
sun.LightIntensity = 1.18;

GameObject sky = root.CreateGameObject("Studio");
sky.EnsureDynamicQuadBatch();
sky.SetMaterial("materials/studio.nmt");
sky.AddQuad(
    Vector3(-1,-1,0), Vector3(1,-1,0), Vector3(1,1,0), Vector3(-1,1,0),
    Vector2(0,1), Vector2(1,1), Vector2(1,0), Vector2(0,0));

GameParticle dust = root.CreateEffect("effects/dust.sfx");
dust.PlayEffect();

// 중앙은 한 개씩 그린다. 양쪽은 같은 모델을 두 사본씩 묶는다.
GameModel stand = root.CreateModel("Plinth", "models/plinth.mdl");
stand.Position = Vector3(0,-1.33,0);
GameModel moth = root.CreateModel("Wings", "models/wings.mdl");
moth.Position = Vector3(0,0.25,0);
bool playing = moth.SetAnimation("Flutter", true);

GameModelInstance stands = root.CreateModelInstance("Plinths", "models/plinth.mdl");
GameModelInstance wings = root.CreateModelInstance("Moths", "models/wings.mdl");
array<float> bases = array<float>(12, 0.0);
array<float> poses = array<float>(22, 0.0);
for (int i in 0,2) {
    int b = i * 6;
    int p = i * 11;
    float x = -2.85 + 5.7 * i;
    int color = math.ColorARGB(1,0.22,0.94,1);
    if (i == 1) color = math.ColorARGB(1,1,0.36,0.7);

    // 위치, Y축 회전, 배율, 색
    bases[b] = x;
    bases[b + 1] = -1.12;
    bases[b + 3] = 0.22;
    bases[b + 4] = 0.74;
    bases[b + 5] = color;

    // 위치, 단위 쿼터니언, 배율, 색, 시작 시각, 속도
    poses[p] = x;
    poses[p + 1] = 0.18;
    poses[p + 4] = 0.2 - 0.4 * i;
    poses[p + 6] = 0.979796;
    poses[p + 7] = 0.72;
    poses[p + 8] = color;
    poses[p + 9] = i * 0.65;
    poses[p + 10] = 0.8 + 0.45 * i;
}
// 인스턴스 목록은 한 번만 등록한다. 이후 본 갱신은 엔진이 처리한다.
int fixedCount = stands.UpdateModelInstances(bases, 2, 6);
int wingCount = wings.UpdateModelInstancesQuat(poses, 2, 11, "Flutter");
Services.Log("FirstModels animation=" .. playing .. " static=" .. fixedCount .. " skin=" .. wingCount);

// 키 상태가 바뀔 때만 색을 갱신한다. 나비는 서서히 바꾸고 받침대는 즉시 바꾼다.
bool tinted = false;
this.AddEvent("OnUpdate", fn(float dt)->void {
    bool held = Services.Input.GetKey(KeyCode.Space);
    if (held == tinted) return;
    tinted = held;
    Vector3 tint = Vector3(1,1,1);
    if (held) tint = Vector3(0.12,1,0.7);
    stand.Color = Vector4(tint.x,tint.y,tint.z,1);
    stands.Color = stand.Color;
    moth.TweenColorRGB(tint,0.3);
    wings.TweenColorRGB(tint,0.3);
});
