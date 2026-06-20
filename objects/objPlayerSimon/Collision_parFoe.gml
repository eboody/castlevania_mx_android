if (mx_game_is_paused()) {
	return;
}

/// @desc take damage (maybe die)
// ignore if player is invulnerable or already taking damage
if (0 < i_frames || hurting) {
	return;
}

// don't allow damage to accumulate otherwise it's unfair
hurting = true;

// cancel any on-going attacks
attacking = false;
whipping = false;

instance_destroy(objAttackWhip);

// only knockback player if:
//	A) NOT on EASY mode
//	B) poise is not active
if (MX_DIFFICULTY.EASY < scope.mx_state_difficulty && !instance_exists(objDefenceAxe)) {
	// launch player upwards
	yspeed = -knockback_y;
	
	// move player backwards
	var damage_direction = other.x > x ? -1 : 1;

	// the force depends on the damage dealt
	xspeed = knockback_x * damage_direction * other.damage;
} else {
	if (instance_exists(objDefenceAxe)) {
		// Simon only has one "free" hit, then poise is lost
		instance_destroy(objDefenceAxe);
	
		// dramatic sfx
		mx_audio_play_sfx(sndGlassBreak);
	}
	
	// give some invulnerability so that Simon can move away from danger
	i_frames = mx_time_seconds(0.5);
}

// apply damage
hurt_time = damage_time * other.damage;
scope.mx_state_hp -= other.damage;

// but never go below zero
scope.mx_state_hp = max(0, scope.mx_state_hp);

// audible damage
mx_rumble(0, mx_time_seconds(0.75), 0.5);
mx_audio_play_sfx(sndSimonDamage);

// die?
if (0 >= scope.mx_state_hp) {
	mx_rumble(0, mx_time_seconds(2), 0.8);
	
	// special dying animation
	with (instance_create_depth(x, y, depth, objPlayerSimonDying)) {
		image_xscale = other.facing;
	};
	
	// add killer foe to bestiary, if new
	mx_game_codex_bestiary_append(other.object_index);
	
	instance_destroy();
}