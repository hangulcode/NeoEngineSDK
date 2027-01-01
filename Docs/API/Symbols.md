# 구조체와 상수

[API 목록](NeoEngine.md) · [사용 안내](../README.md)

## 전역 객체

`GameObject this`

`Services Services`

## 구조체

### LinkHit

`bool Hit` · `Vector2 Point`

### GroundHit

`bool Hit` · `Vector3 Normal`

### HeightHit

`bool Hit` · `float Height`

### RaycastHit

`bool Hit` · `GameObject Object` · `Vector3 Point` · `Vector3 Normal` · `float Distance` · `PhysicsChannel ObjectType` · `bool IsTrigger`

### OverlapHit

`GameObject Object` · `Vector3 Point` · `Vector3 Normal` · `float PenetrationDepth` · `PhysicsChannel ObjectType` · `bool IsTrigger`

## 열거형

### KeyCode

```text
KeyCode.None = 0
KeyCode.MouseLeft = 1
KeyCode.MouseRight = 2
KeyCode.MouseMiddle = 4
KeyCode.Cancel = 3
KeyCode.Backspace = 8
KeyCode.Tab = 9
KeyCode.Clear = 12
KeyCode.Enter = 13
KeyCode.Shift = 16
KeyCode.Ctrl = 17
KeyCode.Alt = 18
KeyCode.Pause = 19
KeyCode.CapsLock = 20
KeyCode.Kana = 21
KeyCode.ImeOn = 22
KeyCode.Junja = 23
KeyCode.Final = 24
KeyCode.Hanja = 25
KeyCode.ImeOff = 26
KeyCode.Escape = 27
KeyCode.Convert = 28
KeyCode.Nonconvert = 29
KeyCode.Accept = 30
KeyCode.ModeChange = 31
KeyCode.Space = 32
KeyCode.PageUp = 33
KeyCode.PageDown = 34
KeyCode.End = 35
KeyCode.Home = 36
KeyCode.Left = 37
KeyCode.Up = 38
KeyCode.Right = 39
KeyCode.Down = 40
KeyCode.Select = 41
KeyCode.Print = 42
KeyCode.Execute = 43
KeyCode.PrintScreen = 44
KeyCode.Insert = 45
KeyCode.Delete = 46
KeyCode.Help = 47
KeyCode.Digit0 = 48
KeyCode.Digit1 = 49
KeyCode.Digit2 = 50
KeyCode.Digit3 = 51
KeyCode.Digit4 = 52
KeyCode.Digit5 = 53
KeyCode.Digit6 = 54
KeyCode.Digit7 = 55
KeyCode.Digit8 = 56
KeyCode.Digit9 = 57
KeyCode.A = 65
KeyCode.B = 66
KeyCode.C = 67
KeyCode.D = 68
KeyCode.E = 69
KeyCode.F = 70
KeyCode.G = 71
KeyCode.H = 72
KeyCode.I = 73
KeyCode.J = 74
KeyCode.K = 75
KeyCode.L = 76
KeyCode.M = 77
KeyCode.N = 78
KeyCode.O = 79
KeyCode.P = 80
KeyCode.Q = 81
KeyCode.R = 82
KeyCode.S = 83
KeyCode.T = 84
KeyCode.U = 85
KeyCode.V = 86
KeyCode.W = 87
KeyCode.X = 88
KeyCode.Y = 89
KeyCode.Z = 90
KeyCode.LeftWin = 91
KeyCode.RightWin = 92
KeyCode.Apps = 93
KeyCode.Sleep = 95
KeyCode.NumPad0 = 96
KeyCode.NumPad1 = 97
KeyCode.NumPad2 = 98
KeyCode.NumPad3 = 99
KeyCode.NumPad4 = 100
KeyCode.NumPad5 = 101
KeyCode.NumPad6 = 102
KeyCode.NumPad7 = 103
KeyCode.NumPad8 = 104
KeyCode.NumPad9 = 105
KeyCode.Multiply = 106
KeyCode.Add = 107
KeyCode.Separator = 108
KeyCode.Subtract = 109
KeyCode.Decimal = 110
KeyCode.Divide = 111
KeyCode.F1 = 112
KeyCode.F2 = 113
KeyCode.F3 = 114
KeyCode.F4 = 115
KeyCode.F5 = 116
KeyCode.F6 = 117
KeyCode.F7 = 118
KeyCode.F8 = 119
KeyCode.F9 = 120
KeyCode.F10 = 121
KeyCode.F11 = 122
KeyCode.F12 = 123
KeyCode.F13 = 124
KeyCode.F14 = 125
KeyCode.F15 = 126
KeyCode.F16 = 127
KeyCode.F17 = 128
KeyCode.F18 = 129
KeyCode.F19 = 130
KeyCode.F20 = 131
KeyCode.F21 = 132
KeyCode.F22 = 133
KeyCode.F23 = 134
KeyCode.F24 = 135
KeyCode.NumLock = 144
KeyCode.ScrollLock = 145
KeyCode.OemNecEqual = 146
KeyCode.OemFjMasshou = 147
KeyCode.OemFjTouroku = 148
KeyCode.OemFjLoya = 149
KeyCode.OemFjRoya = 150
KeyCode.LeftShift = 160
KeyCode.RightShift = 161
KeyCode.LeftCtrl = 162
KeyCode.RightCtrl = 163
KeyCode.LeftAlt = 164
KeyCode.RightAlt = 165
KeyCode.BrowserBack = 166
KeyCode.BrowserForward = 167
KeyCode.BrowserRefresh = 168
KeyCode.BrowserStop = 169
KeyCode.BrowserSearch = 170
KeyCode.BrowserFavorites = 171
KeyCode.BrowserHome = 172
KeyCode.VolumeMute = 173
KeyCode.VolumeDown = 174
KeyCode.VolumeUp = 175
KeyCode.MediaNextTrack = 176
KeyCode.MediaPrevTrack = 177
KeyCode.MediaStop = 178
KeyCode.MediaPlayPause = 179
KeyCode.LaunchMail = 180
KeyCode.LaunchMediaSelect = 181
KeyCode.LaunchApp1 = 182
KeyCode.LaunchApp2 = 183
KeyCode.Oem1 = 186
KeyCode.OemPlus = 187
KeyCode.OemComma = 188
KeyCode.OemMinus = 189
KeyCode.OemPeriod = 190
KeyCode.Oem2 = 191
KeyCode.Oem3 = 192
KeyCode.AbntC1 = 193
KeyCode.AbntC2 = 194
KeyCode.Oem4 = 219
KeyCode.Oem5 = 220
KeyCode.Oem6 = 221
KeyCode.Oem7 = 222
KeyCode.Oem8 = 223
KeyCode.OemAx = 225
KeyCode.Oem102 = 226
KeyCode.IcoHelp = 227
KeyCode.Ico00 = 228
KeyCode.Process = 229
KeyCode.IcoClear = 230
KeyCode.Packet = 231
KeyCode.OemReset = 233
KeyCode.OemJump = 234
KeyCode.OemPa1 = 235
KeyCode.OemPa2 = 236
KeyCode.OemPa3 = 237
KeyCode.OemWsctrl = 238
KeyCode.OemCusel = 239
KeyCode.OemAttn = 240
KeyCode.OemFinish = 241
KeyCode.OemCopy = 242
KeyCode.OemAuto = 243
KeyCode.OemEnlw = 244
KeyCode.OemBacktab = 245
KeyCode.Attn = 246
KeyCode.Crsel = 247
KeyCode.Exsel = 248
KeyCode.Ereof = 249
KeyCode.Play = 250
KeyCode.Zoom = 251
KeyCode.Pa1 = 253
KeyCode.OemClear = 254
```

### LightType

```text
LightType.Point = 0
LightType.Spot = 1
LightType.Directional = 2
```

### CursorMode

```text
CursorMode.System = 0
CursorMode.Engine = 1
```

### UIAlignment

```text
UIAlignment.Start = 0
UIAlignment.Center = 1
UIAlignment.End = 2
```

### UIFillMode

```text
UIFillMode.None = 0
UIFillMode.Solid = 1
UIFillMode.LinearGradient = 2
```

### MaterialBlend

```text
MaterialBlend.Alpha = 0
MaterialBlend.Add = 1
MaterialBlend.Multiply = 2
```

### MaterialCullMode

```text
MaterialCullMode.None = 0
MaterialCullMode.Back = 1
MaterialCullMode.Front = 2
```

### GamepadButton

```text
GamepadButton.None = 0
GamepadButton.DPadUp = 1
GamepadButton.DPadDown = 2
GamepadButton.DPadLeft = 4
GamepadButton.DPadRight = 8
GamepadButton.Start = 16
GamepadButton.Back = 32
GamepadButton.LeftThumb = 64
GamepadButton.RightThumb = 128
GamepadButton.LeftShoulder = 256
GamepadButton.RightShoulder = 512
GamepadButton.A = 4096
GamepadButton.B = 8192
GamepadButton.X = 16384
GamepadButton.Y = 32768
GamepadButton.LeftTrigger = 65536
GamepadButton.RightTrigger = 131072
```

### PhysicsMotionType

```text
PhysicsMotionType.Static = 0
PhysicsMotionType.Kinematic = 1
PhysicsMotionType.Dynamic = 2
```

### TweenEase

```text
TweenEase.Linear = 0
TweenEase.OutCubic = 1
TweenEase.OutBack = 2
TweenEase.InOutCubic = 3
```

### TweenChannel

```text
TweenChannel.Scale = 0
TweenChannel.Position = 1
TweenChannel.UIPosition = 2
TweenChannel.Alpha = 3
TweenChannel.Color = 4
TweenChannel.FontColor = 5
TweenChannel.BoardColor = 6
```

### PictureFitMode

```text
PictureFitMode.Stretch = 0
PictureFitMode.Fill = 1
PictureFitMode.Contain = 2
```

### MouseButton

```text
MouseButton.None = 0
MouseButton.Left = 1
MouseButton.Right = 2
MouseButton.Middle = 4
```

### XRDevice

```text
XRDevice.Head = 0
XRDevice.LeftHand = 1
XRDevice.RightHand = 2
```

### XRHand

```text
XRHand.Left = 0
XRHand.Right = 1
```

### DebugPreview

```text
DebugPreview.None = 0
DebugPreview.Performance = 1
DebugPreview.PlanarReflection = 2
DebugPreview.ShadowAtlas = 3
DebugPreview.CascadeTint = 4
```

### CollisionPreset

```text
CollisionPreset.Custom = 0
CollisionPreset.BlockAll = 1
CollisionPreset.OverlapAll = 2
CollisionPreset.IgnoreAll = 3
CollisionPreset.Pawn = 4
CollisionPreset.Trigger = 5
CollisionPreset.WorldStatic = 6
CollisionPreset.PhysicsBody = 7
```

### CollisionEnabled

```text
CollisionEnabled.NoCollision = 0
CollisionEnabled.QueryOnly = 1
CollisionEnabled.PhysicsOnly = 2
CollisionEnabled.QueryAndPhysics = 3
```

### PhysicsChannel

```text
PhysicsChannel.WorldStatic = 0
PhysicsChannel.WorldDynamic = 1
PhysicsChannel.Pawn = 2
PhysicsChannel.PhysicsBody = 3
PhysicsChannel.Vehicle = 4
PhysicsChannel.Destructible = 5
PhysicsChannel.Projectile = 6
PhysicsChannel.Trigger = 7
PhysicsChannel.Custom0 = 8
PhysicsChannel.Custom1 = 9
PhysicsChannel.Custom2 = 10
PhysicsChannel.Custom3 = 11
PhysicsChannel.Custom4 = 12
PhysicsChannel.Custom5 = 13
PhysicsChannel.Custom6 = 14
PhysicsChannel.Custom7 = 15
```

### CollisionResponse

```text
CollisionResponse.Ignore = 0
CollisionResponse.Overlap = 1
CollisionResponse.Block = 2
```

## 전역 상수

```text
KEY_LBUTTON = 1
KEY_RBUTTON = 2
KEY_MBUTTON = 4
KEY_CANCEL = 3
KEY_BACK = 8
KEY_TAB = 9
KEY_CLEAR = 12
KEY_ENTER = 13
KEY_RETURN = 13
KEY_SHIFT = 16
KEY_CTRL = 17
KEY_CONTROL = 17
KEY_ALT = 18
KEY_MENU = 18
KEY_PAUSE = 19
KEY_CAPS_LOCK = 20
KEY_KANA = 21
KEY_HANGUL = 21
KEY_IME_ON = 22
KEY_JUNJA = 23
KEY_FINAL = 24
KEY_HANJA = 25
KEY_KANJI = 25
KEY_IME_OFF = 26
KEY_ESCAPE = 27
KEY_CONVERT = 28
KEY_NONCONVERT = 29
KEY_ACCEPT = 30
KEY_MODE_CHANGE = 31
KEY_SPACE = 32
KEY_PAGE_UP = 33
KEY_PRIOR = 33
KEY_PAGE_DOWN = 34
KEY_NEXT = 34
KEY_END = 35
KEY_HOME = 36
KEY_LEFT = 37
KEY_UP = 38
KEY_RIGHT = 39
KEY_DOWN = 40
KEY_SELECT = 41
KEY_PRINT = 42
KEY_EXECUTE = 43
KEY_PRINT_SCREEN = 44
KEY_SNAPSHOT = 44
KEY_INSERT = 45
KEY_DELETE = 46
KEY_HELP = 47
KEY_0 = 48
KEY_1 = 49
KEY_2 = 50
KEY_3 = 51
KEY_4 = 52
KEY_5 = 53
KEY_6 = 54
KEY_7 = 55
KEY_8 = 56
KEY_9 = 57
KEY_A = 65
KEY_B = 66
KEY_C = 67
KEY_D = 68
KEY_E = 69
KEY_F = 70
KEY_G = 71
KEY_H = 72
KEY_I = 73
KEY_J = 74
KEY_K = 75
KEY_L = 76
KEY_M = 77
KEY_N = 78
KEY_O = 79
KEY_P = 80
KEY_Q = 81
KEY_R = 82
KEY_S = 83
KEY_T = 84
KEY_U = 85
KEY_V = 86
KEY_W = 87
KEY_X = 88
KEY_Y = 89
KEY_Z = 90
KEY_LWIN = 91
KEY_RWIN = 92
KEY_APPS = 93
KEY_SLEEP = 95
KEY_NUMPAD0 = 96
KEY_NUMPAD1 = 97
KEY_NUMPAD2 = 98
KEY_NUMPAD3 = 99
KEY_NUMPAD4 = 100
KEY_NUMPAD5 = 101
KEY_NUMPAD6 = 102
KEY_NUMPAD7 = 103
KEY_NUMPAD8 = 104
KEY_NUMPAD9 = 105
KEY_MULTIPLY = 106
KEY_ADD = 107
KEY_SEPARATOR = 108
KEY_SUBTRACT = 109
KEY_DECIMAL = 110
KEY_DIVIDE = 111
KEY_F1 = 112
KEY_F2 = 113
KEY_F3 = 114
KEY_F4 = 115
KEY_F5 = 116
KEY_F6 = 117
KEY_F7 = 118
KEY_F8 = 119
KEY_F9 = 120
KEY_F10 = 121
KEY_F11 = 122
KEY_F12 = 123
KEY_F13 = 124
KEY_F14 = 125
KEY_F15 = 126
KEY_F16 = 127
KEY_F17 = 128
KEY_F18 = 129
KEY_F19 = 130
KEY_F20 = 131
KEY_F21 = 132
KEY_F22 = 133
KEY_F23 = 134
KEY_F24 = 135
KEY_NUM_LOCK = 144
KEY_SCROLL_LOCK = 145
KEY_OEM_NEC_EQUAL = 146
KEY_OEM_FJ_JISHO = 146
KEY_OEM_FJ_MASSHOU = 147
KEY_OEM_FJ_TOUROKU = 148
KEY_OEM_FJ_LOYA = 149
KEY_OEM_FJ_ROYA = 150
KEY_LSHIFT = 160
KEY_RSHIFT = 161
KEY_LCTRL = 162
KEY_RCTRL = 163
KEY_LALT = 164
KEY_RALT = 165
KEY_BROWSER_BACK = 166
KEY_BROWSER_FORWARD = 167
KEY_BROWSER_REFRESH = 168
KEY_BROWSER_STOP = 169
KEY_BROWSER_SEARCH = 170
KEY_BROWSER_FAVORITES = 171
KEY_BROWSER_HOME = 172
KEY_VOLUME_MUTE = 173
KEY_VOLUME_DOWN = 174
KEY_VOLUME_UP = 175
KEY_MEDIA_NEXT_TRACK = 176
KEY_MEDIA_PREV_TRACK = 177
KEY_MEDIA_STOP = 178
KEY_MEDIA_PLAY_PAUSE = 179
KEY_LAUNCH_MAIL = 180
KEY_LAUNCH_MEDIA_SELECT = 181
KEY_LAUNCH_APP1 = 182
KEY_LAUNCH_APP2 = 183
KEY_OEM_1 = 186
KEY_OEM_PLUS = 187
KEY_OEM_COMMA = 188
KEY_OEM_MINUS = 189
KEY_OEM_PERIOD = 190
KEY_OEM_2 = 191
KEY_OEM_3 = 192
KEY_ABNT_C1 = 193
KEY_ABNT_C2 = 194
KEY_OEM_4 = 219
KEY_OEM_5 = 220
KEY_OEM_6 = 221
KEY_OEM_7 = 222
KEY_OEM_8 = 223
KEY_OEM_AX = 225
KEY_OEM_102 = 226
KEY_ICO_HELP = 227
KEY_ICO_00 = 228
KEY_PROCESS = 229
KEY_ICO_CLEAR = 230
KEY_PACKET = 231
KEY_OEM_RESET = 233
KEY_OEM_JUMP = 234
KEY_OEM_PA1 = 235
KEY_OEM_PA2 = 236
KEY_OEM_PA3 = 237
KEY_OEM_WSCTRL = 238
KEY_OEM_CUSEL = 239
KEY_OEM_ATTN = 240
KEY_OEM_FINISH = 241
KEY_OEM_COPY = 242
KEY_OEM_AUTO = 243
KEY_OEM_ENLW = 244
KEY_OEM_BACKTAB = 245
KEY_ATTN = 246
KEY_CRSEL = 247
KEY_EXSEL = 248
KEY_EREOF = 249
KEY_PLAY = 250
KEY_ZOOM = 251
KEY_PA1 = 253
KEY_OEM_CLEAR = 254
CURSOR_SYSTEM = 0
CURSOR_ENGINE = 1
UI_FILL_NONE = 0
UI_FILL_SOLID = 1
UI_FILL_LINEAR_GRADIENT = 2
BLEND_ALPHA = 0
BLEND_ADD = 1
BLEND_MUL = 2
MATERIAL_CULL_NONE = 0
MATERIAL_CULL_BACK = 1
MATERIAL_CULL_FRONT = 2
GAMEPAD_DPAD_UP = 1
GAMEPAD_DPAD_DOWN = 2
GAMEPAD_DPAD_LEFT = 4
GAMEPAD_DPAD_RIGHT = 8
GAMEPAD_START = 16
GAMEPAD_BACK = 32
GAMEPAD_LEFT_THUMB = 64
GAMEPAD_RIGHT_THUMB = 128
GAMEPAD_LEFT_SHOULDER = 256
GAMEPAD_RIGHT_SHOULDER = 512
GAMEPAD_A = 4096
GAMEPAD_B = 8192
GAMEPAD_X = 16384
GAMEPAD_Y = 32768
GAMEPAD_LEFT_TRIGGER = 65536
GAMEPAD_RIGHT_TRIGGER = 131072
PHYSICS_STATIC = 0
PHYSICS_KINEMATIC = 1
PHYSICS_DYNAMIC = 2
EASE_LINEAR = 0
EASE_OUT_CUBIC = 1
EASE_OUT_BACK = 2
EASE_INOUT_CUBIC = 3
TWEEN_SCALE = 0
TWEEN_POSITION = 1
TWEEN_UIPOSITION = 2
TWEEN_ALPHA = 3
TWEEN_COLOR = 4
TWEEN_FONTCOLOR = 5
TWEEN_BOARDCOLOR = 6
```
