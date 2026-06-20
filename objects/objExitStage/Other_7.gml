/// @desc stop & play sound
// never loop the animation	
image_speed = 0;
image_index = 4;

// only play once per open / close animation
if (door_play_sound) {
	door_play_sound = false;
	
	// play the sound in sync with the opening/closing
	mx_audio_play_sfx(sndDoor);
}