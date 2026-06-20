if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

/// @desc throw bone projectile
if (MX_AI.THROW == ai_now) {
	// throw more bones concurrently at higher difficulties
	++throw_bones_self;
		
	instance_create_depth(x, y, depth, objFoeSkeletonProjectile);
	
	++ai_counter;
	
	if (throw_bones_max <= throw_bones_self) {
		mx_ai_next();
	}
} else {
	throw_bones_self = 0;
}