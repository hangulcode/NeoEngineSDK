bool SetTint(GameModel model, Vector4 color) {
    if (model == null) return false;
    return model.SetMaterialParamVector4("Tint", color);
}
