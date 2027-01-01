import math;

GameCamera camera = this as GameCamera;
camera.Orthographic = true;
camera.OrthoHeight = 6.0;
GameObject root = Services.Scene.GetRoot();

GameObject backdrop = root.CreateGameObject("Backdrop");
backdrop.EnsureDynamicQuadBatch();
backdrop.SetMaterial("materials/backdrop.nmt");
backdrop.AddQuad(
    Vector3(-1,-1,0), Vector3(1,-1,0), Vector3(1,1,0), Vector3(-1,1,0),
    Vector2(0,1), Vector2(1,1), Vector2(1,0), Vector2(0,0));

// 정점과 재질은 한 번만 준비한다. 왼쪽 위가 UV (0, 0)이다.
GameObject dial = root.CreateGameObject("Compass");
dial.EnsureDynamicQuadBatch();
dial.SetMaterial("materials/compass.nmt");
dial.AddQuadColor(
    Vector3(-1.6,-1.6,0), Vector3(1.6,-1.6,0), Vector3(1.6,1.6,0), Vector3(-1.6,1.6,0),
    Vector2(0,1), Vector2(1,1), Vector2(1,0), Vector2(0,0),
    math.ColorARGB(1,1,1,1));

float seconds = 0.0;
float angle = 0.0;
this.AddEvent("OnUpdate", fn(float dt)->void {
    seconds += dt;
    if (Services.Input.GetKey(KeyCode.Left)) angle += dt * 2.0;
    if (Services.Input.GetKey(KeyCode.Right)) angle -= dt * 2.0;
    dial.Rotation = Vector3(0,0,angle + 0.14 * math.sin(seconds));
    dial.Position = Vector3(0,0.11 * math.sin(seconds * 2.0),0);
});
Services.Log("First2D ready");
