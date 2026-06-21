# Castlevania MX Android 20:9 build writeup

This document explains how the working `castlevania_mx.20x9.apk` build was achieved, including the failed approaches and the final approach that tested correctly on-device.

## Goal

Make Castlevania MX render in true 20:9 on Android without stretching or blurring:

- original game resolution: `384x216` (16:9)
- 20:9 target at same vertical resolution: `480x216`
- gameplay should show extra horizontal world area
- menus, title, intro, and cinematic rooms should preserve the original 16:9 composition centered inside the wider surface

The final APK is:

```text
/home/eran/Roms/androidgames/castlevania_mx.20x9.apk
```

The source repo/workspace is:

```text
/home/eran/Roms/androidgames/castlevania_mx_build/project_20x9_letterbox_menus
```

## Important commits

```text
5faea26 Add multi-aspect Android APK builder
26ae59e Center non-gameplay rooms with camera x offset
13a0c54 Keep Android 20x9 surface sized during menus
201a4eb Initial Castlevania MX Android 20x9 source
```

The successful 20:9 visual fix is commit:

```text
26ae59e Center non-gameplay rooms with camera x offset
```

## Key discovery: GameMaker room views matter

The first attempt only changed the global video width from `384` to `480` in:

```text
scripts/scrMain/scrMain.gml
```

Relevant original values:

```gml
scope.mx_ui_video_width_min = 384;
scope.mx_ui_video_height_min = 216;
```

Changing only that global caused a bad/blurry result, because GameMaker rooms still had 384-wide view/camera/port settings. The app was effectively scaling a 384-wide scene instead of rendering more world.

The fix had to patch both runtime camera code and room `.yy` first-view settings.

## Final 20:9 dimensions

The 20:9 target keeps the original vertical resolution:

```text
target_width = 480
height       = 216
```

The original 16:9 menu/layout width remains:

```text
menu_base_width = 384
```

To center original 384-wide menu/cinematic content inside the 480-wide camera, use:

```text
menu_xview = (384 - 480) / 2 = -48
```

## Final strategy

### Gameplay rooms

Actual gameplay rooms are rooms named `rmStage*`, except `rmStage_NULL`.

For those rooms:

```text
wview = 480
wport = 480
hview = 216
hport = 216
xview = 0
xport = 0
```

This gives true 20:9 gameplay: the camera sees a wider slice of the stage.

### Non-gameplay rooms

Non-gameplay rooms include title, intro, menus, shop/status/tutorial, endings, credits, transitions, `rmCutsceneFall`, and `rmStage_NULL`.

For those rooms, the successful approach is:

```text
wview = 480
wport = 480
hview = 216
hport = 216
xview = -48
xport = 0
```

This means the render port is **not** shifted. Instead, the camera looks 48 pixels to the left, so the original room coordinates `0..384` appear centered within the 480-wide camera.

This was the key fix.

## Failed centering approach

Do **not** use this for non-gameplay rooms:

```text
wview = 384
wport = 384
xview = 0
xport = 48
```

That looked reasonable on paper, but on-device it pushed menu/cinematic content too far to the right. The working fix was to keep the viewport/port full width and use negative `xview` instead:

```text
wview = 480
wport = 480
xview = -48
xport = 0
```

## Runtime surface/GUI sizing

The Android/GameMaker application surface must remain 20:9 even while menu rooms use original 16:9 layout logic. Otherwise Android/GameMaker may letterbox everything, including gameplay.

### Room Start: `objects/objMain/Other_4.gml`

At room start, force the application surface and GUI to `480x216`:

```gml
if (surface_exists(application_surface)) {
    surface_resize(application_surface, 480, 216);
}
display_set_gui_size(480, 216);
```

Then set global UI width depending on whether this is actual gameplay:

```gml
var __mx_room_name = room_get_name(room);
if (string_starts_with(__mx_room_name, "rmStage") && rmStage_NULL != room) {
    scope.mx_ui_video_width_min = 480;
    scope.mx_ui_video_height_min = 216;
} else {
    scope.mx_ui_video_width_min = 384;
    scope.mx_ui_video_height_min = 216;
}
```

The non-gameplay globals stay at `384x216` so existing menu layout math continues to use the original coordinate system.

### Persistent Step guard: `objects/objMain/Step_0.gml`

`application_surface` may not exist during Room Start, so the final build also enforces the surface size at the top of `objMain/Step_0.gml`, before any early returns:

```gml
if (surface_exists(application_surface)) {
    if (surface_get_width(application_surface) != 480 || surface_get_height(application_surface) != 216) {
        surface_resize(application_surface, 480, 216);
    }
}
display_set_gui_size(480, 216);
```

## Player-spawn camera setup

Some cinematic/non-stage rooms spawn the player, so `objects/objSpawnPlayer/Create_0.gml` also needs aspect-aware camera setup.

The working shape is:

```gml
if (surface_exists(application_surface)) {
    surface_resize(application_surface, 480, 216);
}
display_set_gui_size(480, 216);

var camera_view_w = 480;
var camera_view_h = 216;
var camera_port_x = 0;
var camera_view_x = -48;

var __mx_actual_stage = string_starts_with(room_get_name(room), "rmStage") && rmStage_NULL != room;
if (__mx_actual_stage) {
    camera_view_x = 0;
}

scope.mx_ui_video_width_min = (__mx_actual_stage ? 480 : 384);
scope.mx_ui_video_height_min = camera_view_h;

camera_set_view_size(view_camera, camera_view_w, camera_view_h);
view_set_wport(view_camera, camera_view_w);
view_set_hport(view_camera, camera_view_h);
view_set_xport(view_camera, camera_port_x);
view_set_yport(view_camera, 0);
camera_set_view_pos(view_camera, camera_view_x, 0);
```

Then normal target-follow code continues after this.

## Source verification expectations

For the 20:9 source workspace:

- 19 actual stage rooms should have `wport=480`, `wview=480`, `xport=0`, `xview=0`
- 24 non-stage rooms should have `wport=480`, `wview=480`, `xport=0`, `xview=-48`
- `objMain/Other_4.gml` should resize the surface to `480x216`
- `objMain/Step_0.gml` should enforce the same size every frame
- `objSpawnPlayer/Create_0.gml` should call `camera_set_view_pos(view_camera, camera_view_x, 0)`

## Build command / reusable builder

The repo now includes a Rust builder that can generate multiple aspect ratios from the successful 20:9 pattern:

```bash
cd /home/eran/Roms/androidgames/castlevania_mx_build/project_20x9_letterbox_menus
cargo run --manifest-path tools/aspect_builder/Cargo.toml
```

It generates variant source workspaces under:

```text
/home/eran/Roms/androidgames/castlevania_mx_build/aspect_variants/
```

And APKs in:

```text
/home/eran/Roms/androidgames/
```

The builder uses height `216` and these widths:

```text
20:9 = 480x216
16:9 = 384x216
4:3  = 288x216
3:2  = 324x216
1:1  = 216x216
```

For a 20:9-only rebuild:

```bash
cargo run --manifest-path tools/aspect_builder/Cargo.toml -- --only 20x9
```

For patch-only source generation without building APKs:

```bash
cargo run --manifest-path tools/aspect_builder/Cargo.toml -- --patch-only
```

## Narrower-than-16:9 menu/cinematic handling

The wide 20:9 fix centers non-gameplay 16:9 content by using a wider camera and negative `xview`:

```text
20:9 non-stage: camera/view 480x216, port 480x216, xview=-48, yview=0
```

That approach must **not** be inverted for narrower aspects. A 4:3 build using `wview=288` and `xview=48` crops the original 384-wide menu/cinematic canvas.

For narrower-than-16:9 variants, preserve the full original 384-wide content and make the non-gameplay camera taller to match the target aspect, then scale that camera into the smaller port:

```text
4:3  non-stage: view 384x288, port 288x216, xview=0, yview=-36
3:2  non-stage: view 384x256, port 324x216, xview=0, yview=-20
1:1  non-stage: view 384x384, port 216x216, xview=0, yview=-84
```

This keeps menus/cinematics fully visible by shrinking the 16:9 authored content instead of cropping it. Actual gameplay rooms still use the requested target camera size (`288x216`, `324x216`, or `216x216`) because those variants intentionally change gameplay framing.

## Igor / GameMaker build behavior

GameMaker Igor can successfully run Gradle but still exit non-zero with:

```text
System.ArgumentException: The value cannot be an empty string. (Parameter 'destFileName')
```

This is a known final-copy quirk. If the log contains:

```text
BUILD SUCCESSFUL
```

then copy the generated release APK from the Gradle output under the build cache and verify that copied APK.

The Rust builder already handles this behavior: it treats `BUILD SUCCESSFUL` as success and copies the generated release APK manually.

## Verification commands

For an APK:

```bash
zipalign -c -p 4 /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
apksigner verify --verbose /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
aapt dump badging /home/eran/Roms/androidgames/castlevania_mx.20x9.apk | grep -E "package:|sdkVersion|targetSdkVersion|application-label:'|launchable-activity|native-code"
sha256sum /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
```

The verified package remains:

```text
package: com.mordenkainen.castlevaniamx
label: Castlevania MX
min SDK: 23
target SDK: 35
ABI: arm64-v8a
```

## Important caveat

All variants keep the same Android package name:

```text
com.mordenkainen.castlevaniamx
```

So Android treats each APK as an update to the same app. They will not install side-by-side unless the package name is changed, and changing package name may split save data.

## Summary

The working 20:9 build is not just a global width change. The successful recipe is:

1. Keep the Android application surface at `480x216` at all times.
2. Use `480x216` cameras for actual gameplay rooms.
3. Preserve menu/cinematic layout logic at `384x216`.
4. For menu/cinematic room views, use a full-width `480` port with `xview=-48`, not a shifted `xport=48`.
5. Patch player-spawn camera setup the same way for cinematic rooms that spawn the player.
6. Rebuild with Igor, manually handling the final-copy quirk if needed.
7. Verify with `zipalign`, `apksigner`, `aapt`, and on-device visual testing.

## Runtime aspect menu update

The separate fixed-aspect APK workflow was later replaced by a single runtime-selectable Android APK. The in-game Settings screen now includes an **Aspect Ratio** row with:

```text
20:9
16:9
4:3
3:2
1:1
```

The selected value is stored in settings as `video_aspect`, mirrored at runtime as `global.mx_settings_video_aspect`, and defaults to `20:9` so existing patched installs keep the behavior of the previous `castlevania_mx.20x9.apk` unless changed by the player.

The runtime implementation centralizes all aspect math in:

```text
scripts/scrAspect/scrAspect.gml
```

That helper owns:

- `mx_aspect_get()` — maps the selected index to `{ label, slug, width, height }`
- `mx_aspect_apply_surface()` — keeps `application_surface` and GUI size matched to the selected output size
- `mx_aspect_is_actual_stage()` — detects gameplay stages (`rmStage*`, excluding `rmStage_NULL`)
- `mx_aspect_get_camera_config()` — calculates gameplay vs non-gameplay camera shapes
- `mx_aspect_apply_camera()` — applies view size, port size, port position, and camera position

The Settings menu integration touches:

```text
objects/objSettings/Create_0.gml
objects/objSettings/Draw_0.gml
objects/objSettings/Step_0.gml
scripts/scrSave/scrSave.gml
scripts/scrMain/scrMain.gml
```

When the user changes the aspect row, the settings room immediately resizes the app surface, reapplies the non-gameplay camera config, and resets the window. The choice is saved by the existing settings cleanup/save event path, so it persists across launches.

The key rule did not change: gameplay rooms use the selected output size directly, while menus/cinematics use the fit/center strategy from this writeup.

For example, at `20:9`:

```text
gameplay:     view 480x216, port 480x216, xview=0
non-gameplay: view 480x216, port 480x216, xview=-48
```

At `4:3`:

```text
gameplay:     view 288x216, port 288x216, xview=0, yview=0
non-gameplay: view 384x288, port 288x216, xview=0, yview=-36
```

This lets one APK switch between all supported aspect ratios without rebuilding.

## Black bars / stale side-content fix

After dynamic aspect switching, one more issue showed up in 20:9 non-gameplay rooms. Returning from gameplay to the title could show sky/background in the side pillar areas that were supposed to be black.

There were two related causes:

1. Some pixels could be stale from the previous camera/surface state.
2. In 20:9 non-gameplay rooms, the wider camera can actively draw room background/sky into the side regions before the title/menu finishes drawing.

The first mitigation was to clear the frame to black early in the existing skybox/parallax draw path:

```text
objects/objMain/Draw_72.gml
```

```gml
draw_clear(c_black);
```

That prevents old pixels from surviving between frames, but it is not enough if later background drawing paints into the side bars again.

The final fix adds a Draw End overlay:

```text
objects/objMain/Draw_73.gml
```

registered in:

```text
objects/objMain/objMain.yy
```

The Draw End event calls:

```gml
mx_aspect_draw_black_bars();
```

That helper lives in `scripts/scrAspect/scrAspect.gml`. It does nothing in actual gameplay stages, because gameplay is supposed to use the full selected aspect. In non-gameplay rooms it draws opaque black rectangles over the regions outside the authored `384x216` content after normal room/background drawing has completed.

For 20:9 non-gameplay rooms, the camera is `480x216` with `xview=-48`, so the visible coordinate range is:

```text
x = -48..432
y = 0..216
```

The authored menu/title canvas is:

```text
x = 0..384
y = 0..216
```

So Draw End paints:

```text
left bar:  x=-48..0
right bar: x=384..432
```

For narrow non-gameplay modes, the same helper paints the top/bottom bands created by the taller fit camera. Example for 4:3:

```text
visible camera: x=0..384, y=-36..252
authored menu:  x=0..384, y=0..216
black bars:     y=-36..0 and y=216..252
```

This overlay must run after normal room/background drawing. Clearing early is useful, but the late overlay is what guarantees the bars stay black even if a room background, skybox, fade, or transition draws into those coordinates.
