// don't accumulate damage if the game is paused
if (mx_game_is_paused()) {
	return;
}

/// @desc hurt and maybe die
// the whip has one extra frame for damage because
// it's the Vampire Killer whip of legend!
if (0 == i_frames || (1 >= i_frames && objAttackWhip == other.object_index)) {
	// fetch the damage from the attack
	var damage_taken = other.damage;
	
	// double damage on easy (regular, never critical)
	if (deal_double_damage_easy && !other.critical) {
		damage_taken += other.damage;
	}
	
	// show damage numbers and critical popups
	// these will only actually draw if the tweak is enabled
	mx_game_show_damage(damage_taken);
	
	if (other.critical) {
		mx_game_show_critical();
		
		// restore normal damage
		// this means, especially for the whip and other
		// weapons that can hit multiple enemies, that
		// only the first foe hit will suffer critical damage
		other.critical = false;
		other.damage = other.damage_original;
	}
			
	// damage foe but provide some measure
	// of invulnerability to prevent exploits
	hp += -damage_taken;
	i_frames = other.i_frames;
	
	// whip sfx or other
	if (objAttackWhip == other.object_index) {
		mx_audio_play_sfx(sndEnemyHit0);
	} else {
		if (hp >= strong_hp_threshold) {
			mx_audio_play_sfx(sndEnemyHit1);
		} else {
			// do not scream if foe is now dead
			// this is handled below
			if (hp >= 0) {
				mx_audio_play_sfx(sndEnemyHit2);
			}
		}
	}
	
	if (0 >= hp) {
		// just in case
		hp = 0;
		
		mx_audio_play_sfx(sndEnemyBoom0);
		
		// add defeated foe to bestiary, if new
		mx_game_codex_bestiary_append(self.object_index);
		
		instance_destroy();
	}
}