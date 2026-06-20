/// @desc exit or flip codex
// fetch user input
mx_input_read();

// we need to keep updating to show the timer running
status_slot.run_time = scope.mx_state_run_time;

status_text = mx_game_status_text(status_slot);

// flip codex
if (kAccept) {
	// play sound for flipping
	mx_audio_play_sfx(sndMenuSelect);
	
	room_goto(rmCodex);
}

// back out to game
if (kCancel || kMap) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	// we only need to close this room
	// the current room had been set as persistent
	// so we'll go back to that
	room_goto(scope.mx_state_goto);
}