/// @desc user can skip, konami code
// fetch user input
mx_input_read();

// listen for the konami code action sequence
// using equivalent NES controller inputs
// (B was Attack and A was Jump)
if (kUpTap || kDownTap || kLeftTap || kRightTap || kAttack || kJump) {
	switch (konami_code_position) {
		case 0: konami_code_position = kUpTap ? 1 : 0; break;
		case 1: konami_code_position = kUpTap ? 2 : 0; break;
		case 2: konami_code_position = kDownTap ? 3 : 0; break;
		case 3: konami_code_position = kDownTap ? 4 : 0; break;
		case 4: konami_code_position = kLeftTap ? 5 : 0; break;
		case 5: konami_code_position = kRightTap ? 6 : 0; break;
		case 6: konami_code_position = kLeftTap ? 7 : 0; break;
		case 7: konami_code_position = kRightTap ? 8 : 0; break;
		case 8: konami_code_position = kAttack ? 9 : 0; break;
		case 9: konami_code_position = kJump ? 10 : 0; break;
	}
	
	if (10 == konami_code_position) {
		konami_code_position = 0;
		
		// this is what will be checked throughout the game
		scope.mx_debug_konami_code = true;
		
		// get ready to rock & roll
		mx_rumble(0, 0.5);
		
		// let the player know they succeeded
		mx_audio_play_sfx(sndGlassBreak);
	}
}

// allow user to skip and go directly to title screen
if (kAccept || kPause) {
	// if jump happens to be the accept or pause
	// don't immediately skip to title when activating the code
	// otherwise the player won't hear the audio cue
	alarm[0] = scope.mx_debug_konami_code ? mx_time_seconds(1) : 1;
}