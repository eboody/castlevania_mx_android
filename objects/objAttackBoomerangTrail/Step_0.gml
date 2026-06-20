if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

// "fade out"
if ((4 * 3) <= ++anim_frame) {
	instance_destroy();
}