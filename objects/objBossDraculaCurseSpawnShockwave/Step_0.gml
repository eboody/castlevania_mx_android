// after Queen Medusa, bosses are no longer affected
// for the final boss not even their projectiles
if (mx_game_is_paused()) {
	return;
}

--spawn_timer;

if (0 < spawn_count && 0 >= spawn_timer) {
	--spawn_count;
	
	// while the first shockwave is immediate, delay next one
	spawn_timer = spawn_delay;
	
	// create two flames expanding in opposite directions
	instance_create_depth(x, y, depth, objBossDraculaCurseShockwave);
	
	with (instance_create_depth(x, y, depth, objBossDraculaCurseShockwave)) {
		image_xscale = -1;
	}
} else {
	// all instances have been spawned, job's done
	if (0 == spawn_count) {
		instance_destroy();
	}
}

// push Simon away
var force_push_direction = parPlayer.x < x ? -1 : 1;
			
// before moving Simon along we must
// check if player will be blocked
var x_displacement = (force_push_direction * force_push_speed);
	
if (
	!collision_rectangle(
		parPlayer.bbox_left + x_displacement,
		parPlayer.bbox_top,
		parPlayer.bbox_right + x_displacement,
		parPlayer.bbox_bottom,
		parSolid, false, true)
) {
	// we can't use parPlayer.xspeed here otherwise it will:
	// lock player => parPlayer.xspeed = x_displacement;
	// accelerate player => parPlayer.xspeed += x_displacement;
	parPlayer.x += x_displacement;
}