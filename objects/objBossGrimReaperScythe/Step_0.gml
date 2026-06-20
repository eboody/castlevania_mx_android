// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused()) {
	return;
}

if (!instance_exists(objBossGrimReaper)) {
	instance_destroy();
	
	return;
}

if (2 <= i_frames) {
	return;
}

// actions that are independent of current AI behaviour

// rotate every frame
image_angle += rotation_speed;

if (0 == image_angle) {
	mx_audio_play_sfx(sndWeaponBoomerang);
}
	
// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

mx_col_step_projectiles();

if (returning) {
	move_towards_point(objBossGrimReaper.x, objBossGrimReaper.y, return_speed);
	
	// this will store motion vector to resume from pause
	xspeed = hspeed;
	yspeed = vspeed;
	speed = 0;
	
	// have the Grim Reaper "grab" it when close
	if (return_grab > abs(x - objBossGrimReaper.x) && return_grab > abs(y - objBossGrimReaper.y)) {
		instance_destroy();
	}
} else {
	// aim broadly at Simon but
	// with some leeway to be avoidable
	if (1 == image_xscale && aim_maxspeed > xspeed) {
		xspeed += aim_acceleration;
	}
	
	if (-1 == image_xscale && -aim_maxspeed < xspeed) {
		xspeed -= aim_acceleration;
	}
	
	if (y < parPlayer.y && aim_maxspeed > yspeed) {
		yspeed += aim_acceleration;
	}
	
	if (y > parPlayer.y && -aim_maxspeed < yspeed) {
		yspeed -= aim_acceleration;
	}
	
	// return to sender after some time
	if (0 == --return_timer) {
		returning = true;
	}
}