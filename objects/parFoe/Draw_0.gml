/// @desc flash when hit
if (0 < i_frames) {
	// flash every other frame
	if (0 == i_frames % 2) {
		current_pal = 9;
	} else {
		current_pal = 8;
	}
} else {
	// normal colours
	current_pal = 0;
}

mx_gfx_draw_sprite_palette(palGlobal, current_pal);