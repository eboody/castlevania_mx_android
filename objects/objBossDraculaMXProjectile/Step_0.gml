// after Queen Medusa, bosses are no longer affected
// for the final boss not even their projectiles
if (mx_game_is_paused()) {
	return;
}

// keep travelling as it was before the paused
hspeed = xspeed;
vspeed = yspeed;