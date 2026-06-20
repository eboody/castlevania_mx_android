/// @desc fake end of stage
if (state_orb && !state_touched) {
	visible = false;
	state_touched = true;
	
	// stop for dramatic effect
	audio_stop_all();
	
	// play the iconic music
	mx_audio_play_fanfare(fanExitOrb);
}