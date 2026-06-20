/// @desc cooldown
if (0 >= --cooldown) {
	if (place_meeting(x, y - 1, parPlayer)) {
		// cannot be just standing there
		if (0 != parPlayer.xspeed) {
			cooldown = mx_time_seconds(2);
		
			mx_audio_play_sfx(sndWaterSplash);
		
			if (noone != spawn_debris) {
				repeat (4) {
					instance_create_depth(x + irandom_range(-8, 8), y - 8, depth, spawn_debris);
				}
			}
		}
	}
}