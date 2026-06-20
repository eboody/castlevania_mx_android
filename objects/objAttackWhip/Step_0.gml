if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

// whip attacks are cancelled if Simon is interrupted
if (!parPlayer.attacking) {
	instance_destroy();
}