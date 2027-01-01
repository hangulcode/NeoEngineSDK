GameCamera camera = Services.Scene.MainCamera;
if (camera != null) {
    camera.BackgroundColor = Vector4(0.2, 0.6, 0.8, 1);
    Services.Log("Background enabled=" .. camera.UseBackgroundColor);
}
