/// @desc explosion and treasure
// usually we don't want to trigger this when the instance is
// forcefully destroyed (e.g.: on Boss spawn).
// set hp = 0; before calling instance_destroy() in the rare cases you do.
if (0 >= hp) {
	instance_create_depth(x, y, depth - 1, objFxExplosion);
	
	// 50% chance to spawn treasure
	var treasure_roll = irandom(100);
	var treasure_spawn = noone;
	
	// 1% chance of holy cross
	if (99 < treasure_roll) {
		treasure_spawn = objItemUseHolyCross;
	} else {
		// 2% chance of invulnerability potion
		if (97 < treasure_roll) {
			treasure_spawn = objItemUseGoldPotion;
		} else {
			// 2% chance of subweapon
			if (95 < treasure_roll) {
				// roll again for which one
				treasure_roll = irandom(4);
				
				switch (treasure_roll) {
					case 4: treasure_spawn = objItemSubAxeMX; break;
					case 3: treasure_spawn = objItemSubBoomerangMX; break;
					case 2: treasure_spawn = objItemSubDagger; break;
					case 1: treasure_spawn = objItemSubHolyWaterMX; break;
					case 0: treasure_spawn = objItemSubStopWatch; break;
				}
			} else {
				// 3% chance of pork chop
				// but not on HARD or higher
				if (92 < treasure_roll) {
					if (MX_DIFFICULTY.HARD > scope.mx_state_difficulty) {
						treasure_spawn = objItemChop;
					} else {
						// nothing instead
					}
				} else {
					// 10% chance of small heart
					if (82 < treasure_roll) {
						treasure_spawn = objItemHeart1;
					} else {
						// 12% chance of big coin
						if (70 < treasure_roll) {
							treasure_spawn = objGoldCoin5;
						} else {
							// 20% chance of small coin
							if (50 < treasure_roll) {
								treasure_spawn = objGoldCoin1;
							}
						}	
					}
				}
			}
		}
	}
	
	if (noone != treasure_spawn) {
		instance_create_depth(x, y, depth, treasure_spawn);
	}
	
	// generate gibs
	repeat (4) {
		instance_create_depth(x + irandom_range(-4, 4), y + spawn_gibs_height, depth, spawn_gibs);
	}
}