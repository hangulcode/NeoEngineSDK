float elapsed = 0.0;
this.AddEvent("OnUpdate", fn(float dt)->void {
    elapsed += dt;
});
