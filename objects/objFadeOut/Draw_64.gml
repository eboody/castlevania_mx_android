/// @desc fullscreen fade
// This runs in the GUI draw path. Menus intentionally keep
// mx_ui_video_width_min at 384 for layout, but fade transitions must cover the
// full selected output surface (480x216 at 20:9, 288x216 at 4:3, etc.).
var __mx_aspect = mx_aspect_get();
draw_sprite_stretched(sprite_index, image_index, 0, 0, __mx_aspect.width, __mx_aspect.height);