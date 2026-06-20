/// @desc sparkles
repeat (1 + irandom(1)) {
	instance_create_depth(x - 4 + irandom(8), y - 4 + irandom(8), depth, objAttackBoomerangSparkles);
}

// repeat
alarm[1] = 5;