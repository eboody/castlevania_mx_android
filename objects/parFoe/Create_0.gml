scope = global; // reduce variable lookup

// some foes only spawn on Hard
if (hard_only && MX_DIFFICULTY.HARD > scope.mx_state_difficulty) {
	instance_destroy(self, false);
}

spawn_gibs = objGibsBlood;
spawn_gibs_height = 8;
turn_undead = false; // if true must begin running away
deal_double_damage_easy = false; // double damage to bosses on easy (regular not critical)
foe_is_in_view = false;
strong_hp_threshold = 30; // play different sound, when taking a hit with these many hit points
foe_goes_oob = false; // whether it can leave the room area (horizontally)
foe_spawner_unique_id = ""; // unique spawner identifier, set by infinite spawners to keep track

mx_col_init();

// used for jumping in and out of water
actor_is_in_water = false;

// Dracula is the only enemy that deals double damage
// but his Ghost does not
damage = 1;

// invulnerability frames to prevent damage stacking
i_frames = 0;

// most derived classes should have hp = 1 anyway
hp = 1;

// BEFORE calling event_inherited()
// define AI behaviour in the derived class's Create event
// leave it undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
if (variable_instance_exists(self, "ai_nodes")) {
	// this will be used to advance to the next behaviour
	ai_step = 0;
	
	// most behaviours have specific durations and timers
	ai_counter = 0;
	
	// this will hold the current behaviour
	// will always start from the first node
	ai_now = ai_nodes[ai_step];
	
	// by default, will wrap around to the first defined behaviour
	if (!variable_instance_exists(self, "ai_restart_to")) {
		ai_restart_to = 0;
	}
}

mx_gfx_palette_init();

// this shouldn't make that much difference but
// make sure enemies aren't hidden behind scenery
depth = 0;