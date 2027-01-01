Services.Log("FirstGame ready");
int ticks = 0;
this.AddEvent("OnUpdate", fn(float dt)->void {
    ticks += 1;
    if (ticks == 3) Services.Log("FirstGame tick 3");
});
