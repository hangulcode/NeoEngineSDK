array<Vector3> world = array<Vector3>(2, Vector3(0.0, 0.0, 0.0));
array<Vector3> screen = array<Vector3>(2, Vector3(0.0, 0.0, 0.0));
world[1] = Vector3(1.0, 0.0, 0.0);
int written = Services.Scene.WorldToScreenBatch(world, screen, 2);
