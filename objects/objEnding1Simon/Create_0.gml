scope = global; // reduce variable lookup

// allow screen to be auto-skipped
if (scope.mx_settings_tweak_skip_intro_ending) {
	alarm[0] = 1;
} else {
	alarm[0] = mx_time_seconds(30); // timed for bgmEnding1
}

// the dawn breaks!
with (objEnding1Atmos) {
	// rising very slowly
	vspeed = -0.01;
}

// pause for effect
audio_stop_all();

// play the awesome 8-bit rendition of Super Castlevania IV dracula's death by Loeder
// play the original credits music will play on the next screen
// so that ending2 has that song all to itself since it's timed perfectly
mx_audio_play_fanfare(bgmEnding1);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);