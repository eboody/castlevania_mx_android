scope = global; // reduce variable lookup

// idea from ReVamped: this is better than a variable
// definition because it shows which item will spawn
// without having to click each candle.
// editor placed item will be absorbed at room start
// and will override any default / chances below
spawn_item_absorbed = false;

// by default will spawn this
spawn_item = objItemHeart1;

// 70% it will spawn the default
var spawn_item_chance = irandom(9);

// 30% chance to spawn a coin instead
if (6 < spawn_item_chance) {
	// 10% chance to spawn a big gold coin
	spawn_item = 9 == spawn_item_chance ? objGoldCoin5 : objGoldCoin1;
}

// allow a small tolerance to let the editor item collide with this
// also change this sprite if item is a sub-weapon
alarm[0] = 3;