/// @desc show sprite & description
// this needs to be on Draw End to draw on top of the boxes
// using this same object, which is beneath them.

// sprite animates for 2 frames
draw_sprite(sprCodexEntries, codex_sprite_index, codex_sprite_x, codex_sprite_y);

// description
draw_set_color(c_white);
draw_set_font(fntMessage);
draw_text_ext(codex_desc_x, codex_desc_y, codex_desc_text, scope.mx_ui_text_separation, scope.mx_ui_video_width_min - 16);