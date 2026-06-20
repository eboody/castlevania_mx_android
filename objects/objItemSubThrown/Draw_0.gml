/// @desc flash
if (0 == ++flash % 2) {
	current_pal = 7;
} else {
	current_pal = 8;
}

mx_gfx_draw_sprite_palette(palGlobal, current_pal);