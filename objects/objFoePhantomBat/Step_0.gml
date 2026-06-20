if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
// unlike the boss, this one always clips through
mx_col_step_projectiles();

if (2 <= i_frames) {
	return;
}

// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (0.1 > abs(yspeed)) {
	yspeed = 0;
}

// some enemies remain dormant until they get into view
if (sleeping) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// this block never calls mx_ai_next()
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;
		
	// fly away
	yspeed *= 1.1;
		
	if (0 < yspeed) {
		yspeed *= -1;
	}
		
	sprite_index = sprPhantomBat;
	image_speed = 1;
	
	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
// wait a couple of seconds after waking up
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprPhantomBat;
	image_speed = 1;
	
	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;

	if (mx_time_seconds(1.5) <= ++ai_counter) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

// lurch towards Simon
if (MX_AI.MOVE == ai_now) {
	sprite_index = sprPhantomBat;
	image_speed = 1.5;
	
	if (1 == ++ai_counter) {
		move_towards_point(irandom_range(parPlayer.x - 128, parPlayer.x + 128), irandom_range(32, room_height - 64), 4);
		
		// this will store motion vector to resume from pause
		xspeed = hspeed;
		yspeed = vspeed;
		speed = 0;
	}
	
	// slow down
	xspeed *= 0.95;
	yspeed *= 0.95;
	
	if (0 == xspeed && 0 == yspeed) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

// dive bomb Simon
if (MX_AI.CHARGE == ai_now) {
	if (1 == ++ai_counter) {
		dest_x = parPlayer.x;
		dest_y = parPlayer.y - 16;
		
		move_towards_point(dest_x, dest_y, 3);
		
		// this will store motion vector to resume from pause
		xspeed = hspeed;
		yspeed = vspeed;
		speed = 0;
	}
	
	// chase for a couple of seconds
	if (mx_time_seconds(1.5) <= ai_counter) {
		if (round(mx_time_seconds(1.5)) == ai_counter) {
			mx_audio_play_sfx(sndWaterfall);
		}
		
		sprite_index = sprPhantomBatCharge;
		image_speed = 1;
		
		// only play the animation once
		if (3 <= image_index) {
			image_index = 3;
			
			xspeed = 3 * image_xscale;
			yspeed = 2;
			
			// stop at a wall
			if (place_meeting(x + image_xscale, y, parSolid)) {
				yspeed = -2;
				
				mx_ai_next();
			}
		}
	}
		
	// only act out a single behaviour per frame
	return;
}

// spit a fireball if Simon is in the "crosshairs"
if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprPhantomBat;
	image_speed = 3;
	
	if (1 == ++ai_counter) {
		if (16 >= abs(y - parPlayer.y)) {
			instance_create_depth(x, y, depth, objFoePhantomBatProjectile);
		
			xspeed = random_range(-0.5, 0.5);
			yspeed = random_range(-0.5, 0.5);
		} else {
			mx_ai_next();
		}
	}
	
	if (mx_time_seconds(1.5) < ai_counter) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();