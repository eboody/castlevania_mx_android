/// @desc explosion & treasure
instance_create_depth(x + irandom_range(-24, 24), y + irandom_range(-16, 32), depth - 1, objFxExplosion);

// 50% chance to spawn treasure
var treasure_chance = irandom(3);

// 25% chance to spawn a small coin
if (0 == treasure_chance) {
	instance_create_depth(x + irandom_range(-24, 24), y, depth, objGoldCoin1);
}

// 25% chance to spawn a big coin
if (1 == treasure_chance) {
	instance_create_depth(x + irandom_range(-24, 24), y, depth, objGoldCoin5);
}

// repeat
alarm[1] = mx_time_seconds(0.25);