// 씬에 배치한 UI는 시작할 때 한 번 찾는다. 매 프레임 검색할 필요가 없다.
UICanvas canvas = (this as GameCamera).Canvas;
UIWidget menu = canvas.FindChildByRID(10) as UIWidget;
UIWidget voyage = canvas.FindChildByRID(20) as UIWidget;
UIButton start = canvas.FindChildByRID(101) as UIButton;
UIButton settings = canvas.FindChildByRID(102) as UIButton;
UIButton quit = canvas.FindChildByRID(103) as UIButton;
UIText subtitle = canvas.FindChildByRID(13) as UIText;
UIPicture badge = canvas.FindChildByRID(22) as UIPicture;
UIText captain = canvas.FindChildByRID(23) as UIText;
UIProgress hull = canvas.FindChildByRID(24) as UIProgress;
UIText meter = canvas.FindChildByRID(25) as UIText;

// 선택 실습으로 아틀라스를 만든 경우에만 해당 글자를 사용한다.
if (subtitle.Font == "harbor_ko") {
    subtitle.Text = "마지막 등대를 밝혀 주세요";
    start.Text = "항해 시작";
    settings.Text = "설정";
    quit.Text = "종료";
}
if (subtitle.Font == "harbor_world") subtitle.Text = "등대   灯台   灯塔   燈塔   Beacon";
Services.Log("FirstUI ready font=" .. subtitle.Font);

Vector4 ink = Vector4(0.04,0.12,0.20,1);
Vector4 ocean = Vector4(0.09,0.22,0.31,1);
Vector4 gold = Vector4(1,0.80,0.47,1);
Vector4 mist = Vector4(0.70,0.88,0.90,1);
Vector2 origin = Vector2(0,0);
Vector2 middle = Vector2(0.5,0.5);

// 나머지 창은 스크립트로 만든다. 같은 앵커를 두 번 주면 고정 크기다.
void place(UIWidget w, float x, float y, float width, float height) {
    w.SetUILayout(Vector4(x,y,width,height), origin, origin, origin);
}
UIPanel panel(GameObject parent, string name) {
    return Services.Scene.Create(parent, name, "UI_Panel") as UIPanel;
}
UIText label(UIWidget parent, string name, string text, float y, int size) {
    UIText w = Services.Scene.Create(parent, name, "UI_Text") as UIText;
    place(w,40,y,500,56);
    w.SetTextAlignment(UIAlignment.Center, UIAlignment.Center);
    w.FontSize = size;
    w.FontColor = mist;
    w.Text = text;
    w.PassClick = true;
    return w;
}
void highlight(UIButton w, Vector4 normal, Vector4 hover) {
    w.AddEvent("OnPointerEnter", fn()->void { w.FillColor = hover; });
    w.AddEvent("OnPointerLeave", fn()->void { w.FillColor = normal; });
}
UIButton button(UIWidget parent, string name, string text, float x, float y, bool primary) {
    UIButton w = Services.Scene.Create(parent, name, "UI_Button") as UIButton;
    place(w,x,y,238,68);
    w.FontSize = 28;
    w.Text = text;
    if (primary) {
        w.FontColor = ink;
        w.FillColor = gold;
        highlight(w,gold,Vector4(1,0.9,0.65,1));
    } else {
        w.FontColor = mist;
        w.FillColor = ocean;
        highlight(w,ocean,Vector4(0.15,0.34,0.44,1));
    }
    return w;
}
highlight(start, gold, Vector4(1,0.9,0.65,1));
highlight(settings, ocean, Vector4(0.15,0.34,0.44,1));
highlight(quit, ocean, Vector4(0.15,0.34,0.44,1));

// 마지막 자식으로 만든 가림막은 빈 곳에서도 클릭을 받는다.
UIPanel shade = panel(canvas,"ModalLayer");
shade.SetUILayout(Vector4(0,0,0,0), origin, Vector2(1,1), origin);
shade.FillColor = Vector4(0.01,0.04,0.10,0.72);
shade.PassClick = false;
UIPanel dialog(string name, string heading, float height) {
    UIPanel w = panel(shade,name);
    w.SetUILayout(Vector4(0,0,580,height), middle, middle, middle);
    w.FillColor = ink;
    w.Active = false;
    UIPanel line = panel(w,"Accent");
    place(line,0,0,580,5);
    line.FillColor = gold;
    UIText title = label(w,"Heading",heading,32,42);
    title.Font = "system";
    title.FontColor = gold;
    return w;
}
UIPanel audio = dialog("Audio","Settings",454);
UIPanel profile = dialog("Profile","New captain",516);
UIPanel confirm = dialog("Confirm","Quit game?",298);
shade.Active = false;
void openDialog(UIPanel target) {
    shade.Active = true;
    target.Active = true;
    target.UIPosition = Vector2(0,18);
    target.TweenUIPosition(Vector2(0,0),0.16,TweenEase.OutCubic);
    Services.Log("FirstUI open " .. target.Name);
}
void closeDialog(UIPanel target) {
    target.Active = false;
    shade.Active = false;
}

// 설정 창을 열 때 원래 값을 보관한다. 취소하면 원래 쓰던 값으로 복구한다.
float previous = 1.0;
bool numbers = true;
bool pending = true;
UIButton toggle = button(audio,"Numbers","",40,244,false);
place(toggle,40,244,500,68);
void showOption(bool value) {
    pending = value;
    if (pending) toggle.Text = "Hull numbers     ON";
    else toggle.Text = "Hull numbers     OFF";
}
toggle.AddEvent("OnClick", fn()->void { showOption(!pending); });
UIText volumeText = label(audio,"Percent","",105,28);
UISlider volume = Services.Scene.Create(audio,"Volume","UI_SliderCtrl") as UISlider;
place(volume,56,179,468,34);
volume.FillColor = ocean;
volume.ThumbColor = gold;
volume.AddEvent("OnValueChanged", fn(float value)->void {
    Services.Sound.SetMasterVolume(value);
    volumeText.Text = "Master volume    " .. int(100*value+0.5) .. "%";
});
settings.AddEvent("OnClick", fn()->void {
    previous = Services.Sound.GetMasterVolume();
    showOption(numbers);
    openDialog(audio);
    volume.Value = previous;
});
button(audio,"Cancel","Cancel",40,346,false).AddEvent("OnClick", fn()->void {
    Services.Sound.SetMasterVolume(previous);
    Services.Log("FirstUI restore " .. Services.Sound.GetMasterVolume());
    closeDialog(audio);
});
button(audio,"Apply","Apply",302,346,true).AddEvent("OnClick", fn()->void {
    numbers = pending;
    meter.Active = numbers;
    Services.Log("FirstUI volume " .. Services.Sound.GetMasterVolume() .. " numbers " .. numbers);
    closeDialog(audio);
});

// 문양은 장식이다. 양옆 단추를 눌러 그림을 바꾼다.
string crest = "";
UIPicture preview = Services.Scene.Create(profile,"Crest","UI_Picture") as UIPicture;
place(preview,229,221,122,122);
preview.PassClick = true;
UIText emblem = label(profile,"Emblem","",342,24);
void selectCrest(int index) {
    if (index == 0) { crest = "textures/sail.png"; emblem.Text = "Sail"; }
    if (index == 1) { crest = "textures/north.png"; emblem.Text = "North star"; }
    if (index == 2) { crest = "textures/moon.png"; emblem.Text = "Moon"; }
    preview.Picture = crest;
}
int choice = 0;
selectCrest(choice);
UIButton left = button(profile,"Previous","<",102,247,false);
UIButton right = button(profile,"Next",">",406,247,false);
place(left,102,247,72,68);
place(right,406,247,72,68);
left.AddEvent("OnClick", fn()->void { choice = (choice+2)%3; selectCrest(choice); });
right.AddEvent("OnClick", fn()->void { choice = (choice+1)%3; selectCrest(choice); });
UIInput nameBox = Services.Scene.Create(profile,"Name","UI_Input") as UIInput;
place(nameBox,40,122,500,68);
nameBox.FillColor = ocean;
nameBox.FontSize = 32;
nameBox.SetTextAlignment(UIAlignment.Center,UIAlignment.Center);
nameBox.Text = "Marin";
start.AddEvent("OnClick", fn()->void { openDialog(profile); });
button(profile,"Back","Back",40,406,false).AddEvent("OnClick", fn()->void { closeDialog(profile); });

// 항해 중의 체력 표시. 값이 바뀔 때만 막대와 문구를 갱신한다.
int hp = 100;
void setHull(int value) {
    hp = value;
    if (hp < 0) hp = 0;
    if (hp > 100) hp = 100;
    hull.Value = hp / 100.0;
    meter.Text = "HULL     " .. hp .. " / 100";
    Services.Log("FirstUI hull " .. hp);
}
button(profile,"Sail","Set sail",302,406,true).AddEvent("OnClick", fn()->void {
    captain.Text = nameBox.Text;
    if (captain.Text == "") captain.Text = "Marin";
    badge.Picture = crest;
    setHull(100);
    closeDialog(profile);
    menu.Active = false;
    voyage.Active = true;
    Services.Log("FirstUI voyage " .. crest);
});
canvas.FindChildByRID(26).AddEvent("OnClick", fn()->void { setHull(hp-25); });
canvas.FindChildByRID(27).AddEvent("OnClick", fn()->void { setHull(hp+25); });
canvas.FindChildByRID(28).AddEvent("OnClick", fn()->void {
    voyage.Active = false;
    menu.Active = true;
    Services.Log("FirstUI home");
});

quit.AddEvent("OnClick", fn()->void { openDialog(confirm); });
label(confirm,"Question","Leave the harbor?",98,28);
button(confirm,"Stay","Cancel",40,190,false).AddEvent("OnClick", fn()->void { closeDialog(confirm); });
button(confirm,"Leave","Quit",302,190,true).AddEvent("OnClick", fn()->void { Services.Exit(); });

// 탭과 페이지를 바꿔도 같은 세 행을 재사용한다.
UIButton logbook = button(voyage,"Logbook","Ship log",0,0,false);
Vector2 topRight = Vector2(1,0);
logbook.SetUILayout(Vector4(-42,42,210,66),topRight,topRight,topRight);
UIPanel book = dialog("Book","Ship log",554);
UIButton cargo = button(book,"Cargo","Cargo",40,105,false);
UIButton routes = button(book,"Routes","Routes",302,105,false);
UIText rowA = label(book,"RowA","",200,29);
UIText rowB = label(book,"RowB","",272,29);
UIText rowC = label(book,"RowC","",344,29);
UIButton turn = button(book,"Turn","",40,446,false);
UIButton done = button(book,"Done","Close",302,446,true);
list<string> entries = [
    "Lamp oil     x 3", "Canvas     x 2", "Fresh water     x 8",
    "Rope     x 4", "Signal flags     x 6", "Brass compass     x 1",
    "1    Old harbor", "2    Copper bay", "3    Misty strait",
    "4    Moon island", "5    North point", "6    The last beacon"
];
int tab = 0;
int page = 0;
void readPage(int category, int index) {
    tab = category;
    page = index;
    int first = tab*6 + page*3;
    rowA.Text = entries[first];
    rowB.Text = entries[first+1];
    rowC.Text = entries[first+2];
    cargo.FontColor = mist;
    routes.FontColor = mist;
    if (tab == 0) cargo.FontColor = gold;
    else routes.FontColor = gold;
    if (page == 0) turn.Text = "Next    1 / 2";
    else turn.Text = "Back    2 / 2";
    Services.Log("FirstUI book " .. rowA.Text);
}
logbook.AddEvent("OnClick", fn()->void { readPage(0,0); openDialog(book); });
cargo.AddEvent("OnClick", fn()->void { readPage(0,0); });
routes.AddEvent("OnClick", fn()->void { readPage(1,0); });
turn.AddEvent("OnClick", fn()->void { readPage(tab,1-page); });
done.AddEvent("OnClick", fn()->void { closeDialog(book); });
