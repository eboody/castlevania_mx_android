# Castlevania MX Android aspect-ratio builds

Unofficial Android aspect-ratio build workspace for **Castlevania MX**.

This repository/workspace contains local build tooling and source-level viewport patches used to produce Android APK variants for multiple display shapes:

- `20:9` / `480x216`
- `16:9` / `384x216`
- `4:3` / `288x216`
- `3:2` / `324x216`
- `1:1` / `216x216`

The goal is to preserve Castlevania MX's original pixel-art presentation while making practical Android builds for modern and unusual displays.

## Credit

**All credit for Castlevania MX itself goes to MordenkainenXOR.**

Original release post:

<https://www.reddit.com/r/castlevania/comments/1thiy4t/castlevania_mx_fangame_released/>

Reddit username: **u/MordenkainenXOR**

MordenkainenXOR created and released the Castlevania MX fangame. This workspace does **not** claim authorship of the game, its design, assets, music, codebase, characters, or creative direction. The changes here are only local Android build/aspect-ratio adaptations layered on top of the original Castlevania MX project.

## What was changed

The original game targets a `384x216` 16:9 presentation. The aspect-ratio work changes GameMaker camera/view/application-surface behavior so the game can be built for alternate Android display shapes.

### 20:9 gameplay

The 20:9 variant uses a `480x216` gameplay camera. This keeps the original vertical resolution and exposes extra horizontal world space during gameplay.

Actual stage rooms use:

```text
view/camera: 480x216
port:        480x216
xview:       0
```

### Menus and cinematics in wide builds

Menus, title screens, intro/cinematic rooms, shop/status/tutorial screens, and other non-gameplay rooms were authored around the original `384x216` canvas. For 20:9, those rooms are kept visually centered instead of stretched or widened.

The successful wide-screen strategy is:

```text
20:9 non-gameplay view/camera: 480x216
20:9 non-gameplay port:        480x216
xview:                         -48
xport:                         0
```

This makes the camera look at the original 384-wide content centered inside the wider 480-wide frame.

Important: do **not** use `wview=384, wport=384, xport=48` for the wide menu/cinematic case. On-device, that shifted the menus too far right.

### Menus and cinematics in narrow builds

Narrower-than-16:9 builds need a different strategy. Simply reversing the 20:9 trick crops the menu/cinematic content.

Instead, non-gameplay rooms preserve the original 384-wide canvas and use a taller camera that scales into the narrow target port:

```text
4:3 non-gameplay: view 384x288 -> port 288x216, xview=0, yview=-36
3:2 non-gameplay: view 384x256 -> port 324x216, xview=0, yview=-20
1:1 non-gameplay: view 384x384 -> port 216x216, xview=0, yview=-84
```

That keeps menus/cinematics fully visible by scaling the authored 16:9 presentation down to fit the target aspect instead of cutting off the sides.

Gameplay rooms in those variants still use the requested gameplay camera size:

```text
4:3 gameplay: 288x216
3:2 gameplay: 324x216
1:1 gameplay: 216x216
```

## Environment-effect fixes

After widening the gameplay camera, a few old fixed-width assumptions became visible:

### Skybox / back-most background

`objMain/Draw_72.gml` manually redraws the room skybox sprite. The original skybox sprites are 384 pixels wide, so `draw_sprite(...)` left the expanded 20:9 sides uncovered.

The fix draws the skybox across the active camera width:

```gml
draw_sprite_stretched(
    skybox_sprite,
    layer_background_get_index(skybox_background),
    camera_get_view_x(view_camera),
    camera_get_view_y(view_camera),
    camera_get_view_width(view_camera),
    sprite_get_height(skybox_sprite)
);
```

### Rain

`objRain/Step_0.gml` originally spawned particles in a 384-wide player-centered band:

```gml
parPlayer.x - 192 ... parPlayer.x + 192
```

That left the widened side areas without rain. The fix spawns particles across the live camera bounds, with padding for diagonal motion.

## Dynamic aspect-ratio build

Current work is moving from separate fixed-aspect APKs to one runtime-selectable APK.

The in-game Settings menu now has an **Aspect Ratio** row that cycles through:

```text
20:9
16:9
4:3
3:2
1:1
```

The setting is saved in `settings.sav` as `video_aspect` and loaded on startup. The current default remains `20:9` so existing patched installs behave like the previous `castlevania_mx.20x9.apk` unless the user changes the setting.

A dynamic APK can be built with the normal Igor Android package flow. The current local output is:

```text
/home/eran/Roms/androidgames/castlevania_mx.dynamic-aspect.apk
```

The important runtime code lives in:

```text
scripts/scrAspect/scrAspect.gml
objects/objMain/Other_4.gml
objects/objMain/Step_0.gml
objects/objSpawnPlayer/Create_0.gml
objects/objSettings/*
scripts/scrSave/scrSave.gml
```

## Fixed-variant builder

Earlier fixed-variant builds were generated with the Rust tool in:

```text
tools/aspect_builder/
```

That tool documents and preserves the separate-APK workflow, but the active direction is the dynamic runtime setting above. If you need to regenerate separate fixed APKs from this dynamic branch, update the builder first or use the pre-dynamic commit history where the build-time replacement blocks still match.

Historical fixed APK names were:

```text
castlevania_mx.20x9.apk
castlevania_mx.16x9.apk
castlevania_mx.4x3.apk
castlevania_mx.3x2.apk
castlevania_mx.1x1.apk
```

## Verification

After building, verify APKs with:

```bash
zipalign -c -p 4 /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
apksigner verify --verbose /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
aapt dump badging /home/eran/Roms/androidgames/castlevania_mx.20x9.apk | grep -E "package:|sdkVersion|targetSdkVersion|application-label:'|launchable-activity|native-code"
sha256sum /home/eran/Roms/androidgames/castlevania_mx.20x9.apk
```

The package currently remains:

```text
com.mordenkainen.castlevaniamx
```

Because every variant uses the same package name, Android treats them as updates to the same app. They will not install side-by-side unless the package identity is changed, and changing package identity may separate save data.

## Important caveats

These are unofficial local builds, not an upstream release by MordenkainenXOR.

The APKs should be tested on real devices. Static checks can verify signing, package metadata, and build integrity, but they cannot prove that every boss arena, scripted camera lock, cinematic, UI overlay, particle effect, or background layer looks correct in every aspect ratio.

Potential visual/gameplay caveats:

- widened gameplay can reveal offscreen staging in some rooms
- narrow gameplay intentionally shows less horizontal world space
- boss arenas and scripted camera locks may need per-room review
- screen-space effects may still contain old fixed-width assumptions
- all variants share one package name unless deliberately changed

## Documentation

Detailed technical writeup:

```text
docs/20x9-build-writeup.md
```

That document explains the 20:9 implementation history, failed approaches, final camera strategy, narrow-aspect menu/cinematic handling, Igor build behavior, and verification commands.
