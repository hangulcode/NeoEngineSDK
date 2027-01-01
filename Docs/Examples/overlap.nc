list<OverlapHit> Nearby(Vector3 point, PhysicsChannel channel) {
    return Services.Physics.OverlapSphere(point, 2.0, channel, this, false);
}
