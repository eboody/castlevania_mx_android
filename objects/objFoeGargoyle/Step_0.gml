if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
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

//// for enemies that CAN be turned, add specific behaviour here
//if (turn_undead) {
//	// this block never calls mx_ai_next()
//	//...
//	
//	// only act out a single behaviour per frame
//	return;
//}

// perform the current AI behaviour
// wake up when Simon gets near
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprGargoyleSit;
	image_speed = 1;
	
	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;

	// Simon gets near
	if (foe_is_in_view && eyesight > abs(parPlayer.x - x)) {
		if (mx_time_seconds(1.5) <= ++ai_counter) {
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
			
			mx_ai_next();
		}
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprGargoyle;
	image_speed = 1;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// select a new screen destination spot every so often
	if (mx_time_seconds(0.5) == ++ai_counter) {
		var current_viewport = mx_gfx_get_viewport();
		
		dest_x = irandom_range(current_viewport.left + 32, current_viewport.right - 32);
		dest_y = irandom_range(current_viewport.top + 32, current_viewport.bottom - 32);
	}
	
	// move towards it
	if (x < dest_x && move_maxspeed > xspeed) {
		xspeed += move_accel;
	}
	
	if (x > dest_x && -move_maxspeed < xspeed) {
		xspeed -= move_accel;
	}
	
	if (y < dest_y && move_maxspeed > yspeed) {
		yspeed += move_accel;
	}
	
	if (y > dest_y && -move_maxspeed < yspeed) {
		yspeed -= move_accel;
	}
	
	if (turn_instance < ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprGargoyleShoot;
	image_speed = 1;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;
	
	// land somewhere
	mx_col_step_actor(false);
	
	// only play the animation once
	if (1 <= image_index) {
		image_index = 1;
	}
	
	if (attack_frequency < ++ai_counter && 0 == ai_counter % attack_frequency) {
		instance_create_depth(x, y, depth, objFoeGargoyleProjectile);
	}
	
	if (mx_time_seconds(2) < ai_counter) {
		mx_ai_next();
	}
	
	// if it falls down keep it close by
	if (y > room_height) {
		y = room_height + 16;
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.PATROL == ai_now) {
	sprite_index = sprGargoyle;
	image_speed = 1;
	
	// go back to the starting position
	if (1 == ++ai_counter) {
		dest_x = xstart;
		dest_y = ystart;
	}
	
	// move towards it
	if (x < dest_x && move_maxspeed > xspeed) {
		xspeed += move_accel;
	}
	
	if (x > dest_x && -move_maxspeed < xspeed) {
		xspeed -= move_accel;
	}
	
	if (y < dest_y && move_maxspeed > yspeed) {
		yspeed += move_accel;
	}
	
	if (y > dest_y && -move_maxspeed < yspeed) {
		yspeed -= move_accel;
	}
	
	// when it reaches the destination, do something else
	if ((4 > abs(x - dest_x) && 4 > abs(y - dest_y)) || mx_time_seconds(3) < ai_counter) {
		xspeed *= 0.5;
		yspeed *= 0.5;
		
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();