if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
if (0 < fadein_timer) {
	// spawn lightning strikes
	if (0 == fadein_timer % lightning_frequency) {
		var xspawn = irandom_range(48, 384 - 48);
		var yspawn = irandom_range(48, 216 - 48);
		
		instance_create_depth(xspawn, yspawn, depth, objFxLightning);
		
		zoom_lines_depth -= 100;
		
		// ignore details layers
		// these need to be 100 higher than the actual layers
		if (700 == zoom_lines_depth || 1000 == zoom_lines_depth) {
			zoom_lines_depth -= 100;
		}
		
		layer_depth("boss_filter_zoom_lines", zoom_lines_depth);
	}
	
	if (mx_time_seconds(1) > fadein_timer) {
		image_speed = 1;
		visible = true;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		mx_rumble(0, mx_time_seconds(1), 0.8);
	}
	
	if (0 == --fadein_timer) {
		// phase 2 effects
		layer_set_visible("boss_filter_red", true);
		
		// spawn real boss
		instance_create_depth(x, y, depth, objBossDraculaCurse);
		
		instance_destroy();
	}
}