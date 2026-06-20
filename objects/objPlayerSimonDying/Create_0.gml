scope = global; // reduce variable lookup

event_inherited();

// animation plays slower for dramatic effect
sprite_index = sprSimonDamageR;
image_speed = 0.5;

// on EASY or NORMAL will respawn in the same room and
// carry on with slightly less hearts and gold
gold_lost = 0;

if (MX_DIFFICULTY.NORMAL >= scope.mx_state_difficulty) {
	gold_lost = ceil(scope.mx_state_gold * scope.mx_game_gold_fraction_death);
	
	scope.mx_state_gold -= gold_lost;
	scope.mx_state_hearts -= ceil(scope.mx_state_hearts * scope.mx_game_gold_fraction_death);
}

mx_col_init();

// fall down
yspeed_accel = 0.5;

// restart save
alarm[0] = mx_time_seconds(3);

audio_stop_all();

// play the iconic jingle
mx_audio_play_fanfare(bgmFanfarePlayerMiss);

// show gold lost message
if (0 < gold_lost) {
	with (instance_create_depth(x, y, depth, objPopupGold)) {
		gold_value = -1 * other.gold_lost;
	}
}

// generate gibs
repeat (4) {
	instance_create_depth(x + 8, y + 8, depth, objGibsBlood);
}

// decouple camera so that if Simon falls down pits
// the camera does not go out of bounds
camera_set_view_target(view_camera, noone);