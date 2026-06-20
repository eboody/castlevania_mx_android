if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(true);

if (2 <= i_frames) {
	return;
}
	
// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

// only become aggressive once it sees Simon
if (is_throwing && abs(parPlayer.x - x) > eyesight) {
	is_throwing = false;
	move_timer = 0;
}

if (is_throwing) {
	image_speed = 1;
	
	// slow down
	xspeed *= 0.75;
	
	// decide between high or low
	if (1 == ++throw_timer) {
		aim_height = irandom(1);
		
		image_index = 0;
		sprite_index = 0 == aim_height ? sprGoldenArmorThrow : sprGoldenArmorThrowLow;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	}
	
	if (10 == throw_timer) {
		instance_create_depth(x,y + (aim_height * 8), depth, objFoeKnightGoldenSpear);
	}
	
	if (throw_duration < throw_timer) {
		is_throwing = false;
		move_timer = 0;
	}
} else {
	sprite_index = sprGoldenArmor;
	image_speed = 1;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// try to keep a certain distance from Simon
	if (0 == ++move_timer % round(move_frequency)) {
		dest_x = parPlayer.x + (parPlayer.x < x ? safe_distance : -safe_distance);
	}
	
	// move to destination
	if (x < dest_x && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}
	
	if (x > dest_x && -move_maxspeed < xspeed) {
		xspeed += -move_speed;
	}
	
	// patrol left & right along a floor
	if (
		mx_col_on_ground() && !place_meeting(x + (sign(xspeed) * 9), y + 12, parSolid) ||
		place_meeting(x + sign(xspeed), y, parSolid) && place_meeting(x + sign(xspeed), y - 1, parSolid)
	) {
		xspeed = 0;
	}
	
	// become aggro once it's in view
	// and enough time has passed
	if (foe_is_in_view && move_duration < move_timer) {
		is_throwing = true;
		throw_timer = 0;
	}
}