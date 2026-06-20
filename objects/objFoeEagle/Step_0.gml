if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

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
	
if (2 <= i_frames) {
	return;
}

// face towards Simon (but not on a dime)
image_xscale = parPlayer.x < x - 32 ? -1 : 1;

//// for enemies that CAN be turned, add specific behaviour here
//if (turn_undead) {
//	// this block never calls mx_ai_next()
//	//...
//	
//	// only act out a single behaviour per frame
//	return;
//}

// perform the current AI behaviour
// wait until Simon gets near
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprite_chill;
	image_speed = 1;
	
	// wake up when Simon is near
	if (eyesight > abs(x - parPlayer.x)) {
		if (mx_time_seconds(0.5) <= ++ai_counter) {
			mx_ai_next();
		}
	}
		
	// only act out a single behaviour per frame
	return;
}

// go get another hunchback
if (MX_AI.FETCH == ai_now) {
	sprite_index = sprite_get;
	image_speed = 1;
	
	// slow down
	xspeed *= 0.9;
	
	if (-2 < yspeed) {
		yspeed -= 0.2;
	}
	
	// once it disappears, prepare for re-entry
	if (!foe_is_in_view) {
		yspeed = 0;
		xspeed = 0;
		
		++ai_counter;
		
		// make it appear somewhere else
		// but only do this once
		var current_viewport = mx_gfx_get_viewport();
		
		y = current_viewport.top - 32;
		x = current_viewport.left + irandom_range(256, 384);
		
		if (x > room_width) {
			x = room_width - 32;
		}
		
		// only return if there is an opening
		if (mx_time_seconds(1) <= ai_counter && drop_foe_max > instance_number(drop_foe)) {
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

// try to drop the hunchback in front of Simon
if (MX_AI.AIM == ai_now) {
	sprite_index = sprite_position;
	image_speed = 1;
	
	// aim above Simon's head
	dest_x = parPlayer.x;
	dest_y = parPlayer.y - 80;
	
	// accelerate up to top speed
	if (dest_x > x && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}
	
	if (dest_x < x && -move_maxspeed < xspeed) {
		xspeed -= move_speed;
	}
	
	if (dest_y > y && move_maxspeed > yspeed) {
		yspeed += move_speed;
	}
	
	if (dest_y < y && -move_maxspeed < yspeed) {
		yspeed -= move_speed;
	}
	
	// when above Simon
	// keep distance ahead/behind him
	if (y < parPlayer.y && 32 > abs(x - parPlayer.x)) {
		++ai_counter;
	}
	
	// just in case we're flying through a wall
	if (place_meeting(x, y, parSolid)) {
		++y;
	}
		
	// only drop when we're clear of obstacles
	if (mx_time_seconds(0.25) <= ai_counter && !place_meeting(x, y, parSolid)) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// perform the actual drop
if (MX_AI.DROP == ai_now) {
	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;
	
	// only drop when we're standing still
	if (0 == xspeed && 0 == yspeed) {
		++ai_counter;
		
		// just in case we're flying through a wall
		if (place_meeting(x, y, parSolid)) {
			y += 2;
		}
		
		// still carrying the hunchback
		if (mx_time_seconds(0.75) > ai_counter) {
			sprite_index = sprite_drop1;
			image_speed = 2;
		} else {
			// the exact moment the hunchback is dropped
			if (mx_time_seconds(0.75) == ai_counter) {
				instance_create_depth(x, y + 16, depth, drop_foe);
				
				sprite_index = sprite_drop2;
				image_speed = 1;
			}
			
			// hang around for a moment
			if (mx_time_seconds(1.25) <= ai_counter) {
				mx_ai_next();
			}
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();