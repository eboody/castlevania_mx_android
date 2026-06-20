scope = global; // reduce variable lookup

goto_room = scope.mx_state_goto;

// stop walking when it reaches the middle of the screen
room_middle_x = (room_width / 2) - 8;

// allow screen to be auto-skipped
if (scope.mx_settings_tweak_skip_intro_ending) {
	alarm[0] = 1;
} else {
	alarm[0] = mx_time_seconds(8);
}

// prepare
audio_stop_all();

// play the iconic entrance music
mx_audio_play_fanfare(bgmFanfarePrologue);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);

// set Simon to walk from right to left
hspeed = -1;