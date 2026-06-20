/// @desc flip tutorial, exit
// fetch user input
mx_input_read();

// flip tutorial
if (kAccept) {
	// play sound for flipping
	mx_audio_play_sfx(sndMenuSelect);
	
	room_goto(rmTutorial2);
}

// back out to game
if (kCancel) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	// we only need to close this room
	// the current room had been set as persistent
	// so we'll go back to that
	room_goto(scope.mx_state_goto);
}