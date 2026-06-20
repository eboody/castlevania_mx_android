if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(false);

// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (2 <= i_frames) {
	return;
}

// when not attacking, always face where it's going
if (MX_AI.ATTACK != ai_now) {
	image_xscale = 0 < xspeed ? 1 : -1;
}

// reset behaviour when it's back in the water
if (MX_AI.IDLE != ai_now && MX_AI.FETCH != ai_now && place_meeting(x, y, parWater)) {
	ai_counter = 0;
	ai_step = 0;

	ai_now = ai_nodes[ai_step];
}

//// for enemies that CAN be turned, add specific behaviour here
//if (turn_undead) {
//	// this block never calls mx_ai_next()
//	//...
//
//	// only act out a single behaviour per frame
//	return;
//}

if (MX_AI.IDLE == ai_now) {
	sprite_index = sprFishmanHide;
	image_speed = 1;
	
	// never sink, swim near the surface
	y = ystart;

	jumped = false;
	yspeed = 0;
	xspeed *= 0.9;

	// slow down in water or keep jumping / falling
	if (place_meeting(x, y - 32, parWater)) {
		vspeed *= 0.9;
	} else {
		vspeed = 1;
	}

	// jump out when the player gets near
	if (foe_is_in_view && idle_eyesight_x > abs(x - parPlayer.x) && idle_eyesight_y > abs(y - parPlayer.y)) {
		++ai_counter;
		
		// surprise Simon!
		if (emerge_duration < ai_counter && emerge_distance < abs(x - parPlayer.x)) {
			mx_audio_play_sfx(sndWaterSploosh);

			// reset for the next time it goes into the water
			swim_counter = 0;
			hspeed = 0;
			
			mx_ai_next();
		}
	}

	if (0 == ++swim_counter % swim_turn_frequency) {
		swim_dir = -1 + random(2);
	}

	// keep swimming where it's going
	if (0 < swim_dir && hspeed < swim_dir) {
		hspeed += swim_speed;
	}
	if (0 > swim_dir && hspeed > swim_dir) {
		hspeed -= swim_speed;
	}

	image_xscale = sign(hspeed);

	// stop when it reaches an obstacle
	if (place_meeting(x + (sign(hspeed) * 8), y, parSolid)) {
		hspeed = 0;
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.FETCH == ai_now) {
	sprite_index = sprFishmanJump;
	image_speed = 1;
	
	// stop
	xspeed = 0;
	yspeed = 0;
	
	// when jumping (down) into water reset everything
	if (0 < vspeed && jumped && place_meeting(x, y, parWater)) {
		ai_counter = 0;
		ai_step = 0;
		
		ai_now = ai_nodes[ai_step];
		
		y = ystart;
	}

	// but when jumping out of water, move upwards
	if (!jumped && place_meeting(x, y, parWater)) {
		jumped = true;
		vspeed = -jump_vspeed;
	}

	// slow down
	vspeed *= 0.9;
	
	// ignore very small speeds	
	if (0.1 > abs(vspeed)) {
		vspeed = 0;
	}

	// after it stops, do something else (unless it reaches a ceiling)
	if (0 == vspeed) {
		if (!place_meeting(x, y, parSolid)) {
			mx_ai_next();
		} else {
			// attempt to free it
			y += 2;
		}
	}
	
	// when coming down free it from a floor
	// this is very fragile but it works!??!
	if (0 > vspeed && place_meeting(x, y, parSolid)) {
		y -= 2;
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	if (mx_col_on_ground()) {
		sprite_index = sprFishman;
		image_speed = 1;
	} else {
		sprite_index = sprFishmanJump;
		image_speed = 1;
	}

	// wander for a bit
	if (wander_duration > ++ai_counter) {
		if (x > parPlayer.x && -wander_xspeed < xspeed) {
			xspeed -= wander_accel;
		}
		
		if (x < parPlayer.x && wander_xspeed > xspeed) {
			xspeed += wander_accel;
		}
	} else {
		// then prepare to attack
		sprite_index = sprFishman;
		image_speed = 0;
		image_index = 0;
		
		// slow down
		xspeed *= 0.9;
	}

	// do something else
	if (wander_end_duration < ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprFishmanShoot;
	image_speed = 0;

	// slow down
	xspeed *= 0.9;

	// "aim" at Simon
	if (shoot_aim_duration > ++ai_counter) {
		image_index = 0;
		
		// face towards Simon
		image_xscale = (parPlayer.x - 32 < x) ? -1 : 1;
	} else {
		image_index = 1;
	}

	// fire the projectile only once
	if (round(shoot_aim_duration) == ai_counter) {
		xspeed = -(image_xscale * shoot_recoil);

		with (instance_create_depth(x, y - 10, depth, objFoeFishmanProjectile)) {
			image_xscale = other.image_xscale;
		}
	}

	if (shoot_duration < ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.DROP == ai_now) {
	sprite_index = sprFishmanJump;
	image_speed = 1;
	
	// stop, time to hide straight down
	xspeed = 0;

	// slow down once it enters the water, otherwise keep falling
	if (place_meeting(x, y, parWater)) {
		vspeed *= 0.9;
	} else {
		vspeed += 0.1;
	}

	// wait a bit inside the water
	// before doing something else
	if (0.1 > vspeed && place_meeting(x, y, parWater)) {
		if (dive_duration < ++ai_counter) {
			vspeed = 0;
			
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();