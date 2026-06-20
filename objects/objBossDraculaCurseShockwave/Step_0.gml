// after Queen Medusa, bosses are no longer affected
// for the final boss not even their projectiles
if (mx_game_is_paused()) {
	return;
}

mx_col_step_actor(true);

yspeed += yspeed_accel;
	
// expand outwards
x += image_xscale * 2;