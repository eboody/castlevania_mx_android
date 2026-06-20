/// @desc CHEAT invulnerability
if (!scope.mx_debug_cheats_enable) {
	return;
}

i_frames = mx_time_seconds(10);

mx_audio_play_sfx(sndPickupUpgrade);

// show cheat activation message
with (instance_create_depth(x, y, 0, objPopupText)) {
	text_value = "CHEAT: 10 seconds invulnerability";
}