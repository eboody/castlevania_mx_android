scope = global; // reduce variable lookup

// this should be overridden in the derived class on Create
damage = 0;
damage_original = damage;
i_frames = round(mx_time_seconds(0.25));
critical = false;

// make sure it's always visible over the player
depth = -1;

// ~10% it will roll critical damage
var critical_chance = irandom(9);
	
if (0 == critical_chance) {
	// damage will be multiplied by [2.0, 4.0]
	critical_damage_multiplier = random_range(2, 4);

	alarm[11] = 1;
}