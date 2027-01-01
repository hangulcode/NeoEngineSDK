# NeoEngine 스크립트 API

메서드 318개 · 프로퍼티 116개 · 이벤트 24개 · [사용 안내](../README.md) · [구조체·열거형·상수](Symbols.md)

`Services`는 전역 서비스 객체입니다. 오브젝트 멤버는 객체를 통해 호출합니다. `this`는 현재 스크립트를 붙인 객체입니다. 부모의 멤버는 자식도 사용할 수 있습니다. 이벤트 선언 옆 문자열은 `eventName` 값입니다.

[Services](#services) · [BGM](#bgm) · [Input](#input) · [Leaderboard](#leaderboard) · [Network](#network) · [Noise](#noise) · [Physics](#physics) · [Render](#render) · [Resource](#resource) · [SaveFile](#savefile) · [Scene](#scene) · [Sound](#sound) · [TerrainGen](#terraingen) · [Text](#text) · [UserData](#userdata) · [GameCamera](#gamecamera) · [GameLight](#gamelight) · [GameModel](#gamemodel) · [GameModelInstance](#gamemodelinstance) · [GameObject](#gameobject) · [GameParticle](#gameparticle) · [GamePlanarReflection](#gameplanarreflection) · [GamePortal](#gameportal) · [GameRenderCamera](#gamerendercamera) · [GameSky](#gamesky) · [GameTerrain](#gameterrain) · [UIButton](#uibutton) · [UICanvas](#uicanvas) · [UICheckBox](#uicheckbox) · [UIComboBox](#uicombobox) · [UIElement](#uielement) · [UIImage](#uiimage) · [UIInput](#uiinput) · [UIKeyboard](#uikeyboard) · [UIPanel](#uipanel) · [UIPicture](#uipicture) · [UIProgress](#uiprogress) · [UISlider](#uislider) · [UIText](#uitext) · [UITextWidget](#uitextwidget) · [UIVideo](#uivideo) · [UIWidget](#uiwidget)

## Services

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `BGM Services.BGM` | 읽기 전용 · Controls music playlists, layers, volume and fades. |
| `void Services.Exit()` | Requests application exit or stops play in the editor. |
| `string Services.GetSystemLanguage()` | Returns the device language as a lowercase BCP 47 tag such as en-us, or an empty string if unknown. |
| `Input Services.Input` | 읽기 전용 · Reads keyboard, pointer, controller and XR input and controls the virtual mouse. |
| `Leaderboard Services.Leaderboard` | 읽기 전용 · Manages sign-in, player names, scores and ranking requests. |
| `void Services.Log(string message)` | Writes a message to the engine log. |
| `Network Services.Network` | 읽기 전용 · Provides access to the network service. |
| `Noise Services.Noise` | 읽기 전용 · Creates and samples noise fields and seeded random sequences. |
| `Physics Services.Physics` | 읽기 전용 · Queries collisions and overlaps in world or screen space. |
| `Render Services.Render` | 읽기 전용 · Controls rendering, frame limits and shared runtime textures. |
| `Resource Services.Resource` | 읽기 전용 · Reads project text assets and writes generated text in the editor. |
| `SaveFile Services.SaveFile` | 읽기 전용 · Reads and writes named save slots as text. |
| `Scene Services.Scene` | 읽기 전용 · Finds and creates scene objects, projects positions and requests scene changes. |
| `Sound Services.Sound` | 읽기 전용 · Controls sound playback, mixing and spatial audio. |
| `TerrainGen Services.TerrainGen` | 읽기 전용 · Generates terrain and manages the latest generation result. |
| `Text Services.Text` | 읽기 전용 · Configures how the text layout engine breaks lines. |
| `UserData Services.UserData` | 읽기 전용 · Stores per-user settings as named values. |

## BGM

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void Services.BGM.AddLayeredTrack(string path0, string path1)` | Adds two synchronized layers as one playlist entry. Layer indices are 0 and 1. |
| `void Services.BGM.AddTrack(string path)` | Adds an audio asset to the pending playlist as a single track. |
| `void Services.BGM.ApplyList(bool loopPlaylist = true)` | Installs the prepared playlist. Set loopPlaylist to repeat it after the last track. |
| `void Services.BGM.ClearList()` | Clears the playlist being assembled. Call ApplyList after adding tracks. |
| `int Services.BGM.CurrentAudioID()` | Returns the first layer's playback ID, or -1 if no layer is available. |
| `int Services.BGM.CurrentIndex()` | Returns the zero-based playlist track index. |
| `float Services.BGM.GetVolume()` | Returns the playlist volume before fading and layer adjustments. |
| `void Services.BGM.Next()` | Advances to the next track. |
| `void Services.BGM.Pause(float fadeTime = 0.25)` | Fades out over the specified seconds and pauses playback. |
| `void Services.BGM.Play(int startIndex = -1)` | Plays the applied playlist at a zero-based track index. The default -1 keeps the current index. |
| `void Services.BGM.Prev()` | Moves to the previous track. |
| `void Services.BGM.Resume(float fadeTime = 0.25)` | Resumes playback and fades in over the specified seconds. |
| `void Services.BGM.SetGapSeconds(float seconds)` | Sets the pause between tracks in seconds. |
| `bool Services.BGM.SetLowPassCutoff(float hz)` | Sets the cutoff for current and future music layers. Zero disables the filter. Returns false for values outside 0 to 24000 Hz. |
| `void Services.BGM.SetSubVolume(int index, bool enabled, float volume)` | Sets a zero-based layer's volume from 0 to 1 immediately. Set enabled to remember the level for later tracks. False clears the remembered level. |
| `void Services.BGM.SetTone(float gainHF)` | Sets high-frequency gain for all music layers. 1 preserves the highs and 0 attenuates them most. |
| `void Services.BGM.SetVolume(float volume)` | Sets playlist volume from 0 (silent) to 1 (full). |
| `void Services.BGM.Stop()` | Stops playlist playback. |

## Input

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void Services.Input.AddGamepadButtonEvent(string eventName, GamepadButton button, fn(GamepadButton)->void callback)` | Registers a button callback. Use OnGamepadButtonDown for a press or OnGamepadButtonUp for a release. The callback receives the button. |
| `void Services.Input.AddMouseWheelEvent(fn(float)->void callback)` | Registers a callback that receives the signed wheel movement in notches. |
| `bool Services.Input.AddVirtualMouseWheel(float delta)` | Queues signed wheel notches for the next update. Returns false without ownership. |
| `bool Services.Input.GetAnyGamepadButton(int mask)` | Returns true if any button bit in the mask is held. Combine button values with bitwise OR after converting to int. |
| `CursorMode Services.Input.GetCursorMode()` | Returns the selected cursor mode, even while virtual input overrides it. |
| `bool Services.Input.GetGamepadButton(GamepadButton button)` | Tests whether the selected button is held on the last polled gamepad. |
| `bool Services.Input.GetGamepadButtonA()` | Tests whether the A button is held on the last polled gamepad. |
| `bool Services.Input.GetGamepadDPadDown()` | Tests whether the down direction on the directional pad is held. |
| `bool Services.Input.GetGamepadDPadUp()` | Tests whether the up direction on the directional pad is held. |
| `bool Services.Input.GetGamepadLeftShoulder()` | Tests whether the left shoulder button is held. |
| `float Services.Input.GetGamepadLeftX()` | Returns the left stick's horizontal axis from -1 to 1. |
| `float Services.Input.GetGamepadLeftY()` | Returns the left stick's vertical axis from -1 to 1. |
| `float Services.Input.GetGamepadRightTrigger()` | Returns right trigger pressure from 0 (released) to 1 (fully pressed). |
| `bool Services.Input.GetKey(KeyCode key)` | Returns true while the specified key or mouse button is held down. |
| `float Services.Input.GetMouseX()` | Returns the pointer's horizontal position in game render pixels from the left edge. |
| `float Services.Input.GetMouseY()` | Returns the pointer's vertical position in game render pixels from the top edge. |
| `UIElement Services.Input.GetPointerUI()` | Returns the UI widget under the active pointer, or null if none is hit. |
| `bool Services.Input.GetXRButton(int mask)` | Returns true when any XR button bit in the mask is pressed. |
| `Vector3 Services.Input.GetXRDirection(XRDevice device)` | Returns the tracked device's forward direction in world space, along local -Z. |
| `Vector3 Services.Input.GetXRPosition(XRDevice device)` | Returns the tracked device position in world space. |
| `Vector2 Services.Input.GetXRStick(XRHand hand)` | Returns the X and Y thumbstick values for the selected hand. |
| `Vector3 Services.Input.GetXRTurnOffset(float yawRadians)` | Returns the translation needed to keep the head in place while turning by the specified yaw in radians. |
| `bool Services.Input.IsCursorVisible()` | Returns the last requested visibility, independent of where the pointer is. |
| `bool Services.Input.IsGamepadConnected()` | Returns whether the last polled gamepad is connected. |
| `bool Services.Input.IsVirtualMouse()` | Checks whether virtual input is active, regardless of owner. |
| `bool Services.Input.IsXRActive()` | Tests whether an XR session is active. |
| `bool Services.Input.IsXRTracked(XRDevice device)` | Tests whether the selected XR device has a tracked pose. Check this before using the pose. |
| `bool Services.Input.SetCursorMode(CursorMode mode)` | Selects the system or engine cursor. Returns false for an invalid mode. Virtual input temporarily uses the engine cursor. |
| `void Services.Input.SetCursorVisible(bool visible)` | Shows or hides the active game cursor, including the virtual cursor. |
| `bool Services.Input.SetVirtualMouse(Vector2 position)` | Queues movement in game pixels from the top left for the next update. Returns false without ownership. |
| `bool Services.Input.SetVirtualMouseActive(bool active)` | Claims virtual input at the current pointer position or cancels it without a click. Returns false on an ownership conflict. |
| `bool Services.Input.SetVirtualMouseButton(MouseButton button, bool down)` | Queues a press (true) or release (false). Returns false without ownership. Send the release on a later update so the press can be observed. |
| `bool Services.Input.UpdateGamepadState(int index)` | Polls a zero-based controller index and returns whether it is connected. Call once per frame before reading its state. |

## Leaderboard

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `string Services.Leaderboard.DisplayName()` | Returns the current player's cached display name. |
| `bool Services.Leaderboard.IsAdmin()` | Checks whether the signed-in player has administrator privileges. |
| `bool Services.Leaderboard.IsAuthenticated()` | Checks whether the current player is signed in. |
| `bool Services.Leaderboard.Login(fn(bool, string)->void callback)` | Starts sign-in for this device. True means the request started. The callback receives the actual success flag and display name. |
| `int Services.Leaderboard.MyBest()` | Returns the last best score received for this player without sending a request. |
| `int Services.Leaderboard.MyRank()` | Returns the last rank received for this player without sending a request. |
| `bool Services.Leaderboard.RequestMyRank(fn(bool, int, int)->void callback)` | Requests the player's rank and best score. True means the request started. The callback reports success, rank and score. |
| `bool Services.Leaderboard.RequestTop(fn(bool, string)->void callback)` | Requests top scores. True means the request started. The callback receives success and tab-separated rows. |
| `bool Services.Leaderboard.SetPlayerName(string name, fn(bool)->void callback)` | Requests a display name change. True means the request started. Check the callback for success and the returned name. |
| `bool Services.Leaderboard.SubmitScore(int score, fn(bool)->void callback)` | Sends a score. True means the request started. The callback reports the result. |
| `string Services.Leaderboard.TopRows()` | Returns cached rows separated by newlines. Tab-separated fields are rank (from 1), name, score, formatted score and a flag (1 for this player). |

## Network

직접 선언한 공개 멤버가 없습니다.

## Noise

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `float Services.Noise.At(string name, Vector2 positionXZ)` | Samples a named noise field at XZ. An unknown name returns 0. |
| `bool Services.Noise.Define(string name, float add, float scale, float spreadX, float spreadZ, int seed, int octaves, float persistence, float lacunarity, bool eased = true)` | Registers a named 2D noise field. Spread controls feature size, persistence scales amplitude per octave and lacunarity scales frequency. Use a nonempty name, nonzero spreads and at least one octave. |
| `int Services.Noise.Map2D(string name, array<float> output, int x0, int z0, int width, int height, int stride = 1)` | Writes width times height samples in row order. Stride is sample spacing in the world. Returns the written count, or 0 for an unknown field or insufficient output space. |
| `int Services.Noise.Map2DPersist(string name, array<float> output, int x0, int z0, int width, int height, array<float> persistence, int stride = 1)` | Samples a rectangle with one persistence value per cell. Stride is world spacing. Returns the written count or 0 if the field or either buffer is unavailable. |
| `int Services.Noise.PcgRange(string name, int min, int max)` | Draws an integer between inclusive bounds. Returns 0 for an unknown sequence or min if max is smaller. |
| `bool Services.Noise.PcgSeed(string name, int seed)` | Creates or resets a named pseudo-random sequence. Returns false for an empty name. |

## Physics

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `RaycastHit Services.Physics.BoxCast(Vector3 start, Vector3 direction, float maxDistance, Vector3 halfExtents, PhysicsChannel queryChannel, Vector3 rotationEuler, GameObject ignore = null, bool includeTriggers = false)` | Sweeps a box along a world direction. Use half dimensions and Euler rotation in radians. Check Hit before reading the contact. |
| `RaycastHit Services.Physics.CapsuleCast(Vector3 start, Vector3 direction, float maxDistance, float radius, float halfHeight, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Sweeps a vertical capsule in world space. Half-height excludes the rounded ends. Check Hit before using the result. |
| `RaycastHit Services.Physics.CapsuleCastScreen(Vector2 position, float radius, float halfHeight, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Sweeps a vertical capsule along a camera ray through a game pixel. Dimensions are in world units. Check Hit for a miss. |
| `list<OverlapHit> Services.Physics.OverlapBox(Vector3 position, Vector3 halfExtents, PhysicsChannel queryChannel, Vector3 rotationEuler, GameObject ignore = null, bool includeTriggers = false)` | Returns overlaps with an oriented box at a world position. Use half dimensions and Euler rotation in radians. |
| `list<OverlapHit> Services.Physics.OverlapCapsule(Vector3 position, float radius, float halfHeight, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Returns overlaps with a vertical capsule at a world position. Half-height excludes its rounded ends. |
| `list<OverlapHit> Services.Physics.OverlapSphere(Vector3 position, float radius, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Returns overlaps with a sphere at a world position. Radius is in world units. Triggers are excluded by default. |
| `RaycastHit Services.Physics.Raycast(Vector3 start, Vector3 direction, float maxDistance, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Casts a world-space ray up to maxDistance on the query channel. Check Hit before using the result. Pass an object to ignore it. Triggers are excluded by default. |
| `list<RaycastHit> Services.Physics.RaycastAll(Vector3 start, Vector3 direction, float maxDistance, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Returns all ray hits within maxDistance in world units. Use ignore to skip one object and includeTriggers to include sensors. |
| `RaycastHit Services.Physics.RaycastScreen(Vector2 position, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Casts from the main camera through a game pixel to its far plane. The origin is top left. Check Hit before using the result. Triggers are excluded by default. |
| `list<RaycastHit> Services.Physics.RaycastScreenAll(Vector2 position, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Returns all hits along the main camera ray through a game pixel. Coordinates start at the top left. |
| `RaycastHit Services.Physics.SphereCast(Vector3 start, Vector3 direction, float maxDistance, float radius, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Sweeps a sphere along a world direction. Radius and travel distance are in world units. Check Hit before using the result. |
| `RaycastHit Services.Physics.SphereCastScreen(Vector2 position, float radius, PhysicsChannel queryChannel, GameObject ignore = null, bool includeTriggers = false)` | Sweeps a sphere through the given game pixel along the main camera ray. Radius is in world units. Check Hit for a miss. |

## Render

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void Services.Render.CaptureInstanceDrawProfile()` | Requests a capture of instance rendering statistics. |
| `void Services.Render.CreateShadowMap()` | Requests creation of shadow map resources using project settings. |
| `bool Services.Render.CreateTexture(string name)` | Creates a transparent shared texture or keeps an existing one. Repeated calls preserve its pixels. Pass a nonempty name without a colon. Use runtime:name only when binding a material. |
| `int Services.Render.GetFrameLimit()` | Returns the requested game FPS cap, or 0 for unlimited. |
| `bool Services.Render.GetVSync()` | Returns the requested player synchronization setting. [요청값과 화면 표시](../NeoEngine/Usage.md#vsync) |
| `bool Services.Render.IsEnableShadow()` | Checks whether shadows are enabled. Returns false if shadow resources failed to initialize. |
| `bool Services.Render.ReleaseTexture(string name)` | Removes the scene's reference by bare name. Existing materials keep the old texture. Returns false if the name is unregistered. |
| `bool Services.Render.SetAmbientLight(Vector3 color)` | Sets skybox ambient RGB, clamped to [0, 1]. Returns false for a gradient sky or no sky. |
| `void Services.Render.SetDebugPreview(DebugPreview mode)` | Selects a rendering diagnostic overlay. Use None to hide it. |
| `void Services.Render.SetEnableShadow(bool enabled)` | Requests runtime shadows. Project settings and graphics support also determine availability. |
| `void Services.Render.SetFrameLimit(int fps)` | Caps game FPS in the PC player and during editor Play. Zero or a negative value restores the unlimited default. Stop clears the cap. Positive values are clamped to 10 through 1000. [적용 범위](../NeoEngine/Usage.md#fps) |
| `void Services.Render.SetPlanarReflectionPreview(bool enabled)` | Shows or hides the planar reflection capture on screen. |
| `void Services.Render.SetPointShadowTarget(GameObject target)` | Ranks visible point shadow lights around the active object's world position. Call once per scene. Null, inactive or destroyed targets use the main camera. |
| `bool Services.Render.SetTexturePixels(string name, int width, int height, array32<int> pixels, int offset)` | Queues shared RGBA8 pixels. False means the scene does not own this name. Resizing keeps all material bindings. Use the bare name, dimensions 1 to 4096 and an offset in ColorARGB pixels, top row first. |
| `void Services.Render.SetUnderwater(float amount, float visibility)` | Sets underwater intensity from 0 to 1. A positive visibility updates the viewing distance. |
| `void Services.Render.SetVSync(bool enabled)` | Requests vertical synchronization in the player. The editor ignores the setting. [요청값과 화면 표시](../NeoEngine/Usage.md#vsync) |
| `void Services.Render.SetWind(Vector2 directionXZ, float strength, float gust)` | Sets a normalized horizontal wind direction, sway strength and gust variation from 0 to 1. |

## Resource

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `string Services.Resource.LoadText(string path)` | Reads a project asset as text, stripping a UTF-8 BOM. Returns null if the file cannot be read. |
| `bool Services.Resource.SaveText(string path, list<string> lines)` | Writes text lines to a project resource in the editor workspace. Returns whether the write succeeded. |

## SaveFile

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool Services.SaveFile.Delete(string name)` | Deletes the named save slot. Check GetLastError if it fails. |
| `bool Services.SaveFile.Exists(string name)` | Checks whether a named save slot exists. |
| `string Services.SaveFile.GetLastError()` | Returns the diagnostic from the last save file operation. |
| `list<string> Services.SaveFile.List()` | Returns the available save filenames. |
| `string Services.SaveFile.Read(string name)` | Returns the saved text or null if the slot is missing or unreadable. Call GetLastError for details. |
| `bool Services.SaveFile.Write(string name, string text)` | Writes the complete text and replaces the save slot atomically. Returns false on failure. Use a filename up to 48 characters with lowercase ASCII letters, digits, dots, hyphens or underscores. |

## Scene

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `GameObject Services.Scene.Create(GameObject parent, string name, string type)` | Creates a named object using a registered type name. A null parent selects the scene root. UI widgets run their creation hook before return. Set their size with SetUILayout. An unknown or unavailable type raises a script error. |
| `GameLight Services.Scene.CreateLight(LightType type)` | Creates a point, spot or directional light at the scene root and returns it. |
| `void Services.Scene.Destroy(GameObject obj)` | Requests removal of the specified object from the scene. |
| `GameObject Services.Scene.Find(string name)` | Looks up a scene object by name. Returns null if none is found. |
| `GamePortal Services.Scene.FindNearestDoor(Vector3 position, float maxDistance)` | Returns the nearest door portal within maxDistance of a world position, or null. Distance is measured to the portal center. |
| `GameObject Services.Scene.GetRoot()` | Returns the scene hierarchy's root object. |
| `bool Services.Scene.IsLoadPending()` | Returns true while a requested scene change is waiting to take effect. |
| `bool Services.Scene.Load(string file)` | Requests a scene change for a later frame. True means the request was accepted. |
| `GameCamera Services.Scene.MainCamera` | 읽기 전용 · The main camera used to render the scene. |
| `Vector3 Services.Scene.WorldToScreen(Vector3 worldPos)` | Projects a world point through the main camera. X and Y are game pixels from the top left. Z is view depth. |
| `int Services.Scene.WorldToScreenBatch(array<Vector3> worldPositions, array<Vector3> screenPositions, int count)` | Projects the first count points like WorldToScreen and returns count. Both arrays must have at least count elements. They may be the same array. Remaining elements are unchanged. [인자와 예제](../NeoEngine/Usage.md#projection) |

## Sound

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `float Services.Sound.GetCurrentTime(int id)` | Returns the current playback position in seconds. |
| `float Services.Sound.GetDuration(int id)` | Returns the duration of the sound in seconds. |
| `string Services.Sound.GetLastError()` | Returns the last playback rejection reason. An accepted request clears the message. |
| `float Services.Sound.GetMasterVolume()` | Returns the master volume multiplier. |
| `float Services.Sound.GetSfxVolume()` | Returns the effects volume multiplier. |
| `float Services.Sound.GetSpeechProgress(int line = 0, float leadSeconds = 0.0)` | Returns the playback fraction for a zero-based line since the last stop or replacement, optionally looking ahead in seconds. Returns -1 while waiting and 1 for completed or skipped lines. Silent preparation does not count. |
| `bool Services.Sound.HasSpeech(string language)` | Checks model and language availability. Voice assets are loaded separately. |
| `bool Services.Sound.Is3DSupported()` | Tests whether the active audio backend supports positional playback. |
| `bool Services.Sound.IsActive(int id)` | Returns whether a playback ID is still active. |
| `bool Services.Sound.IsAvailable(string path)` | Checks whether an audio asset is available at the given path. |
| `void Services.Sound.Pause(int id)` | Pauses a sound by playback ID. Use Resume to continue it. |
| `int Services.Sound.Play(string path, float volume = 1.0, bool loop = false, float pitch = 1.0, float fadeIn = 0.0)` | Plays a 2D effect. Volume 0 to 1, pitch 0.25 to 4 changes speed and pitch, fadeIn clamped to 0 to 5 seconds (0 or less = immediate, over 5 = 5). Returns an ID or -1 on rejection. Decoding is asynchronous. See GetLastError. |
| `int Services.Sound.Play3D(string path, Vector3 position, float volume = 1.0, bool loop = false, float minDistance = 1.0, float maxDistance = 50.0, float pitch = 1.0, float fadeIn = 0.0)` | Requests a sound at a world position. Volume 0 to 1, pitch 0.25 to 4 changes speed and pitch, fadeIn clamped to 0 to 5 seconds (0 or less = immediate, over 5 = 5). Distances specify the attenuation range in world units. Returns the playback ID or -1 on rejection. |
| `int Services.Sound.PlayBGM(string path, float volume, bool loop)` | Plays an asset on the music bus with volume from 0 to 1. Returns a playback ID or -1 on rejection. |
| `int Services.Sound.PlayUI(string path, float volume = 1.0, bool loop = false, float pitch = 1.0, float fadeIn = 0.0)` | Plays UI audio, normally active during game pause. Volume 0 to 1, pitch 0.25 to 4 changes speed and pitch, fadeIn clamped to 0 to 5 seconds (0 or less = immediate, over 5 = 5). Returns an ID or -1 on rejection. |
| `bool Services.Sound.Preload(string path)` | Requests that an audio asset be loaded before playback. Returns whether the request was accepted. |
| `bool Services.Sound.PrepareSpeech(string text, string language, string voicePath, float speed = 1.0)` | Prepares a line silently using a voice JSON path relative to assets (e.g. voices/merchant.json). Returns whether accepted. Use up to 2048 UTF-8 bytes and speed 0.7 to 1.3. |
| `void Services.Sound.Resume(int id)` | Resumes a manually paused sound by playback ID. |
| `void Services.Sound.SetBGMVolume(float volume)` | Sets the volume (0 to 1) for the most recent PlayBGM request. Does nothing if that request failed. |
| `void Services.Sound.SetCurrentTime(int id, float seconds)` | Seeks to a time in seconds from the beginning of the sound. |
| `bool Services.Sound.SetDistance(int id, float minDistance, float maxDistance)` | Sets the near and far attenuation distances of a spatial sound in world units. Returns whether the setting was accepted. |
| `void Services.Sound.SetGamePaused(bool paused)` | Applies or releases game-pause audio policy. Manually paused sounds stay paused. |
| `bool Services.Sound.SetLowPass(int id, float gainHF)` | Sets high-frequency gain for one sound. Use 0 to attenuate highs most or 1 to preserve them. Returns whether the setting was accepted. |
| `bool Services.Sound.SetLowPassCutoff(int id, float hz)` | Sets a sound's cutoff in Hz, up to 24000. Zero disables filtering. Returns whether the setting was accepted. |
| `void Services.Sound.SetMasterVolume(float volume)` | Sets overall sound and music volume from 0 to 1. |
| `void Services.Sound.SetPausePolicy(bool focusLoss, bool gamePauseAll)` | Configures audio on focus loss and game pause. Enable gamePauseAll to pause UI, music and video as well as effects. |
| `bool Services.Sound.SetPitch(int id, float pitch)` | Changes effect pitch and playback speed together (0.25 to 4, original 1). Returns false for invalid IDs, unsupported sounds or invalid ratios. |
| `bool Services.Sound.SetPolicy(string path, int maxInstances, float minDelay, int priority)` | Sets playback limits for one asset. Zero maxInstances removes its per-asset cap. minDelay is in seconds. Higher priority (0 to 255) wins when all voices are busy. |
| `bool Services.Sound.SetPosition(int id, Vector3 position)` | Moves a spatial sound to a world position. Returns whether the update succeeded. |
| `void Services.Sound.SetSfxVolume(float volume)` | Sets the effects volume from 0 to 1. Music bypasses this multiplier. |
| `void Services.Sound.SetVolume(int id, float volume, float fadeTime = 0.0)` | Sets volume (0 to 1), cancelling a pending stop. Effect fadeTime is clamped to 0 to 5 seconds (0 or less = immediate, over 5 = 5). Invalid IDs are ignored. |
| `bool Services.Sound.Speak(string text, string language, string voicePath, float speed = 1.0, float volume = 1.0, bool append = false)` | Uses a voice JSON path relative to assets (e.g. voices/merchant.json). Replaces lines unless append is true. Returns acceptance, not playback success. Use up to 2048 UTF-8 bytes, speed 0.7 to 1.3 and volume 0 to 1. |
| `void Services.Sound.Stop(int id, float fadeOut = 0.0)` | Stops an effect after fading to silence. fadeOut clamped to 0 to 5 seconds (0 or less = immediate, over 5 = 5). Repeated identical stops do not restart the fade. Invalid IDs are ignored. |
| `void Services.Sound.StopSpeech(bool release = false)` | Cancels active and queued speech. Set release to true to unload the local model and clear cached lines. |

## TerrainGen

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool Services.TerrainGen.Apply(string terrainPath)` | Rebuilds the .nter asset and recreates the terrain in the scene. Returns whether the operation succeeded. |
| `void Services.TerrainGen.Cancel()` | Requests cancellation of the current terrain generation job. |
| `bool Services.TerrainGen.Generate(string jsonPath, int seed = -1)` | Starts terrain generation from a JSON resource. Returns whether it started. A negative seed keeps the file's seed. A nonnegative seed overrides it. |
| `bool Services.TerrainGen.IsBusy()` | Tests whether generation is in progress. |
| `string Services.TerrainGen.LastError()` | Returns the latest terrain generation error. |
| `float Services.TerrainGen.Progress()` | Returns generation progress from 0 to 1. |
| `bool Services.TerrainGen.Save(string jsonPath)` | Saves the generated JSON and .r16 height data in the editor. Returns whether the save succeeded. |
| `int Services.TerrainGen.Seed()` | Returns the generated terrain seed or -1 if no result is available. |
| `string Services.TerrainGen.Stage()` | Returns the current generation stage as text. |

## Text

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `string Services.Text.GetLineBreak()` | Returns the active line-breaking mode as a string. |
| `bool Services.Text.SetLineBreak(string mode)` | Selects the text wrapping policy. Use default, cjk or char. Unknown modes return false without changing the setting. |

## UserData

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool Services.UserData.Flush()` | Writes pending settings to disk. Returns whether the save succeeded. |
| `bool Services.UserData.GetBool(string key, bool defaultValue)` | Reads a boolean setting or returns the supplied default. |
| `float Services.UserData.GetFloat(string key, float defaultValue)` | Reads a floating-point setting or returns the supplied default. |
| `int Services.UserData.GetInt(string key, int defaultValue)` | Reads an integer setting or returns the supplied default. |
| `string Services.UserData.GetLastError()` | Returns the latest settings error. A successful load or save clears it. |
| `string Services.UserData.GetString(string key, string defaultValue)` | Reads a text setting or returns the supplied default. |
| `bool Services.UserData.Has(string key)` | Tests whether the settings contain a value for this key. |
| `bool Services.UserData.Load()` | Reloads settings from disk. A missing file is allowed. Read or parse errors return false. |
| `void Services.UserData.SetBool(string key, bool value)` | Updates a boolean setting. Call Flush to save immediately. |
| `void Services.UserData.SetFloat(string key, float value)` | Updates a floating-point setting. Call Flush to save immediately. |
| `void Services.UserData.SetInt(string key, int value)` | Updates an integer setting. Call Flush to save immediately. |
| `void Services.UserData.SetString(string key, string value)` | Updates a text setting. Call Flush to save immediately. |

## GameCamera

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `Vector4 GameCamera.BackgroundColor` | 읽기·쓰기 · Camera clear color in sRGB RGBA (0..1). Setting it clamps channels and enables UseBackgroundColor. Sky and background geometry can cover it. |
| `UICanvas GameCamera.Canvas` | 읽기·쓰기 · The UI canvas connected to this camera, or null. |
| `int GameCamera.CullingMask` | 읽기·쓰기 · Bit mask of layers rendered by a camera or planar reflection. Bit n selects layer n. |
| `float GameCamera.FOV` | 읽기·쓰기 · Perspective field of view in degrees. Only values strictly between 0 and 180 are accepted. |
| `float GameCamera.Far` | 읽기·쓰기 · Distance from the camera to the far clipping plane in world units. Must exceed Near or the write fails. |
| `float GameCamera.Near` | 읽기·쓰기 · Distance from the camera to the near clipping plane in world units. Must be positive and below Far or the write fails. |
| `float GameCamera.OrthoHeight` | 읽기·쓰기 · Vertical span in world units. Values &lt;= 0.001 are rejected. |
| `bool GameCamera.Orthographic` | 읽기·쓰기 · Enables parallel projection on a world camera. Disable it for perspective. |
| `bool GameCamera.UseBackgroundColor` | 읽기·쓰기 · Use the camera background color instead of the view default. Initially false. Turning it off preserves the stored color. |

## GameLight

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool GameLight.CastShadow` | 읽기·쓰기 · Directional shadow caster or point shadow candidate (Rendering.LocalShadow.Enabled, default off). Point lights rank by LightPriority, then by influence at the tracked object or by screen coverage if no target is active. Spots are unsupported. |
| `Vector3 GameLight.LightColor` | 읽기·쓰기 · Linear RGB light color. Each component ranges from 0 to 1. |
| `Vector3 GameLight.LightDirection` | 읽기·쓰기 · World direction of light travel along the object's +Z axis. A nonzero input is normalized. |
| `bool GameLight.LightEnabled` | 읽기·쓰기 · Enables lighting independently of the object's active state. |
| `bool GameLight.LightFollowSky` | 읽기·쓰기 · Drives the directional light from the gradient sky's sun and moon. Without a gradient sky this light is disabled. |
| `float GameLight.LightInnerAngle` | 읽기·쓰기 · Inner spot angle in degrees, from 0 through the outer angle. |
| `float GameLight.LightIntensity` | 읽기·쓰기 · Nonnegative multiplier for the light's brightness. |
| `float GameLight.LightOuterAngle` | 읽기·쓰기 · Outer spot angle in degrees, at least the inner angle and less than 90. |
| `int GameLight.LightPriority` | 읽기·쓰기 · Higher values take precedence when the renderer must choose between lights. |
| `float GameLight.LightRange` | 읽기·쓰기 · Positive light radius in world units. Intensity falls to zero at this distance. |
| `LightType GameLight.LightType` | 읽기·쓰기 · Selects a directional, point or spot light. |
| `float GameLight.PointShadowNear` | 읽기·쓰기 · Point shadow near plane in world units. Use 0 for automatic. Raise it just beyond a lamp housing. Rendering clamps it between the automatic distance and half LightRange. Negative values are invalid. |

## GameModel

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool GameModel.AttachToBone(GameModel parent, string boneName)` | Attaches this object to a named bone on the parent model. Returns whether attachment succeeded. |
| `void GameModel.ClearBoneOffset()` | Removes the current bone position override. |
| `Vector4 GameModel.Color` | 읽기·쓰기 · RGBA multiplier (0..1) for texture or submesh color, including all instances. White preserves the base. Shaders must use u_meshColor. Alpha needs blending or alpha cutoff. |
| `void GameModel.DetachFromBone()` | Removes this object's bone attachment. |
| `bool GameModel.SetAnimation(string name, bool loop = true)` | Plays a named model clip, looping by default. Returns false if playback cannot start. |
| `bool GameModel.SetAttachOffset(Vector3 translate)` | Moves the attachment in bone space, including parent scale. Returns false when unattached. |
| `bool GameModel.SetAttachRotation(Vector3 eulerRadians)` | Rotates the attachment in bone space using Euler angles in radians. Returns false when unattached. |
| `bool GameModel.SetBoneOffset(string boneName, Vector3 translate)` | Applies one local offset per model. Zero restores the bone to its bind position. Returns false if the bone or animation mixer is unavailable. |
| `bool GameModel.SetFootIK(string leftFoot, string rightFoot, Vector3 soleOffset, float maxStep, float weight, GameTerrain terrain = null)` | Plants feet on walkable Pawn surfaces and optional terrain, limiting horizontal slip during contact. Each ankle must be a child of the knee, then the thigh. soleOffset goes from ankle to sole center in bind-pose model coordinates. maxStep is the vertical probe range in world units. Weight is clamped to 0..1. Zero disables grounding. Returns false for an unsuitable rig or invalid settings. |
| `bool GameModel.SetHeadLookAt(string neckBone, string headBone, Vector3 target, float weight)` | Aims the neck and head at a world-space target. Weight is clamped to 0 through 1. Returns false for a shared skeleton or unsuitable bones. |
| `bool GameModel.SetMoveAnimation(string name, float cycleDistance, float blendSeconds = 0.12)` | Crossfades to a loop driven by actual horizontal travel. Returns false for an unknown clip or invalid settings. cycleDistance is the world distance per full loop. Use zero for a timed loop such as idle. Match the starting foot across movement clips. |
| `bool GameModel.TweenColor(Vector4 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGBA tint over the specified seconds. Returns whether the tween started. |
| `bool GameModel.TweenColorRGB(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGB tint while preserving alpha over the specified seconds. Returns whether the tween started. |
| `bool GameModel.TweenColorRGBThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGB tint while preserving alpha over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool GameModel.TweenColorThen(Vector4 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGBA tint over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |

## GameModelInstance

부모를 따라 보기  [GameModel](#gamemodel) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `int GameModelInstance.AddModelInstances(array<float> buffer, int count, int stride)` | Appends instances and returns the number added. A nonpositive scale skips the record. Stride 5 to 7 counts x, y, z, yaw in radians, scale, optional packed color and wind weight. |
| `void GameModelInstance.ClearModelInstances()` | Removes every model instance from this batch. |
| `int GameModelInstance.UpdateModelInstances(array<float> buffer, int count, int stride, string clip = "")` | Replaces the instance list and returns the number updated. A count of 0 clears it. Stride 6 to 8 counts xyz, yaw in radians, scale, color, optional start time in seconds and playback speed. |
| `int GameModelInstance.UpdateModelInstancesQuat(array<float> buffer, int count, int stride, string clip = "")` | Updates instances with world rotations. Returns the number updated. Stride 9 to 11 counts xyz, quaternion x/y/z/w, scale, color, optional start time in seconds and playback speed. |

## GameObject

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool GameObject.Active` | 읽기·쓰기 · Enables or disables this object and its hierarchy. |
| `int GameObject.AddBillboards(array<Vector4> positions, array<int> colors, int count)` | Appends main-camera-facing quads in local units. Returns total quads, including previous calls. Each xyzw is center.xyz and non-negative half-size. Use one ColorARGB per quad. Clear and resubmit when the camera turns. Invalid inputs, missing camera, singular transforms or totals above 16384 raise a script error without appending. |
| `void GameObject.AddEvent(string eventName, fn(int)->void callback) · "OnButtonClick"` | 첫 인자에 `"OnButtonClick"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(int)->void callback) · "OnButtonClickStart"` | 첫 인자에 `"OnButtonClickStart"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnCollisionEnter"` | 첫 인자에 `"OnCollisionEnter"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnCollisionExit"` | 첫 인자에 `"OnCollisionExit"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject, Vector3, Vector3, float)->void callback) · "OnCollisionHit"` | 첫 인자에 `"OnCollisionHit"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnCollisionStay"` | 첫 인자에 `"OnCollisionStay"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn()->void callback) · "OnSceneExit"` | 첫 인자에 `"OnSceneExit"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn()->void callback) · "OnSceneLoaded"` | 첫 인자에 `"OnSceneLoaded"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnTriggerEnter"` | 첫 인자에 `"OnTriggerEnter"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnTriggerExit"` | 첫 인자에 `"OnTriggerExit"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(GameObject)->void callback) · "OnTriggerStay"` | 첫 인자에 `"OnTriggerStay"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddEvent(string eventName, fn(float)->void callback) · "OnUpdate"` | 첫 인자에 `"OnUpdate"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void GameObject.AddForce(Vector3 force)` | Applies a force to the physics body for the simulation step. |
| `void GameObject.AddImpulse(Vector3 impulse)` | Applies an instantaneous impulse to the body. The velocity change depends on mass. |
| `bool GameObject.AddLineCircle(Vector3 center, float radius, int color)` | Adds a horizontal circle in the XZ plane with a packed ColorARGB color. Radius is in local units. Returns false if the batch cannot fit 128 more segments. |
| `bool GameObject.AddLineEllipse(Vector3 center, Vector3 axisU, Vector3 axisV, int color)` | Adds an ellipse with a packed ColorARGB color. Each axis vector specifies one semi-axis in local space. Returns false if the batch cannot fit 128 more segments. |
| `bool GameObject.AddLineSegment(Vector3 start, Vector3 end, int color)` | Adds a local line segment with a packed ColorARGB color. Returns whether it was added. |
| `int GameObject.AddQuad(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3)` | Appends four corners and their matching UVs. Returns the new total quad count. |
| `int GameObject.AddQuadColor(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, int color)` | Appends a quad tinted with one packed ColorARGB color. Returns the new total quad count. |
| `int GameObject.AddQuadColors(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, int color0, int color1, int color2, int color3)` | Appends a quad with four packed ColorARGB colors in corner order. Returns the new total quad count. |
| `int GameObject.AddQuadNormal(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3)` | Appends a quad with a normal per corner. Returns the new total quad count. |
| `int GameObject.AddQuadNormalColor(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3, int color)` | Appends a quad with four normals and one packed color. Returns the new total quad count. |
| `int GameObject.AddQuadNormalColorRect(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3, int color, Vector4 atlasRect)` | Appends a lit quad with one packed color and an atlas rectangle. atlasRect.xy gives the UV origin and zw gives the width and height. Returns the new total quad count. |
| `int GameObject.AddQuadNormalColorRectScalar(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3, int color, Vector4 atlasRect, Vector4 vertexScalar)` | Appends a lit atlas quad with one packed color. Scalar components x through w correspond to corners 0 through 3. atlasRect.xy gives the UV origin and zw gives the width and height. Returns the new total quad count. |
| `int GameObject.AddQuadNormalColorsRect(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3, int color0, int color1, int color2, int color3, Vector4 atlasRect)` | Appends a lit atlas quad with a normal and packed color per corner. atlasRect.xy gives the UV origin and zw gives the width and height. Returns the new total quad count. |
| `int GameObject.AddQuadNormalColorsRectScalar(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector2 uv0, Vector2 uv1, Vector2 uv2, Vector2 uv3, Vector3 normal0, Vector3 normal1, Vector3 normal2, Vector3 normal3, int color0, int color1, int color2, int color3, Vector4 atlasRect, Vector4 vertexScalar)` | Appends a lit atlas quad with a packed color per corner. Scalar components x through w correspond to corners 0 through 3. atlasRect.xy gives the UV origin and zw gives the width and height. Returns the new total quad count. |
| `bool GameObject.AppendQuadsFrom(GameObject source, Vector3 offset)` | Copies another batch with a local translation. Returns false for missing or identical batches or a total above 16384 quads. |
| `void GameObject.AppendQuadsNormalColor(array<float> vertices, int vertexOffset, array<int> colors, int colorOffset, int count)` | Appends count quads. Each uses four xyz position / xyz normal pairs and one packed color. Offsets count array elements. Each quad consumes 24 floats and one integer. Maximum total is 16384 quads. |
| `void GameObject.ClearLines()` | Removes every segment in the line batch. |
| `void GameObject.ClearPhysics()` | Removes the physics body and resets its collider settings, including continuous collision detection. |
| `void GameObject.ClearQuads()` | Removes all quads from this object's dynamic batch. |
| `void GameObject.ClearTrigger()` | Removes the trigger collider from this object. |
| `void GameObject.ClearVelocity()` | Stops the body's motion. |
| `void GameObject.Clone(Vector3 position)` | Creates a sibling copy at the given position. Does not return the new object. |
| `GameParticle GameObject.CreateEffect(string path)` | Creates and returns a child particle effect from an effect asset path. |
| `bool GameObject.CreateFixedJoint(GameObject other, Vector3 anchor)` | Locks this body to another at a world-space anchor. Returns whether the joint was created. |
| `GameObject GameObject.CreateGameObject(string name)` | Creates and returns an empty child with the supplied name. |
| `bool GameObject.CreateHingeJoint(GameObject other, Vector3 anchor, Vector3 axis, Vector3 normal, float minAngle, float maxAngle)` | Creates a hinge at a world anchor. The axis defines rotation and the normal defines the reference angle. Limits are in radians. Use limits beyond +/- pi for free rotation. |
| `GameModel GameObject.CreateModel(string name, string path)` | Creates a child model from a project asset path and returns the new object. |
| `GameModelInstance GameObject.CreateModelInstance(string name, string path)` | Creates an initially empty batch for one .mdl asset. Returns null on load failure. |
| `void GameObject.Destroy()` | Requests removal of this object from the scene. |
| `bool GameObject.DontDestroy` | 읽기·쓰기 · Keeps a top-level object and its children across scene changes. Runtime only. Setting this on a nested object is ignored. |
| `bool GameObject.EnsureDynamicQuadBatch()` | Prepares a dynamic quad batch on this object. Returns whether the batch is available. |
| `bool GameObject.EnsureLineBatch()` | Prepares a depth-tested, double-sided line batch with screen-space thickness. Returns false if the material or shader is unavailable. |
| `GameObject GameObject.FindChild(string name)` | Looks up a direct child by name. Returns null if it is absent. |
| `UIElement GameObject.FindChildByRID(int rid)` | Returns the child with the given resource ID, or null if none is found. |
| `Vector3 GameObject.Forward` | 읽기 전용 · The object's local +Z direction in world space. |
| `GroundHit GameObject.GetPhysicsGroundNormal()` | Returns the flattest ground contact from the previous physics step. Requires a dynamic body. Check Hit before reading the normal. |
| `GameObject GameObject.InstantiatePrefab(string path)` | Creates a child hierarchy from a prefab asset and returns its root. |
| `bool GameObject.IsPhysicsGrounded()` | Tests whether the physics body is touching ground. |
| `int GameObject.Layer` | 읽기·쓰기 · Render layer index from 0 through 31. |
| `Vector3 GameObject.LinearVelocity` | 읽기·쓰기 · World-space body velocity in world units per second. |
| `string GameObject.Name` | 읽기·쓰기 · The object's name used for scene and child lookups. |
| `GameObject GameObject.Parent` | 읽기 전용 · The parent object, or null if there is no parent. |
| `bool GameObject.PhysicsCCD` | 읽기·쓰기 · Sweeps a dynamic body along its path to reduce tunneling. Ignored for static bodies, kinematics and sensors. |
| `Vector3 GameObject.Position` | 읽기·쓰기 · Local position relative to the parent. |
| `bool GameObject.RemoveFixedJoint(GameObject other)` | Returns true if the fixed joint to the other body was removed. |
| `bool GameObject.RemoveHingeJoint(GameObject other)` | Returns true if the hinge to the other body was removed. |
| `int GameObject.RenderOrder` | 읽기·쓰기 · The material's render queue order. |
| `Vector3 GameObject.Right` | 읽기 전용 · The object's right direction in world space. |
| `Vector3 GameObject.Rotation` | 읽기·쓰기 · Local Euler angles in radians. UI widgets use only the Z component. |
| `Vector3 GameObject.Scale` | 읽기·쓰기 · Scale relative to the parent on each local axis. |
| `void GameObject.SetBoxTrigger(Vector3 halfSize, Vector3 offset = Vector3(0,0,0))` | Creates a box trigger from half dimensions and a local center offset. |
| `void GameObject.SetBoxTriggerCorners(Vector3 p0, Vector3 p1, Vector3 p2, Vector3 p3, Vector3 p4, Vector3 p5, Vector3 p6, Vector3 p7)` | Fits a box trigger to eight world-space corners. Edges from p0 to p1, p3 and p4 define its local X, Y and Z axes. |
| `void GameObject.SetBoxTriggerPose(Vector3 worldPos, Quaternion worldQuat)` | Moves and rotates an existing box trigger using a world-space pose. |
| `void GameObject.SetBoxTriggerTransform(Vector3 worldPos, Vector3 halfSize, Quaternion worldQuat)` | Sets the box trigger's world pose and half dimensions. |
| `void GameObject.SetGenerateOverlapEvents(bool enabled)` | Enables or disables overlap notifications for this object. |
| `bool GameObject.SetHingeMotorPosition(GameObject other, float angle, float maxTorque)` | Sets the target hinge angle in radians with a torque limit. Returns false if the motor could not be set. |
| `bool GameObject.SetHingeMotorVelocity(GameObject other, float velocity, float maxTorque)` | Sets a hinge speed in radians per second with a torque limit. Returns false if the motor could not be set. |
| `bool GameObject.SetLineStyle(float widthPx, float dash = 0.0, float gap = 0.0)` | Sets width in screen pixels and dash and gap lengths in local units. A zero gap draws a solid line. Returns false if the material is unavailable. |
| `void GameObject.SetLinearVelocity(Vector3 velocity)` | Replaces the body's world-space velocity in world units per second. |
| `bool GameObject.SetMaterial(string path)` | Applies a .nmt asset to the object. Returns whether the material was applied. |
| `void GameObject.SetMaterialBlend(MaterialBlend mode)` | Chooses how this material blends with the background. |
| `bool GameObject.SetMaterialCameraTexture(int slot, GameRenderCamera camera)` | Binds a camera's render target to material slot 0 through 3. Returns false for a missing or invalid camera. |
| `void GameObject.SetMaterialCullMode(MaterialCullMode mode)` | Chooses which triangle faces the renderer discards for this material. |
| `bool GameObject.SetMaterialParam(string name, float value)` | Sets a scalar by its shader parameter name. Updates all matching materials. Returns true if at least one accepts the value. |
| `bool GameObject.SetMaterialParamVector2(string name, Vector2 value)` | Sets a two-component shader parameter by name. Updates all matching materials. Returns true if at least one accepts the value. |
| `bool GameObject.SetMaterialParamVector3(string name, Vector3 value)` | Sets a three-component shader parameter by name. Updates all matching materials. Returns true if at least one accepts the value. |
| `bool GameObject.SetMaterialParamVector4(string name, Vector4 value)` | Sets a four-component shader parameter by name. Updates all matching materials. Returns true if at least one accepts the value. |
| `bool GameObject.SetMaterialPixels(int slot, int width, int height, array32<int> pixels, int offset)` | Queues a private RGBA8 texture for slot 0 through 3. True means accepted for upload. Each dimension is 1 to 4096. Offset counts ColorARGB pixels, top row first. Invalid ranges raise an error. |
| `bool GameObject.SetMaterialTexture(int slot, string path)` | Binds a texture asset or a shared runtime:name texture to slot 0 through 3. Returns false if the binding cannot be made. |
| `void GameObject.SetPhysicsBox(Vector3 halfExtents, float mass, PhysicsMotionType motion)` | Configures a box body using half the full size on each axis, mass and motion type. |
| `void GameObject.SetPhysicsCapsule(float radius, float halfHeight, float mass, PhysicsMotionType motion, Vector3 offset = Vector3(0,0,0))` | Configures a vertical capsule body. Half-height covers half the straight section, excluding the end caps. Offset moves the collider relative to the object. |
| `void GameObject.SetPhysicsCollisionEnabled(CollisionEnabled mode)` | Controls whether this body participates in spatial queries, physical collisions or both. |
| `void GameObject.SetPhysicsCollisionPreset(CollisionPreset preset)` | Applies a collision profile. To create a custom profile, change the individual responses. |
| `void GameObject.SetPhysicsCylinder(float radius, float halfHeight, float mass, PhysicsMotionType motion)` | Configures a vertical cylinder body using its radius and half its full height. |
| `void GameObject.SetPhysicsFriction(float friction)` | Sets the body's contact friction coefficient. |
| `void GameObject.SetPhysicsGroundFriction(float friction, float holdDegrees, float slideDegrees)` | Sets character ground friction. Slopes hold through holdDegrees and slide from slideDegrees, with a transition in between. |
| `bool GameObject.SetPhysicsHeightField(array32<float> samples, int sampleCount, Vector3 offset, Vector3 scale)` | Builds a static square grid with sampleCount points per side. Sample (x,z) is at z &#42; sampleCount + x. World coordinates are offset + scale &#42; (x, height, z). Nonfinite heights mark holes. |
| `void GameObject.SetPhysicsHorizontalVelocity(Vector2 velocityXZ)` | Sets X and Z velocity in world units per second while preserving vertical velocity. |
| `bool GameObject.SetPhysicsMesh()` | Builds a static collider from the model mesh. Returns whether creation succeeded. |
| `void GameObject.SetPhysicsObjectType(PhysicsChannel channel)` | Sets the object's physics channel used by collision filters. |
| `void GameObject.SetPhysicsResponse(PhysicsChannel channel, CollisionResponse response)` | Sets how this object responds to a particular physics channel. |
| `void GameObject.SetPhysicsSphere(float radius, float mass, PhysicsMotionType motion)` | Configures a sphere body using its radius, mass and motion type. |
| `void GameObject.SetPhysicsVerticalVelocity(float velocityY)` | Sets Y velocity in world units per second while preserving horizontal motion. |
| `void GameObject.SetQuadAutoBound(bool enabled)` | Enables automatic bounds for dynamic quads. Disable to draw the batch without bounds culling. |
| `void GameObject.SetRotationQuat(Quaternion rotation)` | Sets the rotation relative to the parent from a quaternion. |
| `void GameObject.SetSphereTrigger(float radius, Vector3 offset = Vector3(0,0,0))` | Creates a spherical trigger from a radius and a local center offset. |
| `void GameObject.SetTriggerSensor(bool enabled)` | Switches the trigger to sensor mode to report contact without blocking movement. |
| `void GameObject.SetWorldRotationQuat(Quaternion rotation)` | Sets an absolute world rotation from a quaternion. |
| `void GameObject.StopAllTweens()` | Stops all tweens on this object. |
| `void GameObject.StopTween(TweenChannel channel)` | Stops animation on just the selected tween channel. |
| `void GameObject.TeleportPhysics(Vector3 position)` | Moves the object and its body to a world position and clears motion. |
| `bool GameObject.TweenPosition(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates local position over the specified seconds. Returns whether the tween started. |
| `bool GameObject.TweenPositionThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates local position over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool GameObject.TweenScale(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates local scale over the specified seconds. Returns whether the tween started. |
| `bool GameObject.TweenScaleThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates local scale over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `Vector3 GameObject.Up` | 읽기 전용 · The object's up direction in world space. |
| `int GameObject.UserID` | 읽기·쓰기 · A game-defined integer identifier for this object. |
| `Vector3 GameObject.WorldPosition` | 읽기·쓰기 · Position in world coordinates, including parent transforms. |
| `Vector3 GameObject.WorldRotation` | 읽기·쓰기 · World-space Euler angles in radians. |

## GameParticle

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void GameParticle.AddEvent(string eventName, fn()->void callback) · "OnEffectFinished"` | 첫 인자에 `"OnEffectFinished"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `bool GameParticle.ClearEffect()` | Clears live particles. Returns false if the object has no particle effect. |
| `int GameParticle.EffectAliveCount` | 읽기 전용 · Number of live particles in this effect. |
| `Vector4 GameParticle.EffectColor` | 읽기·쓰기 · RGBA multiplier applied to particle colors. |
| `bool GameParticle.EffectFinished` | 읽기 전용 · True when the particle effect has finished. |
| `bool GameParticle.EffectLoop` | 읽기·쓰기 · Whether the particle effect repeats. |
| `bool GameParticle.EffectPlaying` | 읽기 전용 · True while the particle effect is playing. |
| `float GameParticle.EffectRateScale` | 읽기·쓰기 · Multiplier for particle emission rate. |
| `float GameParticle.EffectSizeScale` | 읽기·쓰기 · Multiplier for particle size. |
| `float GameParticle.EffectSpeedScale` | 읽기·쓰기 · Multiplier for particle movement speed. |
| `float GameParticle.EffectTime` | 읽기 전용 · Elapsed particle effect time in seconds. |
| `float GameParticle.EffectTimeScale` | 읽기·쓰기 · Multiplier for the effect's simulation time. |
| `bool GameParticle.EmitEffect(int count)` | Requests a burst of particles. Returns true if the object has a particle effect, regardless of how many particles appear. |
| `bool GameParticle.PlayEffect()` | Starts particle playback. Returns false for an object without a particle effect. |
| `bool GameParticle.RestartEffect()` | Restarts the particle effect. Returns false if the object has no effect. |
| `bool GameParticle.StopEffect(bool clear)` | Stops emission. Set clear to true to remove live particles as well. Returns false if the object has no particle effect. |

## GamePlanarReflection

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `int GamePlanarReflection.CullingMask` | 읽기·쓰기 · Bit mask of layers rendered by a camera or planar reflection. Bit n selects layer n. |
| `int GamePlanarReflection.ReceiverMask` | 읽기·쓰기 · Layer mask of visible receiving surfaces that can trigger a reflection capture. |
| `float GamePlanarReflection.ReceiverMaxDistance` | 읽기·쓰기 · Maximum receiver distance in world units for reflection capture. Zero removes the distance limit. |
| `GameRenderCamera GamePlanarReflection.ReflectionCamera` | 읽기 전용 · The camera used to capture this planar reflection. |
| `bool GamePlanarReflection.ReflectionEnabled` | 읽기·쓰기 · Enables capture for a planar reflection or water reflections on terrain. |
| `int GamePlanarReflection.ReflectionHeight` | 읽기·쓰기 · Reflection render target height in pixels. |
| `Vector4 GamePlanarReflection.ReflectionPlane` | 읽기·쓰기 · World-space plane coefficients (a, b, c, d) for ax + by + cz + d = 0. |
| `int GamePlanarReflection.ReflectionWidth` | 읽기·쓰기 · Reflection render target width in pixels. |

## GamePortal

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool GamePortal.CanOpenDoor()` | Returns true when the adjoining room is ready and the portal can open. |
| `bool GamePortal.IsDoorOpen()` | Returns true for an open portal. |
| `bool GamePortal.SetDoorOpen(bool open)` | Opens or closes a portal. Opening returns false until the adjoining room is ready. |
| `bool GamePortal.ToggleDoor()` | Tries to reverse the portal state. Opening can fail while the adjoining room loads. |

## GameRenderCamera

부모를 따라 보기  [GameCamera](#gamecamera) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## GameSky

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool GameSky.BeginSkyboxTransition()` | Starts a skybox transition at weight zero. Returns false unless both the current and target skyboxes are defined. |
| `bool GameSky.CommitSkyboxTransition()` | Makes the target the current skybox. Returns false if no target is queued or preloaded in skybox mode. |
| `float GameSky.FogDistance` | 읽기·쓰기 · Base fog distance in world units, scaled by the sky's time curves. Zero disables land fog. |
| `bool GameSky.PreloadSkyboxTextures(string positiveX, string negativeX, string positiveY, string negativeY, string positiveZ, string negativeZ)` | Prepares the next skybox without replacing the current one. Supply face paths in +X, -X, +Y, -Y, +Z, -Z order. True means the preload was queued. |
| `bool GameSky.SetSkyboxTextures(string positiveX, string negativeX, string positiveY, string negativeY, string positiveZ, string negativeZ)` | Queues six sky faces in +X, -X, +Y, -Y, +Z, -Z order. Returns false outside skybox mode. True means queued for rendering. |
| `bool GameSky.SetSkyboxTransitionBlend(float blend)` | Sets the sky transition weight from 0 (current) to 1 (next). Returns true for a valid Sky object even if no transition is running. |
| `float GameSky.Time` | 읽기·쓰기 · Sky time as a fraction of a day. Noon is 0.5 and values wrap each day. |

## GameTerrain

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `HeightHit GameTerrain.HeightAt(Vector2 positionXZ)` | Samples terrain height at world XZ. Check Hit first. It is false outside the terrain or before the chunk loads. |
| `bool GameTerrain.ReflectionEnabled` | 읽기·쓰기 · Enables capture for a planar reflection or water reflections on terrain. |
| `bool GameTerrain.SetWaterParam(string name, float value)` | Sets a named terrain water shader parameter. Returns false if unavailable. |
| `HeightHit GameTerrain.WaterHeightAt(Vector2 positionXZ)` | Samples the baked water surface at world XZ. Hit is false where there is no water. |

## UIButton

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `bool UIButton.Selected` | 읽기·쓰기 · The checked state of a UI button. |

## UICanvas

부모를 따라 보기  [UIElement](#uielement) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## UICheckBox

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UICheckBox.AddEvent(string eventName, fn(float)->void callback) · "OnValueChanged"` | 첫 인자에 `"OnValueChanged"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `bool UICheckBox.Checked` | 읽기·쓰기 · Whether the check box is checked. Assigning a value does not emit OnValueChanged. |

## UIComboBox

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UIComboBox.AddEvent(string eventName, fn(float)->void callback) · "OnValueChanged"` | 첫 인자에 `"OnValueChanged"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `int UIComboBox.OptionCount` | 읽기 전용 · Number of nonempty combo box labels. |
| `string UIComboBox.Options` | 읽기·쓰기 · Newline-separated labels. Empty lines are skipped. Replacing the list keeps the index in range or sets -1 for an empty list. |
| `int UIComboBox.SelectedIndex` | 읽기·쓰기 · Zero-based index or -1 for no selection. Out-of-range writes fail. Assignment does not emit OnValueChanged. |
| `string UIComboBox.SelectedText` | 읽기 전용 · Selected label, or an empty string for no selection. |

## UIElement

부모를 따라 보기  [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UIElement.AddEvent(string eventName, fn()->void callback) · "OnClick"` | 첫 인자에 `"OnClick"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void UIElement.AddEvent(string eventName, fn()->void callback) · "OnPointerEnter"` | 첫 인자에 `"OnPointerEnter"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void UIElement.AddEvent(string eventName, fn()->void callback) · "OnPointerLeave"` | 첫 인자에 `"OnPointerLeave"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `int UIElement.RID` | 읽기 전용 · The resource ID of this UI element. Returns 0 for objects without a UI window. |
| `bool UIElement.TweenUIPosition(Vector2 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates widget position in design coordinates over the specified seconds. Returns whether the tween started. |
| `bool UIElement.TweenUIPositionCurve(Vector2 to, Vector2 control, float duration, TweenEase ease = TweenEase.Linear)` | Animates widget position along a quadratic curve using a control point in design coordinates over the specified seconds. Returns whether the tween started. |
| `bool UIElement.TweenUIPositionCurveThen(Vector2 to, Vector2 control, float duration, TweenEase ease, fn()->void onComplete)` | Animates widget position along a quadratic curve using a control point in design coordinates over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UIElement.TweenUIPositionThen(Vector2 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates widget position in design coordinates over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `Vector2 UIElement.UIPosition` | 읽기·쓰기 · Widget position in canvas design coordinates. |
| `Vector4 UIElement.UIScreenRect` | 읽기 전용 · Last layout bounds in game pixels as x, y, width, height before clipping and pixel snapping. |

## UIImage

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## UIInput

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## UIKeyboard

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `string UIKeyboard.KeyboardText` | 읽기·쓰기 · The current edit buffer of a text input widget. |

## UIPanel

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## UIPicture

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `string UIPicture.Picture` | 읽기·쓰기 · Image asset path for a picture widget. Supports PNG, TGA and static WebP. |
| `PictureFitMode UIPicture.PictureFit` | 읽기·쓰기 · Controls how the image is stretched, cropped or contained in its widget. |
| `float UIPicture.PictureZoom` | 읽기·쓰기 · Magnification of the picture, with a minimum of 1. |

## UIProgress

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `float UIProgress.Value` | 읽기·쓰기 · The current slider or gauge value. |

## UISlider

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UISlider.AddEvent(string eventName, fn(float)->void callback) · "OnValueChanged"` | 첫 인자에 `"OnValueChanged"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `Vector4 UISlider.ThumbColor` | 읽기·쓰기 · Solid fill behind the slider handle texture, RGBA in 0..1. Transparent by default. |
| `float UISlider.Value` | 읽기·쓰기 · The current slider or gauge value. |

## UIText

부모를 따라 보기  [UITextWidget](#uitextwidget) → [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

직접 선언한 공개 멤버가 없습니다.

## UITextWidget

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UITextWidget.AddEvent(string eventName, fn(string)->void callback) · "OnLinkClick"` | 첫 인자에 `"OnLinkClick"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void UITextWidget.AddEvent(string eventName, fn(string)->void callback) · "OnLinkHover"` | 첫 인자에 `"OnLinkHover"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `string UITextWidget.Font` | 읽기·쓰기 · Registered project font name or system. An empty name restores the project default. Unknown names raise a script error. |
| `Vector4 UITextWidget.FontColor` | 읽기·쓰기 · RGBA text tint with components from 0 to 1. |
| `int UITextWidget.FontSize` | 읽기·쓰기 · Font size in design units. Writes are clamped to 1..255. |
| `LinkHit UITextWidget.GetLinkClickPoint(string id)` | Returns a clickable point in game pixels for a rich text link. Check Hit before using the coordinates. |
| `list<Vector4> UITextWidget.GetLinkRects(string id)` | Returns visible fragments of a rich text link as x, y, width, height in game pixels. Returns null if no fragment is available for the ID. |
| `float UITextWidget.LineHeight` | 읽기·쓰기 · Fixed line spacing in design pixels. Zero uses the font height. |
| `Vector4 UITextWidget.OutlineColor` | 읽기·쓰기 · RGBA color of the text outline, with components from 0 to 1. |
| `float UITextWidget.OutlineWidth` | 읽기·쓰기 · Text outline thickness in design pixels. Zero disables the outline. |
| `bool UITextWidget.RichText` | 읽기·쓰기 · Enables formatting and link tags in the text. |
| `float UITextWidget.Scatter` | 읽기·쓰기 · Set a duration in seconds to scatter rich text, or 0 to stop. Reading returns progress from 0 to 1. |
| `void UITextWidget.SetTextAlignment(UIAlignment horizontal, UIAlignment vertical)` | Aligns text within the widget. Start is left/top, End is right/bottom. Invalid values raise a script error. |
| `string UITextWidget.Text` | 읽기·쓰기 · The text displayed by a UI text widget. |
| `bool UITextWidget.TextEllipsis` | 읽기·쓰기 · Shows an ellipsis when text does not fit. |
| `float UITextWidget.TextHeight` | 읽기 전용 · Total height of the laid-out text in design pixels. |
| `int UITextWidget.TextLength` | 읽기 전용 · Number of characters excluding rich text tags. |
| `float UITextWidget.TextPerspective` | 읽기·쓰기 · Viewing distance for tilted text in design pixels, with a minimum of 1. |
| `float UITextWidget.TextTilt` | 읽기·쓰기 · Perspective text tilt in degrees, clamped to 0 through 85. Zero disables tilt. |
| `float UITextWidget.TextTiltFade` | 읽기·쓰기 · Fade distance for tilted text in design pixels. |
| `float UITextWidget.TextTiltScroll` | 읽기·쓰기 · Upward scroll distance for tilted text in design pixels. |
| `bool UITextWidget.TextWrap` | 읽기·쓰기 · Wraps text at the widget width. |
| `bool UITextWidget.TweenFontColor(Vector4 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGBA text color over the specified seconds. Returns whether the tween started. |
| `bool UITextWidget.TweenFontColorRGB(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGB text color while preserving alpha over the specified seconds. Returns whether the tween started. |
| `bool UITextWidget.TweenFontColorRGBThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGB text color while preserving alpha over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UITextWidget.TweenFontColorThen(Vector4 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGBA text color over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `float UITextWidget.TypeSpeed` | 읽기·쓰기 · Characters revealed per second. Setting this restarts the reveal. Zero disables it. |
| `int UITextWidget.VisibleCharacters` | 읽기·쓰기 · Number of characters revealed. Set to -1 to show all text. |

## UIVideo

부모를 따라 보기  [UIWidget](#uiwidget) → [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `void UIVideo.AddEvent(string eventName, fn()->void callback) · "OnVideoEnded"` | 첫 인자에 `"OnVideoEnded"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void UIVideo.AddEvent(string eventName, fn(string)->void callback) · "OnVideoError"` | 첫 인자에 `"OnVideoError"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |
| `void UIVideo.AddEvent(string eventName, fn()->void callback) · "OnVideoReady"` | 첫 인자에 `"OnVideoReady"`를 전달합니다. [발생 시점과 콜백](../NeoEngine/Scripting.md#events) |

## UIWidget

부모를 따라 보기  [UIElement](#uielement) → [GameObject](#gameobject)

| 선언과 호출 경로 | 동작 및 제약 |
|---|---|
| `float UIWidget.Alpha` | 읽기·쓰기 · UI opacity from 0 (transparent) to 1 (opaque). |
| `Vector4 UIWidget.BoardColor` | 읽기·쓰기 · RGBA tint of the widget's board sprite. Components range from 0 to 1. |
| `void UIWidget.ClearFillGradient()` | Removes the widget's linear background gradient. |
| `Vector4 UIWidget.Color` | 읽기·쓰기 · Normalized RGBA for UIText glyphs or the background and opacity of other UI widgets. |
| `Vector4 UIWidget.FillColor` | 읽기·쓰기 · Solid widget background color in RGBA from 0 to 1. Opacity also depends on widget alpha. |
| `UIFillMode UIWidget.FillMode` | 읽기·쓰기 · Selects no fill, solid color or linear gradient for the widget background only. |
| `bool UIWidget.PassClick` | 읽기·쓰기 · If true, pointer hit testing skips this widget and its children. Use for non-interactive decorations. |
| `void UIWidget.SetFillGradient(float angleDegrees, Vector4 start, Vector4 end)` | Sets a two-color background using RGBA components from 0 to 1. Degrees run clockwise in widget space. 0 fades right and 90 fades down. |
| `void UIWidget.SetUILayout(Vector4 rect, Vector2 anchorMin, Vector2 anchorMax, Vector2 pivot)` | Sets design offsets (x,y,width,height) relative to the parent anchor span. Negative size deltas allow insets. Anchors and pivot are normalized from top left. Non-finite inputs, reversed anchors or fractions outside 0..1 raise a script error. |
| `bool UIWidget.TweenAlpha(float to, float duration, TweenEase ease = TweenEase.Linear)` | Animates opacity from 0 to 1 over the specified seconds. Returns whether the tween started. |
| `bool UIWidget.TweenAlphaThen(float to, float duration, TweenEase ease, fn()->void onComplete)` | Animates opacity from 0 to 1 over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UIWidget.TweenBoardColor(Vector4 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGBA board tint over the specified seconds. Returns whether the tween started. |
| `bool UIWidget.TweenBoardColorRGB(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGB board tint while preserving alpha over the specified seconds. Returns whether the tween started. |
| `bool UIWidget.TweenBoardColorRGBThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGB board tint while preserving alpha over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UIWidget.TweenBoardColorThen(Vector4 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGBA board tint over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UIWidget.TweenColor(Vector4 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGBA tint over the specified seconds. Returns whether the tween started. |
| `bool UIWidget.TweenColorRGB(Vector3 to, float duration, TweenEase ease = TweenEase.Linear)` | Animates normalized RGB tint while preserving alpha over the specified seconds. Returns whether the tween started. |
| `bool UIWidget.TweenColorRGBThen(Vector3 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGB tint while preserving alpha over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
| `bool UIWidget.TweenColorThen(Vector4 to, float duration, TweenEase ease, fn()->void onComplete)` | Animates normalized RGBA tint over the specified seconds. Calls onComplete when finished. Returns whether the tween started. |
