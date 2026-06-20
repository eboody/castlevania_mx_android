# Fixing Castlevania MX for aspect ratios narrower than 16:9

This note documents the issue found when building Castlevania MX for aspect ratios smaller than the original 16:9 canvas, and the fix that keeps menus/cinematics visible without undoing narrow gameplay framing.

## Background

Castlevania MX is authored around a `384x216` canvas:

```text
384 / 216 = 16:9
```

The multi-aspect Android builds keep the vertical gameplay resolution at `216` and change the width:

```text
20:9 = 480x216
16:9 = 384x216
4:3  = 288x216
3:2  = 324x216
1:1  = 216x216
```

For gameplay rooms, changing the camera width is intentional:

- wider-than-16:9 shows more horizontal world space
- narrower-than-16:9 shows less horizontal world space

Menus, title screens, intro/cinematic rooms, shop/status/tutorial screens, and other non-gameplay rooms are different: their composition and UI positions are authored for `384x216`. Cropping them creates broken or missing menu items.

## The bug

The first multi-aspect builder used one non-gameplay rule for all target widths:

```text
non-stage view width = target width
non-stage view height = 216
xview = (384 - target_width) / 2
```

This works for 20:9:

```text
target_width = 480
xview = (384 - 480) / 2 = -48
view = 480x216
```

The 480-wide camera sees the original `0..384` menu content centered inside the wider frame.

But for narrower variants, the same formula becomes cropping:

```text
4:3 target_width = 288
xview = (384 - 288) / 2 = 48
view = 288x216
```

That means the camera only sees `x=48..336` of the original `384`-wide menu/cinematic canvas. Anything near the left or right edge is cut off.

## Core lesson

Wide and narrow variants need different non-gameplay strategies.

### Wide variants: center by widening the camera

For aspect ratios wider than 16:9, keep the original 216 height, widen the non-gameplay camera, and shift `xview` left so the authored 384-wide content is centered:

```text
20:9 non-stage: view 480x216, port 480x216, xview=-48, yview=0
16:9 non-stage: view 384x216, port 384x216, xview=0,   yview=0
```

Do not use a shifted render port (`xport=48`) for 20:9 menus. On Android/GameMaker that compounded with display scaling and pushed menus/cinematics too far right. The working wide approach is a full-width port with a camera-coordinate offset.

### Narrow variants: preserve width by making the camera taller

For aspect ratios narrower than 16:9, do **not** shrink the non-gameplay camera width. Instead:

1. keep the non-gameplay camera width at the authored `384`
2. calculate a taller camera height that matches the target aspect
3. center that taller camera vertically around the original `216` canvas
4. render the larger camera into the smaller target port

This scales the whole `384x216` menu/cinematic canvas down to fit, instead of cropping its sides.

The formula is:

```text
nonstage_view_w = 384
nonstage_view_h = 384 * 216 / target_width
nonstage_xview  = 0
nonstage_yview  = (216 - nonstage_view_h) / 2
port_w          = target_width
port_h          = 216
```

Concrete values:

```text
4:3 target: 288x216
non-stage view: 384x288
port:           288x216
xview/yview:    0, -36

3:2 target: 324x216
non-stage view: 384x256
port:           324x216
xview/yview:    0, -20

1:1 target: 216x216
non-stage view: 384x384
port:           216x216
xview/yview:    0, -84
```

## Gameplay still uses the target aspect

This non-gameplay fit rule should not be applied to actual stage rooms.

Actual gameplay rooms (`rmStage*` except `rmStage_NULL`) use the selected target camera directly:

```text
20:9 gameplay: view 480x216 -> port 480x216
16:9 gameplay: view 384x216 -> port 384x216
4:3  gameplay: view 288x216 -> port 288x216
3:2  gameplay: view 324x216 -> port 324x216
1:1  gameplay: view 216x216 -> port 216x216
```

That preserves the point of the narrow variants: gameplay is framed for the target display shape.

## Builder implementation

The Rust builder now models non-gameplay cameras through a helper equivalent to:

```rust
fn nonstage_view(width: i32) -> NonStageView {
    if width >= 384 {
        NonStageView {
            view_w: width,
            view_h: 216,
            xview: (384 - width) / 2,
            yview: 0,
        }
    } else {
        let view_h = 384 * 216 / width;
        NonStageView {
            view_w: 384,
            view_h,
            xview: 0,
            yview: (216 - view_h) / 2,
        }
    }
}
```

Room first-view metadata for non-stage rooms uses:

```text
wview = nonstage_view_w
hview = nonstage_view_h
wport = target_width
hport = 216
xview = nonstage_xview
yview = nonstage_yview
xport = 0
yport = 0
```

`objSpawnPlayer/Create_0.gml` uses the same distinction for cinematic/non-stage rooms that spawn the player.

## Verification checklist

For a generated narrow source workspace:

```text
4:3:
  non-stage rooms: wview=384, hview=288, wport=288, hport=216, xview=0, yview=-36
  stage rooms:     wview=288, hview=216, wport=288, hport=216, xview=0, yview=0

3:2:
  non-stage rooms: wview=384, hview=256, wport=324, hport=216, xview=0, yview=-20
  stage rooms:     wview=324, hview=216, wport=324, hport=216, xview=0, yview=0

1:1:
  non-stage rooms: wview=384, hview=384, wport=216, hport=216, xview=0, yview=-84
  stage rooms:     wview=216, hview=216, wport=216, hport=216, xview=0, yview=0
```

Static source verification should still report:

```text
19 stage rooms
24 non-stage rooms
bad=[]
```

APK verification should include:

```bash
zipalign -c -p 4 castlevania_mx.4x3.apk
apksigner verify --verbose castlevania_mx.4x3.apk
aapt dump badging castlevania_mx.4x3.apk
```

## Dynamic aspect setting implication

If aspect ratio becomes a runtime setting instead of separate APKs, the same rule must move into runtime GML helpers:

- selected target width controls gameplay camera width and app surface width
- non-gameplay camera shape depends on whether target width is wider or narrower than `384`
- wide non-gameplay modes center by changing `xview`
- narrow non-gameplay modes fit by increasing camera height and changing `yview`

The dynamic implementation should centralize this in one aspect helper script rather than duplicating calculations in `objMain`, `objSpawnPlayer`, room-start code, settings UI, and future screen-space effect fixes.
