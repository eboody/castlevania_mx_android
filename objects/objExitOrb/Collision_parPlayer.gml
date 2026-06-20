/// @desc stop everything
if (!player_collected) {
	vspeed = 0;
	visible = false;
	player_collected = true;

	// stop player (+whip +subweapons)	
	with (parPlayer) {
		player_orb_freeze = true;
	}
	
	// remove on-going effects like stopwatch
	// otherwise the previous BGM will resume
	instance_destroy(objAttackStopWatch);
	
	// just in case destroy all enemies
	instance_destroy(parFoe);
	
	// stop for dramatic effect
	audio_stop_all();
	
	// play the iconic music
	mx_audio_play_fanfare(fanExitOrb);

	// count hp + hearts after the fanfare stops playing
	alarm[2] = mx_time_seconds(5.5);
}