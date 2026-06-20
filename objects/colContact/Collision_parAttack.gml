/// @desc spawn object
if (0 >= cooldown) {
	cooldown = mx_time_seconds(2);
	
	mx_audio_play_sfx(sndWaterSplash);
	
	if (noone != spawn_object) {
		instance_create_depth(x, y - 8, depth, spawn_object);
	}
	
	if (noone != spawn_debris) {
		repeat (4) {
			instance_create_depth(x + irandom_range(-8, 8), y - 8, depth, spawn_debris);
		}
	}
}