if (mx_game_is_paused_or_time_stopped()) {
	return;
}

/// @desc wait for Simon, spawn
// stops after spawning the designated number of foes
if (0 >= spawn_count && !spawn_infinite) {
	instance_destroy();
}

// this acts as a delay counter
if (0 < spawn_delay_counter) {
	--spawn_delay_counter;
}

// because we only spawn when the counter reaches zero
// there's no point doing all the complicated maths until then
if (0 != spawn_delay_counter) {
	return;
}

// normally the spawner only functions if the player comes into view
var foe_is_in_view = true;

if (!spawn_infinite) {
	var current_viewport =  mx_gfx_get_viewport();

	// or just outside of it
	foe_is_in_view = x > current_viewport.left - 16 && x < current_viewport.right + 16 && y > current_viewport.top - 8 && y < current_viewport.bottom + 8;
}

// foe is within the "cone", whether a height is set
var foe_is_in_cone = 0 < spawn_height ? spawn_height > abs(y - parPlayer.y) : true;

// foe has line of sight to player
var foe_has_line_of_sight = true;

// we only do this expensive check when it's requested
// this should only be required for multi-level rooms
// to prevent spawning when Simon is a "level" above / below
if (spawn_by_sight) {
	// colSolid || colWall will block line of sight
	// platforms, floors or stairs will not
	foe_has_line_of_sight = noone == collision_line(x, y, parPlayer.x, parPlayer.y, colSolid, false, true);
}

var foe_infinite_can_respawn = !spawn_infinite;

// if it spawns infinite number, only spawn another
// one after there are less than X around
if (spawn_infinite) {
	spawn_infinite_active = 0;
	
	with (spawn_object) {
		// we only care about those spawned by self
		if (other.spawn_unique_id == foe_spawner_unique_id) {
			++other.spawn_infinite_active;
		}
	}
	
	foe_infinite_can_respawn = spawn_count > spawn_infinite_active;
}

if (foe_is_in_view && foe_is_in_cone && foe_has_line_of_sight && foe_infinite_can_respawn) {
	// horizontally space out each spawn
	var spawn_range_horizontal = x + (0 < spawn_varied_width ? irandom_range(-spawn_varied_width, spawn_varied_width) : 0);
	
	// some enemies (like medusas) start their run at the player's height at this time
	var spawn_y = spawn_player_height ? parPlayer.y : y;
	
	// vertically space out each spawn
	var spawn_range_vertical = spawn_y + (0 < spawn_varied_height ? irandom_range(-spawn_varied_height, spawn_varied_height) : 0);
	
	// we don't use use repeat to space out spawns
	with (instance_create_depth(spawn_range_horizontal, spawn_range_vertical, depth, spawn_object)) {
		// vary each foe's hp
		if (0 < other.spawn_varied_hp) {
			hp += irandom_range(floor(spawn_varied_hp / 2), spawn_varied_hp);
		}
		
		// for infinite spawns we have to keep track
		if (other.spawn_infinite) {
			foe_spawner_unique_id = other.spawn_unique_id;
		}
	}
	
	// introduce some variability for the next spawn
	spawn_delay_counter = spawn_delay + irandom(spawn_delay);
	
	if (!spawn_infinite) {
		--spawn_count;
	}
}