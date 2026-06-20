event_inherited();

boss_death_knel = sndBossDie4;

with (instance_create_depth(x, y, depth, objBossDraculaMXHeadOrb)) {
	// head will fly backwards
	xspeed = 3 * other.image_xscale;
	
	// and upwards
	yspeed = -3;
}

// remove boss bar
scope.mx_state_boss_name = "";

alarm[2] = mx_time_seconds(1);