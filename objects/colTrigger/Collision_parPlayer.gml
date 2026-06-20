if (mx_game_is_paused()) {
	return;
}

/// @desc show target
// on purpose: first compare, then decrement
if ((!require_ducking || other.ducking) && 0 == wait_counter--) {
	mx_audio_play_sfx(sndPickup1Up);
	
	instance_activate_object(target);
		
	instance_destroy();
}