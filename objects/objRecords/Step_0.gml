/// @desc return to menu
// fetch user input
mx_input_read();

// back out
if (kCancel || kAccept) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	room_goto(rmTitleMX);
}