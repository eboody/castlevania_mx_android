if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

////REVIEW yes, it does look better slowed down, maybe then bake this into the anim
image_speed = 0.5;

// go through obstacles
mx_col_step_projectiles();
	
// but slow down
xspeed *= 0.99;
yspeed *= 0.99;