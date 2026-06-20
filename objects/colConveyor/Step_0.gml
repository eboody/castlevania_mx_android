if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

// we don't want the sound to drone on
// so we only play if Simon is riding it
audio_play = false;

/// @desc push Simon and enemies
with (parPlayer) {
	if (place_meeting(x, y + 1, other) && !place_meeting(x + other.push_direction, y, parSolid)) {
		x += other.push_direction;
		
		other.audio_play = true;
	}
}
	
with (parFoe) {
	if (place_meeting(x, y + 1, other) && !place_meeting(x + other.push_direction, y, parSolid)) {
		x += other.push_direction;
	}
}

// we only do this when Simon is riding
if (audio_play) {
	if (!audio_is_playing(audio_pushing)) {
		mx_rumble(0, mx_time_seconds(1), 0.3);
		mx_audio_play_sfx(audio_pushing);
	}
}