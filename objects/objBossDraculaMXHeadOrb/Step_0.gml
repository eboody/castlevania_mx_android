// after Queen Medusa, bosses are no longer affected
// for the final boss not even their projectiles
if (mx_game_is_paused()) {
	return;
}

if (state_flying) {
	mx_col_step_projectiles();
	
	// gravity
	yspeed += 0.2;

	image_angle += 15;
}

if (state_floor) {
	// wait a second
	if (0 == --floor_timer) {
		state_floor = false;
		state_flame = true;
		
		// you don't belong in the world!
		with (instance_create_depth(parPlayer.x, parPlayer.y, parPlayer.depth, objPopupText)) {
			text_value = "Die Monster!";
			text_colour = c_yellow;
			text_background = cRed;
		}
	}
}

if (state_flame) {
	if (sprite_index != sprFrankieFlame) {
		sprite_index = sprFrankieFlame;
		image_index = 0;
		image_angle = 0;
		y = 192;
		
		// make sure it's well inside the room
		if (8 > x) {
			x = 8;
		}
		
		if (376 < x) {
			x = 376;
		}
	}
	
	// once the flame is extinguished turn into a fake orb
	if (4 == image_index) {
		state_flame = false;
		state_orb = true;
	}
}

if (state_orb) {
	if (sprite_index != sprBossDraculaMXOrb) {
		sprite_index = sprBossDraculaMXOrb;
		image_index = 0;
		y = 184;
	}
	
	if (state_touched) {
		// wait until song ends then spawn the Dracula's Ghost
		// with lightning and song change
		if (0 == --orb_timer) {
			instance_create_depth(300, 128, depth, objBossDraculaCurseSpawner);
		
			instance_destroy();
		}
	}
}