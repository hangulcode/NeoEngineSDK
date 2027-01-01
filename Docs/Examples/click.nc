UIElement button = this.FindChildByRID(100);
if (button != null) {
    button.AddEvent("OnClick", fn()->void { Services.Log("Clicked"); });
}
