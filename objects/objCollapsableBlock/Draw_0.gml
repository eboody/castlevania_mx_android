/// @desc rotate sprite as it falls
if (player_touched && 0 >= collapse_real_counter) {
	mx_gfx_draw_sprite_rotation();
} else {
	draw_self();
}