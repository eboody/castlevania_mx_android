event_inherited();

foe_goes_oob = true;

mx_col_init();

yspeed_accel = 0.2;

////REVIEW do we really need 32 iterations?
// just in case this spawns inside a wall
repeat (16) {
	if (place_meeting(x, y, parSolid)) {
		--y;
	}
}

mx_audio_play_sfx(sndWaterSplash);